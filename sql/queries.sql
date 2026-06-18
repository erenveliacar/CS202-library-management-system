-- ============================================
-- Library Management System - Queries
-- ============================================

USE library_db;

-- 1. List all members with their roles
SELECT m.member_id, m.name,
    CASE
        WHEN s.member_id IS NOT NULL THEN 'Student'
        WHEN a.member_id IS NOT NULL THEN 'AcadStaff'
        WHEN l.member_id IS NOT NULL THEN 'Librarian'
    END AS role
FROM Member m
LEFT JOIN Student s ON m.member_id = s.member_id
LEFT JOIN AcadStaff a ON m.member_id = a.member_id
LEFT JOIN Librarian l ON m.member_id = l.member_id;

-- 2. List all books with their authors
SELECT b.isbn, b.title, GROUP_CONCAT(a.name SEPARATOR ', ') AS authors
FROM Book b
JOIN WrittenBy wb ON b.isbn = wb.isbn
JOIN Author a ON wb.author_id = a.author_id
GROUP BY b.isbn, b.title;

-- 3. List all available book copies
SELECT bc.isbn, b.title, bc.copy_num, bc.condition, lb.location
FROM BookCopy bc
JOIN Book b ON bc.isbn = b.isbn
JOIN LibraryBranch lb ON bc.branch_id = lb.branch_id
WHERE bc.availability = 'available';

-- 4. List all active borrow transactions
SELECT bt.txn_id, m.name AS member, b.title, bt.borrow_date, bt.due_date
FROM BorrowTxn bt
JOIN Member m ON bt.member_id = m.member_id
JOIN Book b ON bt.isbn = b.isbn
WHERE bt.status = 'active';

-- 5. List overdue borrowings
SELECT bt.txn_id, m.name AS member, b.title, bt.due_date,
    DATEDIFF(CURDATE(), bt.due_date) AS days_overdue
FROM BorrowTxn bt
JOIN Member m ON bt.member_id = m.member_id
JOIN Book b ON bt.isbn = b.isbn
WHERE bt.status = 'active' AND bt.due_date < CURDATE()
ORDER BY days_overdue DESC;

-- 6. Members with most borrow transactions
SELECT m.member_id, m.name, COUNT(bt.txn_id) AS total_borrows
FROM Member m
JOIN BorrowTxn bt ON m.member_id = bt.member_id
GROUP BY m.member_id, m.name
ORDER BY total_borrows DESC;

-- 7. List all fines with member info
SELECT f.fine_id, m.name AS member, b.title, f.amount, bt.due_date
FROM Fine f
JOIN BorrowTxn bt ON f.txn_id = bt.txn_id
JOIN Member m ON bt.member_id = m.member_id
JOIN Book b ON bt.isbn = b.isbn;

-- 8. List study rooms with equipment
SELECT sr.room_id, sr.room_type, sr.capacity, lb.location,
    GROUP_CONCAT(e.type SEPARATOR ', ') AS equipment
FROM StudyRoom sr
JOIN LibraryBranch lb ON sr.branch_id = lb.branch_id
LEFT JOIN HasEquip he ON sr.room_id = he.room_id
LEFT JOIN Equipment e ON he.equip_id = e.equip_id
GROUP BY sr.room_id, sr.room_type, sr.capacity, lb.location;

-- 9. List active room reservations
SELECT rr.res_id, m.name AS member, sr.room_type,
    rr.date, rr.start_time, rr.end_time
FROM RoomReservation rr
JOIN Member m ON rr.member_id = m.member_id
JOIN StudyRoom sr ON rr.room_id = sr.room_id
WHERE rr.status = 'active';

-- 10. Books with multiple authors
SELECT b.isbn, b.title, COUNT(wb.author_id) AS author_count
FROM Book b
JOIN WrittenBy wb ON b.isbn = wb.isbn
GROUP BY b.isbn, b.title
HAVING author_count > 1;
