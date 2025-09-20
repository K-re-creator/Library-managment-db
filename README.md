# Library Management Database (MySQL)

## Overview
This project implements a **Library Management System** database in MySQL.  
It manages members, books, staff, loans, reservations, and payments.  

## Features
- Member registration and management
- Book catalog with available copies
- Loans (who borrowed which book and when)
- Reservations (many-to-many between members and books)
- Payments for fines

## How to Run
1. Open MySQL Workbench (or your SQL client).
2. Run the script `library_management.sql`.
3. The database `LibraryDB` will be created with all required tables and constraints.

## Notes
- All relationships include `PRIMARY KEY` and `FOREIGN KEY` constraints.
- Sample data is not included, but you can insert records after creating the schema.
