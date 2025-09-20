-- Create Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- ==========================
-- 1. Members Table
-- ==========================
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    MembershipDate DATE NOT NULL
);

-- ==========================
-- 2. Books Table
-- ==========================
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    Publisher VARCHAR(100),
    YearPublished INT,
    CopiesAvailable INT DEFAULT 1 CHECK (CopiesAvailable >= 0)
);

-- ==========================
-- 3. Staff Table
-- ==========================
CREATE TABLE Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL
);

-- ==========================
-- 4. Loans Table (One-to-Many: Members → Loans, Books → Loans)
-- ==========================
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    StaffID INT NOT NULL,
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    CONSTRAINT fk_loans_member FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE,
    CONSTRAINT fk_loans_book FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    CONSTRAINT fk_loans_staff FOREIGN KEY (StaffID) REFERENCES Staff(StaffID) ON DELETE SET NULL
);

-- ==========================
-- 5. Reservations Table (Many-to-Many: Members ↔ Books)
-- ==========================
CREATE TABLE Reservations (
    ReservationID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    ReservationDate DATE NOT NULL,
    Status ENUM('Pending','Fulfilled','Cancelled') DEFAULT 'Pending',
    CONSTRAINT fk_reservation_member FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE,
    CONSTRAINT fk_reservation_book FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    UNIQUE (MemberID, BookID) -- A member can’t reserve the same book multiple times at once
);

-- ==========================
-- 6. Payments Table (Optional for fines)
-- ==========================
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    Amount DECIMAL(8,2) NOT NULL,
    PaymentDate DATE NOT NULL,
    Description VARCHAR(200),
    CONSTRAINT fk_payment_member FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE
);
