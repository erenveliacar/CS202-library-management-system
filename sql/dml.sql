-- ============================================
-- Library Management System - DML
-- Sample Data
-- ============================================

USE library_db;

-- LibraryBranch
INSERT INTO LibraryBranch (branch_id, location, hours) VALUES
(1, 'North Campus', '08:00-22:00'),
(2, 'Engineering Building', '09:00-21:00'),
(3, 'South Campus', '08:30-20:00');

-- Member (no role column - ISA handles it)
INSERT INTO Member (member_id, name) VALUES
(1,  'Ayse Unal'),
(2,  'Mehmet Demir'),
(3,  'Zeynep Bakir'),
(4,  'Ali Can'),
(5,  'Ozge Ak'),
(6,  'Cenk Ural'),
(7,  'Eren Acar'),
(8,  'Emre Sefer'),
(9,  'Huseyin Ulusoy'),
(10, 'Tugce Ozgirgin');

-- Student
INSERT INTO Student (member_id, major) VALUES
(1,  'Computer Science'),
(2,  'Industrial Engineering'),
(3,  'Mathematics'),
(4,  'Physics'),
(10, 'Software Engineering');

-- AcadStaff
INSERT INTO AcadStaff (member_id, department) VALUES
(5, 'Computer Engineering'),
(6, 'Electrical Engineering'),
(7, 'Mathematics');

-- Librarian
INSERT INTO Librarian (member_id, staff_id) VALUES
(8, 'LIB001'),
(9, 'LIB002');

-- Contact (no type column)
INSERT INTO Contact (contact_id, phone, address) VALUES
(1,  '05550243434', 'Nisantepe Street No:11, Istanbul'),
(2,  '05454234242', 'Bagdat Avenue No:45, Istanbul'),
(3,  '05747738803', 'Besiktas No:36, Istanbul'),
(4,  '05550434004', 'Kosuyolu No:32, Istanbul'),
(5,  '05350035005', 'University Campus Building EF'),
(6,  '05550000006', 'University Campus Building LF'),
(7,  '05450900007', 'Engineering Faculty Office 101'),
(8,  '05550000018', 'Main Library Desk'),
(9,  '05550000009', 'Engineering Library Desk'),
(10, '05550090010', 'Nef Apartment No:9, Istanbul');

-- HasContact
INSERT INTO HasContact (member_id, contact_id) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10),
(1,  2),
(5,  6);

-- StudyRoom
INSERT INTO StudyRoom (room_id, capacity, room_type, branch_id) VALUES
(1, 4,  'Individual', 1),
(2, 6,  'Group',      1),
(3, 10, 'Seminar',    2),
(4, 7,  'Project',    2),
(5, 2,  'StaffOnly',  3);

-- Equipment (only type column)
INSERT INTO Equipment (equip_id, type) VALUES
(1, 'Projector'),
(2, 'Whiteboard'),
(3, 'PC'),
(4, 'Speaker'),
(5, 'Camera');

-- HasEquip
INSERT INTO HasEquip (room_id, equip_id) VALUES
(1, 2),
(2, 2),
(2, 3),
(3, 1),
(3, 2),
(4, 1),
(4, 3),
(4, 5),
(5, 3);

-- Book
INSERT INTO Book (isbn, title, pub_year, edition, language) VALUES
('978-0-13-468599-1', 'The Pragmatic Programmer',        1999, '1st', 'English'),
('978-0-13-110362-7', 'The C Programming Language',      1988, '2nd', 'English'),
('978-0-13-235088-4', 'Introduction to Algorithms',      2009, '3rd', 'English'),
('978-0-13-468601-1', 'Clean Code',                      2008, '1st', 'English'),
('978-0-13-110363-4', 'Design Patterns',                 1994, '1st', 'English'),
('978-0-13-235089-1', 'Artificial Intelligence',         2020, '4th', 'English'),
('978-0-13-468602-8', 'Database System Concepts',        2019, '7th', 'English'),
('978-0-13-110364-1', 'Computer Networks',               2011, '5th', 'English'),
('978-0-13-235090-7', 'Operating System Concepts',       2018, '10th','English'),
('978-0-13-468603-5', 'Compilers: Principles Techniques',1986, '1st', 'English');

