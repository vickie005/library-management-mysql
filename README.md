# 📚 Library Management System (MySQL Project)

## 📌 Project Overview

This project implements a **Library Management System** using **MySQL**.  
It is designed to manage **books, authors, categories, members, staff, and borrowing records** in a relational database.  
The database ensures data consistency and relationships using **primary keys, foreign keys, and constraints**.

---

## 🎯 Features

- Manage **books** with details such as title, ISBN, author, category, and availability.
- Track **authors** and their books.
- Organize books into **categories**.
- Register **library members** and their contact information.
- Record **borrowing transactions** with due dates and return tracking.
- Identify **overdue books**.
- Support for **staff accounts** who manage the system.

---

## 🏗️ Database Schema

### Main Entities:

1. **Authors** – stores author information.  
2. **Categories** – stores book categories.  
3. **Books** – details of books available in the library.  
4. **Members** – registered library users.  
5. **Staff** – staff managing the system.  
6. **BorrowRecords** – transaction records of borrowed and returned books.  

### Relationships:

- One **author** can write many **books**.  
- One **category** can have many **books**.  
- One **member** can borrow many **books**.  
- One **book** can be borrowed by many **members** (via BorrowRecords).  

---

## ⚙️ Installation & Setup

### 1. Prerequisites

- Install **MySQL Server** (or use XAMPP/WAMP with MySQL).  
- Install **MySQL Workbench** or use **MySQL Shell**.  

### 2. Import Database

1. Open MySQL Shell or Workbench.  
2. Switch to SQL mode (if using Shell):  

Connect to your MySQL server:
  \connect root@localhost

Run the project file:
  source path/to/library_db.sql
or
  \. path/to/library_db.sql

## 📂 File Structure

📦 Library-Management-System
 ┣ 📄 library_db.sql   # Main SQL script (schema + sample data + queries)
 ┣ 📄 README.md        # Project documentation

## 📊 Sample Queries

Some useful queries included in the script:

View all books with authors and categories.

List all borrowed books with member names.

Show overdue books (due date passed, not returned).

Count how many books each member has borrowed.

## 🚀 Future Improvements

Add fines/penalties for overdue books.

Support book reservations.

Implement user authentication for staff.

Extend to a full web application using PHP/Node.js + MySQL.

## 👨‍💻 Author

Victory Mwendwa
📧 mwendwavictory29@gmail.com

