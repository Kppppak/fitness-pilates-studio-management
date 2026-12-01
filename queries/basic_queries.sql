
-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- BASIC SQL QUERIES
-- ============================================

-- 1. Display all clients
SELECT *
FROM clients;

-- 2. Display active clients
SELECT *
FROM clients
WHERE status = 'active';

-- 3. Find a client by email
SELECT *
FROM clients
WHERE email = 'emma.johnson@email.com';

-- 4. Display employees ordered by salary
SELECT first_name, last_name, position, salary
FROM employees
ORDER BY salary DESC;

-- 5. Display unique employee positions
SELECT DISTINCT position
FROM employees;

-- 6. Display the five most expensive memberships
SELECT membership_name, price
FROM memberships
ORDER BY price DESC
LIMIT 5;

-- 7. Find clients registered after March 1, 2026
SELECT first_name, last_name, registration_date
FROM clients
WHERE registration_date > '2026-03-01'
ORDER BY registration_date;

-- 8. Find classes of Pilates type
SELECT class_name, description
FROM classes
WHERE class_type = 'pilates';

-- 9. Find employees with salary between 30000 and 50000
SELECT first_name, last_name, salary
FROM employees
WHERE salary BETWEEN 30000 AND 50000
ORDER BY salary DESC;

-- 10. Find clients whose names start with 'A'
SELECT *
FROM clients
WHERE first_name LIKE 'A%';