-- Author
INSERT INTO Author (author_id, name) VALUES
(1,  'Andrew Hunt'),
(2,  'David Thomas'),
(3,  'Brian Kernighan'),
(4,  'Dennis Ritchie'),
(5,  'Thomas Cormen'),
(6,  'Robert Martin'),
(7,  'Erich Gamma'),
(8,  'Stuart Russell'),
(9,  'Abraham Silberschatz'),
(10, 'Andrew Tanenbaum'),
(11, 'Alfred Aho');

-- WrittenBy
INSERT INTO WrittenBy (isbn, author_id) VALUES
('978-0-13-468599-1', 1),
('978-0-13-468599-1', 2),
('978-0-13-110362-7', 3),
('978-0-13-110362-7', 4),
('978-0-13-235088-4', 5),
('978-0-13-468601-1', 6),
('978-0-13-110363-4', 7),
('978-0-13-235089-1', 8),
('978-0-13-468602-8', 9),
('978-0-13-110364-1', 10),
('978-0-13-235090-7', 9),
('978-0-13-468603-5', 11);

-- Publisher
INSERT INTO Publisher (pub_id, name) VALUES
(1, 'Addison-Wesley'),
(2, 'Prentice Hall'),
(3, 'MIT Press'),
(4, 'O Reilly');

-- PublishedBy
INSERT INTO PublishedBy (isbn, pub_id) VALUES
('978-0-13-468599-1', 1),
('978-0-13-110362-7', 2),
('978-0-13-235088-4', 3),
('978-0-13-468601-1', 2),
('978-0-13-110363-4', 1),
('978-0-13-235089-1', 2),
('978-0-13-468602-8', 2),
('978-0-13-110364-1', 2),
('978-0-13-235090-7', 2),
('978-0-13-468603-5', 1);

-- Cites (book references)
INSERT INTO Cites (citing_isbn, cited_isbn) VALUES
('978-0-13-468599-1', '978-0-13-110362-7'),
('978-0-13-235088-4', '978-0-13-110362-7'),
('978-0-13-468601-1', '978-0-13-110363-4'),
('978-0-13-235089-1', '978-0-13-235088-4');

-- BookCopy (weak entity - stored at branch)
INSERT INTO BookCopy (isbn, copy_num, `condition`, availability, branch_id) VALUES
('978-0-13-468599-1', 1, 'Good',      'available',   1),
('978-0-13-468599-1', 2, 'Fair',      'borrowed',    1),
('978-0-13-468599-1', 3, 'Good',      'available',   2),
('978-0-13-110362-7', 1, 'Excellent', 'available',   1),
('978-0-13-110362-7', 2, 'Good',      'borrowed',    2),
('978-0-13-235088-4', 1, 'Good',      'available',   2),
('978-0-13-235088-4', 2, 'Fair',      'available',   3),
('978-0-13-468601-1', 1, 'Excellent', 'available',   1),
('978-0-13-468601-1', 2, 'Good',      'borrowed',    3),
('978-0-13-110363-4', 1, 'Good',      'available',   2),
('978-0-13-235089-1', 1, 'Good',      'available',   1),
('978-0-13-235089-1', 2, 'Fair',      'borrowed',    2),
('978-0-13-468602-8', 1, 'Excellent', 'available',   3),
('978-0-13-468602-8', 2, 'Good',      'available',   1),
('978-0-13-110364-1', 1, 'Good',      'borrowed',    2),
('978-0-13-235090-7', 1, 'Good',      'available',   1),
('978-0-13-235090-7', 2, 'Fair',      'available',   3),
('978-0-13-468603-5', 1, 'Excellent', 'available',   2),
('978-0-13-468603-5', 2, 'Good',      'available',   1),
('978-0-13-110363-4', 2, 'Fair',      'borrowed',    3);

