create SCHEMA MY_LIBRARY_MANAGEMENT;

USE MY_LIBRARY_MANAGEMENT;

create table CATEGORIES(
CATEGORY_ID INT auto_increment primary key,
CATEGORY_NAME VARCHAR(30) not null UNIQUE,
DESCRIPTION VARCHAR(50)
);

create table MEMBERS(
MEMBER_ID INT auto_increment primary key,
FIRST_NAME VARCHAR(30) not NULL,
LAST_NAME VARCHAR(30) not NULL,
EMAIL VARCHAR(60) not null unique,
REGISTRATION_DATE DATE
);

create table LIBRARIANS(
LIBRARIAN_ID INT auto_increment primary KEY,
FIRST_NAME VARCHAR(30) not null,
LAST_NAME VARCHAR(30) not null,
EMAIL VARCHAR(50) not NULL
);

create table BOOKS(
BOOK_ID INT auto_increment primary key,
BOOK_TITLE VARCHAR(100) not null,
BOOK_AUTHOR VARCHAR(100) not null,
PUBLICATION_YEAR YEAR not null,
ISBN VARCHAR(20) not null UNIQUE,
CATEGORY_ID INT not null,
foreign key (CATEGORY_ID) references CATEGORIES(CATEGORY_ID)
);

create table BOOK_COPIES(
COPY_ID INT auto_increment primary key,
BOOK_ID INT not null unique,
COPY_NUMBER INT not null unique,
STATUS ENUM("Available", "Borrowed", "Damaged", "Lost") not null default "Available",
foreign key (BOOK_ID) references BOOKS(BOOK_ID),
check(COPY_NUMBER > 0)
);

create table LOANS(
LOAN_ID INT auto_increment primary key,
BORROW_DATE DATE not null, 
DUE_DATE DATE not null,
STATUS ENUM("BORROWED", "RETURNED", "OVERDUE") not null default "BORROWED",
RETURN_DATE DATE NULL,
MEMBER_ID INT not null,
COPY_ID INT not null,
LIBRARIAN_ID INT not null,
foreign key(COPY_ID) references BOOK_COPIES(COPY_ID),
foreign key(MEMBER_ID) references MEMBERS(MEMBER_ID),
foreign KEY(LIBRARIAN_ID) references LIBRARIANS(LIBRARIAN_ID),
check(DUE_DATE >= BORROW_DATE),
check(RETURN_DATE is null or RETURN_DATE >= BORROW_DATE)
);

create index idx_borrow_date
on LOANS(BORROW_DATE);

SHOW index
from LOANS;