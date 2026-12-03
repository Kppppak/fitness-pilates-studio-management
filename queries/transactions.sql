
-- =========================================
-- TRANSACTIONS
-- Fitness and Pilates Studio Management System
-- =========================================

-- Create a temporary table for safe demonstrations
CREATE TEMP TABLE transaction_demo (
    id INTEGER PRIMARY KEY,
    description VARCHAR(100)
);

-- 1. BEGIN and COMMIT
-- BEGIN starts a transaction.
-- COMMIT saves all changes.

BEGIN;

INSERT INTO transaction_demo (id, description)
VALUES (1, 'Transaction committed successfully');

COMMIT;

SELECT * FROM transaction_demo;


-- 2. ROLLBACK
-- ROLLBACK cancels all changes made in the transaction.

BEGIN;

INSERT INTO transaction_demo (id, description)
VALUES (2, 'This transaction will be rolled back');

ROLLBACK;

SELECT * FROM transaction_demo;


-- 3. SAVEPOINT
-- SAVEPOINT creates an intermediate point in a transaction.
-- ROLLBACK TO SAVEPOINT cancels changes made after that point.

BEGIN;

INSERT INTO transaction_demo (id, description)
VALUES (3, 'This record will be saved');

SAVEPOINT save_point_1;

INSERT INTO transaction_demo (id, description)
VALUES (4, 'This record will be rolled back');

ROLLBACK TO SAVEPOINT save_point_1;

COMMIT;

SELECT * FROM transaction_demo;


-- 4. Clean up the temporary table
DROP TABLE transaction_demo;

