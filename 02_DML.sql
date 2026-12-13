USE MY_LIBRARY_MANAGEMENT;

insert into CATEGORIES(CATEGORY_NAME, DESCRIPTION)
values 
("Fantasy", "Books that feature magic, supernatural elements and imaginary worlds"),
("Romance", "Books focused on a central love story between characters"),
("Sci-Fi", "Fiction books about real or imagined science and technology and their social impact"),
("Mystery", "Books centered on solving a puzzle, crime or secret"),
("Thriller", "Books with fast_paced stories built on high stakes and suspenseful plots");

insert into MEMBERS(FIRST_NAME, LAST_NAME, EMAIL, REGISTRATION_DATE)
values
("Serena", "Van Der Woodsen", "Serenavdw@gmail.com", "2026-05-23"),
("Blair", "Waldorf", "Blairwal@yahoo.fr", "2026-11-09"),
("Chuck", "Bass", "Chuckbass@gmail.com", "2026-10-25"),
("Nathaniel", "Archibald", "Natearchibald@gmail.com", "2026-01-31"),
("Daniel", "Humphrey", "Danhum@yahoo.fr", "2026-04-18"),
("Kentha", "Ishimwe", "Ishikentha@gmail.com", "2026-11-24");

insert into LIBRARIANS(FIRST_NAME, LAST_NAME, EMAIL)
values 
("Lily", "Bass", "Lilybass@gmail.com"),
("Carol", "Rhodes", "Carolrhodes@gmail.com");

insert into BOOKS(BOOK_TITLE, BOOK_AUTHOR, PUBLICATION_YEAR, ISBN, CATEGORY_ID)
values 
("Harry Potter and the Philosopher's Stone","J.K. Rowling", 1997, "9780747532699", 1),
("King of Wrath", "Ana Huang", 2022, "9781503280786", 2),
("A wrinkle in time", "Madeleine L'Engle", 1962, "9780553293357", 1),
("A Good Girl's Guide to Murder", "Holly Jackson", 2019, "9780061120084", 4),
("Gone Girl", "Gillian Flynn", 2012, "9780141439600", 5),
("Dune", "Frank Herbert", 1965, "9780307474278", 3);

insert into BOOK_COPIES(BOOK_ID, COPY_NUMBER, STATUS)
values 
(1, 1, "Available"),
(1, 2, "Available"),
(2, 1, "Available"),
(2, 2, "Available"),
(3, 1, "Available"),
(3, 2, "Available"),
(4, 1, "Available"),
(4, 2, "Available"),
(5, 1, "Available"),
(5, 2, "Available"),
(6, 1, "Available"),
(6, 2, "Available");

insert into LOANS(BORROW_DATE, DUE_DATE, STATUS, RETURN_DATE, MEMBER_ID, COPY_ID, LIBRARIAN_ID)
values 
-- Serena currently borrowed two books
("2026-11-20", "2026-12-04", "BORROWED", null, 1, 49, 1),
("2026-11-21", "2026-12-05", "BORROWED", null, 1, 51, 1),
-- Blair borrowed one book
("2026-11-22", "2026-12-06", "BORROWED", null, 2, 55, 2),
-- Chuck returned his borrowed book
("2026-11-10", "2026-11-24", "RETURNED", "2026-11-20", 3, 57, 1),
-- Nate returned his borrowed book
("2026-11-05", "2026-11-19", "RETURNED", "2026-11-18", 4, 53, 2),
-- Dan has an overdue book
("2026-11-01", "2026-11-15", "OVERDUE", null, 5, 59, 1);

update BOOK_COPIES
set STATUS = "BORROWED"
where COPY_ID in (49, 51, 55, 59);

-- Serena wants to change her email
update members m 
set EMAIL = "Serenavan.dw@gmail.com"
where MEMBER_ID = 1;

-- One copy of Harry Potter is currently damaged
update BOOK_COPIES
set STATUS = "DAMAGED"
where COPY_ID = 50;

-- The copy got repaired
update BOOK_COPIES
set STATUS = "Available"
where COPY_ID = 50;

-- Inserting a test member to demonstrate DELETE
insert into MEMBERS(FIRST_NAME, LAST_NAME, EMAIL, REGISTRATION_DATE)
values ("Fake", "Member", "Fakemember@whatever.com", "2026-11-26");

delete from MEMBERS
where EMAIL = "Fakemember@whatever.com";