-- Supply
INSERT INTO Supply (supply_id, quantity, isbn, branch_id) VALUES
(1, 3, '978-0-13-468599-1', 1),
(2, 2, '978-0-13-110362-7', 1),
(3, 2, '978-0-13-235088-4', 2),
(4, 2, '978-0-13-468601-1', 1),
(5, 1, '978-0-13-110363-4', 2),
(6, 2, '978-0-13-235089-1', 1),
(7, 2, '978-0-13-468602-8', 3),
(8, 1, '978-0-13-110364-1', 2),
(9, 2, '978-0-13-235090-7', 1),
(10,2, '978-0-13-468603-5', 2);

-- BorrowTxn (15 transactions)
INSERT INTO BorrowTxn (txn_id, borrow_date, due_date, return_date, status, member_id, isbn, copy_num, librarian_id) VALUES
(1,  '2026-01-05', '2026-01-19', '2026-01-18', 'returned', 1, '978-0-13-468599-1', 1, 8),
(2,  '2026-01-10', '2026-01-24', '2026-01-23', 'returned', 2, '978-0-13-110362-7', 1, 8),
(3,  '2026-01-15', '2026-01-29', NULL,          'active',   3, '978-0-13-468599-1', 2, 9),
(4,  '2026-01-20', '2026-02-03', '2026-02-10', 'overdue',  4, '978-0-13-110362-7', 2, 8),
(5,  '2026-01-22', '2026-02-05', NULL,          'active',   5, '978-0-13-468601-1', 2, 9),
(6,  '2026-02-01', '2026-02-15', '2026-02-14', 'returned', 1, '978-0-13-235088-4', 1, 8),
(7,  '2026-02-05', '2026-02-19', NULL,          'active',   2, '978-0-13-235089-1', 2, 9),
(8,  '2026-02-10', '2026-02-24', '2026-03-05', 'overdue',  6, '978-0-13-110363-4', 2, 8),
(9,  '2026-02-12', '2026-02-26', NULL,          'active',   7, '978-0-13-110364-1', 1, 9),
(10, '2026-02-15', '2026-03-01', '2026-02-28', 'returned', 3, '978-0-13-235090-7', 1, 8),
(11, '2026-02-20', '2026-03-06', '2026-03-15', 'overdue',  4, '978-0-13-468602-8', 1, 9),
(12, '2026-03-01', '2026-03-15', NULL,          'active',   1, '978-0-13-468603-5', 1, 8),
(13, '2026-03-05', '2026-03-19', '2026-03-18', 'returned', 5, '978-0-13-235088-4', 2, 9),
(14, '2026-03-10', '2026-03-24', '2026-04-01', 'overdue',  2, '978-0-13-235090-7', 2, 8),
(15, '2026-03-15', '2026-03-29', NULL,          'active',   6, '978-0-13-468602-8', 2, 9);

-- Fine (5 fines for overdue)
INSERT INTO Fine (fine_id, amount, txn_id) VALUES
(1, 15.00, 4),
(2, 22.50, 8),
(3, 27.00, 11),
(4, 19.50, 14),
(5, 12.00, 3);

-- RoomReservation (10 reservations)
INSERT INTO RoomReservation (res_id, date, start_time, end_time, status, member_id, room_id) VALUES
(1,  '2026-03-01', '09:00', '11:00', 'completed', 1,  1),
(2,  '2026-03-01', '13:00', '15:00', 'completed', 2,  2),
(3,  '2026-03-02', '10:00', '12:00', 'completed', 5,  5),
(4,  '2026-03-03', '14:00', '16:00', 'completed', 3,  3),
(5,  '2026-03-05', '09:00', '10:00', 'cancelled', 4,  1),
(6,  '2026-03-10', '11:00', '13:00', 'active',    6,  4),
(7,  '2026-03-10', '14:00', '16:00', 'active',    7,  5),
(8,  '2026-03-12', '09:00', '11:00', 'active',    1,  2),
(9,  '2026-03-15', '13:00', '15:00', 'active',    5,  3),
(10, '2026-03-20', '10:00', '12:00', 'active',    2,  4);
