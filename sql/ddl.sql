-- ============================================
-- Library Management System - DDL
-- Based on ER Diagram v6
-- ============================================

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Member (supertype)
CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Student subtype
CREATE TABLE Student (
    member_id INT PRIMARY KEY,
    major VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE
);

-- AcadStaff subtype
CREATE TABLE AcadStaff (
    member_id INT PRIMARY KEY,
    department VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE
);

-- Librarian subtype
CREATE TABLE Librarian (
    member_id INT PRIMARY KEY,
    staff_id VARCHAR(50) NOT NULL UNIQUE,
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE
);

-- Contact (separate entity for phone/address)
CREATE TABLE Contact (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    phone VARCHAR(20),
    address VARCHAR(255)
);

-- HasContact (Member - Contact M:N)
CREATE TABLE HasContact (
    member_id INT,
    contact_id INT,
    PRIMARY KEY (member_id, contact_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE,
    FOREIGN KEY (contact_id) REFERENCES Contact(contact_id) ON DELETE CASCADE
);

-- LibraryBranch
CREATE TABLE LibraryBranch (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(255) NOT NULL,
    hours VARCHAR(100)
);

-- StudyRoom (belongs to exactly one branch)
CREATE TABLE StudyRoom (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    capacity INT NOT NULL,
    room_type VARCHAR(50),
    branch_id INT NOT NULL,
    FOREIGN KEY (branch_id) REFERENCES LibraryBranch(branch_id) ON DELETE CASCADE,
    CHECK (capacity > 0)
);

-- Equipment
CREATE TABLE Equipment (
    equip_id INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(100) NOT NULL
);

-- HasEquip (StudyRoom - Equipment M:N)
CREATE TABLE HasEquip (
    room_id INT,
    equip_id INT,
    PRIMARY KEY (room_id, equip_id),
    FOREIGN KEY (room_id) REFERENCES StudyRoom(room_id) ON DELETE CASCADE,
    FOREIGN KEY (equip_id) REFERENCES Equipment(equip_id) ON DELETE CASCADE
);

-- Book
CREATE TABLE Book (
    isbn VARCHAR(20) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    pub_year INT,
    edition VARCHAR(50),
    language VARCHAR(50),
    CHECK (pub_year > 1000 AND pub_year <= 2100)
);

-- Author
CREATE TABLE Author (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- WrittenBy (Book - Author M:N)
CREATE TABLE WrittenBy (
    isbn VARCHAR(20),
    author_id INT,
    PRIMARY KEY (isbn, author_id),
    FOREIGN KEY (isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Author(author_id) ON DELETE CASCADE
);

-- Publisher
CREATE TABLE Publisher (
    pub_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- PublishedBy (Book - Publisher M:N)
CREATE TABLE PublishedBy (
    isbn VARCHAR(20),
    pub_id INT,
    PRIMARY KEY (isbn, pub_id),
    FOREIGN KEY (isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    FOREIGN KEY (pub_id) REFERENCES Publisher(pub_id) ON DELETE CASCADE
);

-- Cites (Book recursive M:N)
CREATE TABLE Cites (
    citing_isbn VARCHAR(20),
    cited_isbn VARCHAR(20),
    PRIMARY KEY (citing_isbn, cited_isbn),
    FOREIGN KEY (citing_isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    FOREIGN KEY (cited_isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    CHECK (citing_isbn <> cited_isbn)
);

-- BookCopy (weak entity, identified by isbn + copy_num)
CREATE TABLE BookCopy (
    isbn VARCHAR(20),
    copy_num INT,
    `condition` VARCHAR(50),
    availability VARCHAR(50) NOT NULL DEFAULT 'available',
    branch_id INT NOT NULL,
    PRIMARY KEY (isbn, copy_num),
    FOREIGN KEY (isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES LibraryBranch(branch_id) ON DELETE CASCADE,
    CHECK (availability IN ('available', 'borrowed')),
    CHECK (copy_num > 0)
);

-- Supply (book supply info per branch)
CREATE TABLE Supply (
    supply_id INT AUTO_INCREMENT PRIMARY KEY,
    quantity INT NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    branch_id INT NOT NULL,
    FOREIGN KEY (isbn) REFERENCES Book(isbn) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES LibraryBranch(branch_id) ON DELETE CASCADE,
    CHECK (quantity > 0)
);

-- BorrowTxn
CREATE TABLE BorrowTxn (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'active',
    member_id INT NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    copy_num INT NOT NULL,
    librarian_id INT,
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE,
    FOREIGN KEY (isbn, copy_num) REFERENCES BookCopy(isbn, copy_num) ON DELETE CASCADE,
    FOREIGN KEY (librarian_id) REFERENCES Librarian(member_id) ON DELETE SET NULL,
    CHECK (status IN ('active', 'returned', 'overdue')),
    CHECK (due_date >= borrow_date)
);

-- Fine (linked to BorrowTxn 1:1)
CREATE TABLE Fine (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,
    txn_id INT UNIQUE NOT NULL,
    FOREIGN KEY (txn_id) REFERENCES BorrowTxn(txn_id) ON DELETE CASCADE,
    CHECK (amount > 0)
);

-- RoomReservation
CREATE TABLE RoomReservation (
    res_id INT AUTO_INCREMENT PRIMARY KEY,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'active',
    member_id INT NOT NULL,
    room_id INT NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Member(member_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES StudyRoom(room_id) ON DELETE CASCADE,
    CHECK (status IN ('active', 'completed', 'cancelled')),
    CHECK (end_time > start_time)
);
