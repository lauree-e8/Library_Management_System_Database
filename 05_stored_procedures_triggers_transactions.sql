USE MY_LIBRARY_MANAGEMENT;

-- STORED PROCEDURES

create procedure ShowAvailableBooks()

	select B.BOOK_TITLE, B.BOOK_AUTHOR, BC.COPY_ID, BC.STATUS
	from BOOKS B
	join BOOK_COPIES BC on B.BOOK_ID = BC.BOOK_ID
	where BC.STATUS = "Available";


call ShowAvailableBooks();

create procedure ShowBooksByCategory(in selected_category INT)

	select BOOK_TITLE, BOOK_AUTHOR
	from BOOKS
	where CATEGORY_ID = selected_category; 

call ShowBooksByCategory(3);

create procedure CheckCopyAvailability(in selected_copy INT, out availability_status VARCHAR(15))
begin
	declare copy_status VARCHAR(20);

    select STATUS 
    into copy_status
    from BOOK_COPIES
    where COPY_ID = selected_copy;

    if copy_status = "Available" then 
    set availability_status = "Available";
    else
    set availability_status = "Not Available";
    end if;
end ;

call CheckCopyAvailability (50, @status);

select @status;

-- Display a message based on the result

select 
case
	when @status = "Available" then
	(select "This copy is available for borrowing" as MESSAGE)
	else
	(select "This copy is not available for borrowing" as MESSAGE)
end as result;


-- TRIGGERS

-- after trigger to update a book copy's status to "borrowed" when a new loan is recorded
create trigger UpdateCopyStatus	
after insert on LOANS
for each row
update BOOK_COPIES
set STATUS = "Borrowed"
where COPY_ID = new.COPY_ID;

insert into LOANS(BORROW_DATE, DUE_DATE, STATUS, RETURN_DATE, MEMBER_ID, COPY_ID, LIBRARIAN_ID)
values("2026-12-04", "2026-12-18", "BORROWED", null, 2, 50, 1);

insert into LOANS(BORROW_DATE, DUE_DATE, STATUS, RETURN_DATE, MEMBER_ID, COPY_ID, LIBRARIAN_ID)
values("2026-12-04", "2026-12-18", "BORROWED", null, 4, 57, 2);

select *
from BOOK_COPIES
where COPY_ID = 57;

-- after trigger to store deleted loan records
create table DELETED_LOANS(
LOAN_ID INT,
MEMBER_ID INT,
COPY_ID INT,
BORROW_DATE DATE,
DUE_DATE DATE,
RETURN_DATE DATE,
STATUS VARCHAR(20)
);

create trigger LogDeletedLoans
after delete on LOANS
for each row
insert into DELETED_LOANS(LOAN_ID, MEMBER_ID, COPY_ID, BORROW_DATE, DUE_DATE, RETURN_DATE, STATUS)
values
(old.LOAN_ID, old.MEMBER_ID, old.COPY_ID, old.BORROW_DATE, old.DUE_DATE, old.RETURN_DATE, old.STATUS
);

insert into LOANS(BORROW_DATE, DUE_DATE, STATUS, RETURN_DATE, MEMBER_ID, COPY_ID, LIBRARIAN_ID)
VALUES("2026-12-08", "2026-12-22", "BORROWED", null, 1, 60, 2);

select * from LOANS
where COPY_ID = 60;  -- LOAN ID of this loan is 36

delete from LOANS
where LOAN_ID = 36;

select * 
from DELETED_LOANS;

-- TRANSACTIONS

start transaction;

update BOOK_COPIES
set STATUS = "Borrowed"
where COPY_ID = 54;

insert into LOANS(BORROW_DATE, DUE_DATE, STATUS, RETURN_DATE, MEMBER_ID, COPY_ID, LIBRARIAN_ID)
VALUES("2026-12-10", "2026-12-24", "Borrowed", null, 1, 54, 1);

commit;

select *
from BOOK_COPIES
where COPY_ID = 54;

select * 
from LOANS
where COPY_ID = 54;

start transaction; 

update BOOK_COPIES 
set STATUS = "Available"
where COPY_ID = 54;

rollback;

select *
from BOOK_COPIES
where COPY_ID = 54;



