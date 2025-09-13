# Library Management System SQL Schema

This project contains the SQL schema for a Library Management System, designed for a database assignment.

## Features

- Well-structured relational database schema
- Proper constraints: PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE
- Relationships: One-to-Many and Many-to-Many

## How to Use

1. Open your MySQL client (e.g., MySQL Workbench, phpMyAdmin, or command line).
2. Run the `library_management_schema.sql` file to create the database and all tables.

```
SOURCE path/to/library_management_schema.sql;
```

## Tables Included

- Authors
- Categories
- Books
- Members
- Loans
- BookAuthors (for many-to-many between Books and Authors)
- BookCategories (for many-to-many between Books and Categories)

## Assignment Requirements Covered

- Real-world use case: Library Management System
- Well-structured tables
- Proper constraints (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE)
- Relationships (One-to-Many, Many-to-Many)
- All SQL in a single file

## Author

- M Magwaza

---

Feel free to modify or extend the schema for your own use case.
