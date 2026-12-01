-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- AGGREGATE FUNCTIONS
-- ============================================

-- 1. Count all clients
SELECT COUNT(*) AS total_clients
FROM clients;

-- 2. Count active and inactive clients
SELECT
    status,
    COUNT(*) AS total_clients
FROM clients
GROUP BY status;

-- 3. Calculate total revenue
SELECT
    SUM(amount) AS total_revenue
FROM payments;

-- 4. Calculate average payment
SELECT
    AVG(amount) AS average_payment
FROM payments;

-- 5. Find the minimum and maximum payment
SELECT
    MIN(amount) AS minimum_payment,
    MAX(amount) AS maximum_payment
FROM payments;

-- 6. Calculate revenue by payment method
SELECT
    payment_method,
    SUM(amount) AS total_revenue,
    COUNT(*) AS number_of_payments
FROM payments
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 7. Count bookings for each class session
SELECT
    cs.session_id,
    cl.class_name,
    COUNT(b.booking_id) AS total_bookings
FROM class_sessions cs
JOIN classes cl
    ON cs.class_id = cl.class_id
LEFT JOIN bookings b
    ON cs.session_id = b.session_id
GROUP BY cs.session_id, cl.class_name
ORDER BY total_bookings DESC;

-- 8. Find classes with more than one booking
SELECT
    cs.session_id,
    cl.class_name,
    COUNT(b.booking_id) AS total_bookings
FROM class_sessions cs
JOIN classes cl
    ON cs.class_id = cl.class_id
JOIN bookings b
    ON cs.session_id = b.session_id
GROUP BY cs.session_id, cl.class_name
HAVING COUNT(b.booking_id) > 1;

-- 9. Calculate total expenses
SELECT
    SUM(amount) AS total_expenses
FROM expenses;

-- 10. Calculate profit (revenue minus expenses)
SELECT
    (SELECT SUM(amount) FROM payments) -
    (SELECT SUM(amount) FROM expenses) AS total_profit;
