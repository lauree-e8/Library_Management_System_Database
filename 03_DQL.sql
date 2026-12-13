USE MY_LIBRARY_MANAGEMENT;

select * from MEMBERS;

select BOOK_TITLE, BOOK_AUTHOR, PUBLICATION_YEAR
from BOOKS;

select * 
from MEMBERS
where MEMBER_ID = 2;

select *
from BOOKS
where PUBLICATION_YEAR > 1980;

select *
from BOOKS
order by BOOK_AUTHOR asc;

select *
from MEMBERS
order by REGISTRATION_DATE desc;

select distinct CATEGORY_ID
from BOOKS;

select distinct STATUS
from LOANS;

select *
from MEMBERS
limit 2;


-- Filtering aggregation 


-- All books published between 1980 and 2020
select *
from BOOKS
where PUBLICATION_YEAR between 1980 and 2020;

-- All members whose last name ends with 'sen'
select *
from MEMBERS
where LAST_NAME like "%sen";

-- Counting all the book copies
select count(*) as TOTAL_COPIES
from BOOK_COPIES;

-- Earliest and Latest borrowing dates
select min(BORROW_DATE) as EARLIEST_DATE, MAX(BORROW_DATE) as LATEST_DATE
from LOANS;

-- Counting book copies within each status
select STATUS, COUNT(*) as TOTAL
from BOOK_COPIES
group by STATUS;

-- Loan statuses with more than one loan
select STATUS, COUNT(*) as TOTAL
from LOANS
group by STATUS
having COUNT(*) > 1;

-- All books belonging to each category but showing those containing atleast two books
select CATEGORY_ID, COUNT(*) as TOTAL_BOOKS
from BOOKS
group by CATEGORY_ID 
having COUNT(*) >= 2;

