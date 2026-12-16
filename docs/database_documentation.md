# Fitness and Pilates Studio Management System

## 1. Project Overview

The Fitness and Pilates Studio Management System is a relational database project designed to manage the daily operations of a fitness and Pilates studio.

The system stores information about clients, employees, instructors, memberships, classes, rooms, bookings, attendance, payments, and expenses.

The main goal is to organize studio operations, maintain data consistency, and simplify management processes.

## 2. Database Information

- Database name: fitness_pilates_studio
- DBMS: PostgreSQL
- Number of tables: 12
- Database type: Relational Database

## 3. Database Tables

### 3.1. clients
Stores personal information about studio clients, including names, contact details, date of birth, registration date, and account status.

### 3.2. employees
Stores employee information, including names, contact details, job positions, hire dates, and salaries.

### 3.3. instructors
Stores instructor-specific information, including specialization and years of experience. Each instructor is linked to an employee record.

### 3.4. memberships
Stores available membership plans, including names, duration, session limits, prices, and descriptions.

### 3.5. client_memberships
Connects clients with purchased memberships. Stores membership start and end dates, remaining sessions, and status.

### 3.6. classes
Stores information about fitness and Pilates classes, including class names, types, and descriptions.

### 3.7. rooms
Stores studio room information, including room names, capacity, and equipment.

### 3.8. class_sessions
Stores scheduled classes, including the class, instructor, room, date, start time, end time, and capacity.

### 3.9. bookings
Stores client reservations for scheduled sessions, including booking dates and booking statuses.

### 3.10. attendance
Stores attendance records linked to bookings, including attendance status and recording date.

### 3.11. payments
Stores payment information, including client, membership, amount, payment date, payment method, and payment status.

### 3.12. expenses
Stores studio expenses, including expense names, categories, amounts, dates, and descriptions.

## 4. Relationships Between Tables

The database uses primary keys and foreign keys to connect related records.

Main relationships:

- Employees and Instructors
- Clients and Client Memberships
- Memberships and Client Memberships
- Classes and Class Sessions
- Instructors and Class Sessions
- Rooms and Class Sessions
- Clients and Bookings
- Class Sessions and Bookings
- Bookings and Attendance
- Clients and Payments
- Client Memberships and Payments

## 5. Database Constraints

The database uses constraints to maintain data integrity:

- PRIMARY KEY — uniquely identifies each record.
- FOREIGN KEY — connects related tables.
- UNIQUE — prevents duplicate values where required.
- NOT NULL — ensures required fields contain values.
- CHECK — validates data according to specified conditions.

## 6. SQL Features Used

The project applies the following SQL concepts:

- CREATE TABLE and database schema design.
- INSERT, UPDATE, and DELETE operations.
- SELECT statements and filtering.
- INNER JOIN and LEFT JOIN.
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX.
- GROUP BY and HAVING.
- Subqueries and Common Table Expressions (CTEs).
- Window functions: RANK, LAG, and SUM OVER.
- Transactions: BEGIN, COMMIT, ROLLBACK, SAVEPOINT.
- Database constraints and data integrity.

## 7. Conclusion

The Fitness and Pilates Studio Management System provides a structured relational database for managing the main operations of a fitness studio.

The project covers client management, memberships, class scheduling, bookings, attendance tracking, payments, and expense management.

It demonstrates the practical application of relational database design and SQL operations using PostgreSQL.