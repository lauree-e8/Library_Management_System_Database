USE MY_LIBRARY_MANAGEMENT;

-- JOINS


-- Names of members who have loans
select M.FIRST_NAME, M.LAST_NAME, L.BORROW_DATE, L.STATUS
from MEMBERS M
join LOANS L on M.MEMBER_ID = L.MEMBER_ID;

-- Book title and members who borrowed them and when
select M.FIRST_NAME, M.LAST_NAME, B.BOOK_TITLE, L.BORROW_DATE, L.STATUS
from LOANS L
join MEMBERS M on L.MEMBER_ID = M.MEMBER_ID
join BOOK_COPIES BC on L.COPY_ID = BC.COPY_ID 
join BOOKS B on BC.BOOK_ID = B.BOOK_ID;

-- All members, with and without loan records
select M.FIRST_NAME, M.LAST_NAME, L.LOAN_ID, L.STATUS
from MEMBERS M
left join LOANS L on L.MEMBER_ID = M.MEMBER_ID;

-- Demonstrating right join
select M.FIRST_NAME, L.LOAN_ID, L.STATUS
from LOANS L
right join MEMBERS M on L.MEMBER_ID = M.MEMBER_ID;

-- Each member, which librarian gave them the book and loan status
select 
MEMBERS.FIRST_NAME as First_name,
MEMBERS.LAST_NAME as Last_name, 
CONCAT(LIBRARIANS.FIRST_NAME, " ", LIBRARIANS.LAST_NAME) as Librarian, 
LOANS.STATUS
from MEMBERS
join LOANS on LOANS.MEMBER_ID = MEMBERS.MEMBER_ID
join LIBRARIANS on LOANS.LIBRARIAN_ID = LIBRARIANS.LIBRARIAN_ID;

-- A member, the title of the book they borrowed, which librarian gave it to them and loan status
select
CONCAT(MEMBERS.FIRST_NAME, " ", MEMBERS.LAST_NAME) as Member,
BOOKS.BOOK_TITLE,
CONCAT(LIBRARIANS.FIRST_NAME, " ", LIBRARIANS.LAST_NAME) as Librarian,
LOANS.STATUS
from LOANS 
join MEMBERS on LOANS.MEMBER_ID = MEMBERS.MEMBER_ID
join LIBRARIANS on LOANS.LIBRARIAN_ID = LIBRARIANS.LIBRARIAN_ID 
join BOOK_COPIES on LOANS.COPY_ID = BOOK_COPIES.COPY_ID
join BOOKS on BOOK_COPIES.BOOK_ID = BOOKS.BOOK_ID;


-- SUB-QUERIES


-- Titles and authors of books which have cathegory ID 1
select BOOK_TITLE , BOOK_AUTHOR
from BOOKS
where CATEGORY_ID = (
select CATEGORY_ID
from CATEGORIES
where CATEGORY_NAME = "Fantasy");

-- Names and emails of members who have atleast one loan
select FIRST_NAME, LAST_NAME, EMAIL
from MEMBERS
where exists (
select *
from LOANS 
WHERE LOANS.MEMBER_ID = MEMBERS.MEMBER_ID);

-- Books that have never been borrowed
select BOOK_TITLE, BOOK_AUTHOR, PUBLICATION_YEAR
from BOOKS
where not exists (
select *
from BOOK_COPIES
join LOANS on BOOK_COPIES.COPY_ID = LOANS.COPY_ID
where BOOK_COPIES.BOOK_ID = BOOKS.BOOK_ID);

-- All members who have not borrowed any books
select FIRST_NAME, LAST_NAME
from MEMBERS
where not exists (
select * 
from LOANS
where LOANS.MEMBER_ID = MEMBERS.MEMBER_ID);



-- VIEWS

create view loan_overview as
select 
MEMBERS.FIRST_NAME as FIRST_NAME,
MEMBERS.LAST_NAME as LAST_NAME,
BOOKS.BOOK_TITLE,
CONCAT(LIBRARIANS.FIRST_NAME, " ", LIBRARIANS.LAST_NAME) as LIBRARIAN,
LOANS.BORROW_DATE,
LOANS.DUE_DATE,
LOANS.RETURN_DATE,
LOANS.STATUS
from LOANS
join MEMBERS on LOANS.MEMBER_ID = MEMBERS.MEMBER_ID
join LIBRARIANS on LOANS.LIBRARIAN_ID = LIBRARIANS.LIBRARIAN_ID
join BOOK_COPIES on LOANS.COPY_ID = BOOK_COPIES.COPY_ID
join BOOKS on BOOK_COPIES.BOOK_ID = BOOKS.BOOK_ID;

select * 
from loan_overview;

select *
from loan_overview
where status = "overdue";

create view fantasy_books as
select BOOK_TITLE, BOOK_AUTHOR
from BOOKS
where CATEGORY_ID = 1;

select *
from fantasy_books;

drop view fantasy_books;
