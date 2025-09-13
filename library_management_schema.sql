-- Library Management System SQL Schema

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- 2. Create Tables

-- Authors Table
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    UNIQUE (FirstName, LastName)
);

-- Categories Table
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

-- Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    PublishedYear YEAR,
    CopiesAvailable INT NOT NULL DEFAULT 1
);

-- Members Table
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    JoinDate DATE NOT NULL
);

-- Loans Table
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    CONSTRAINT fk_Loan_Book FOREIGN KEY (BookID) REFERENCES Books(BookID),
    CONSTRAINT fk_Loan_Member FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- BookAuthors Table (Many-to-Many)
CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    CONSTRAINT fk_BookAuthors_Book FOREIGN KEY (BookID) REFERENCES Books(BookID),
    CONSTRAINT fk_BookAuthors_Author FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- BookCategories Table (Many-to-Many)
CREATE TABLE BookCategories (
    BookID INT NOT NULL,
    CategoryID INT NOT NULL,
    PRIMARY KEY (BookID, CategoryID),
    CONSTRAINT fk_BookCategories_Book FOREIGN KEY (BookID) REFERENCES Books(BookID),
    CONSTRAINT fk_BookCategories_Category FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
