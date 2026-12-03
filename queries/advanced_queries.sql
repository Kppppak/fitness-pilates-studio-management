
-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- ADVANCED SQL QUERIES
-- ============================================

-- 1. Find clients who have made payments above the average payment
SELECT
    c.first_name,
    c.last_name,
    p.amount
FROM clients c
JOIN payments p
    ON c.client_id = p.client_id
WHERE p.amount > (
    SELECT AVG(amount)
    FROM payments
)
ORDER BY p.amount DESC;

-- 2. Find clients who have at least one booking
SELECT
    first_name,
    last_name
FROM clients c
WHERE EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.client_id = c.client_id
);

-- 3. Calculate total payments for each client using CTE
WITH client_revenue AS (
    SELECT
        client_id,
        SUM(amount) AS total_paid
    FROM payments
    GROUP BY client_id
)
SELECT
    c.first_name,
    c.last_name,
    cr.total_paid
FROM clients c
JOIN client_revenue cr
    ON c.client_id = cr.client_id
ORDER BY cr.total_paid DESC;

-- 4. Classify clients based on total payments
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_paid,
    CASE
        WHEN SUM(p.amount) >= 15000 THEN 'VIP'
        WHEN SUM(p.amount) >= 8000 THEN 'Regular'
        ELSE 'Basic'
    END AS client_category
FROM clients c
JOIN payments p
    ON c.client_id = p.client_id
GROUP BY c.client_id, c.first_name, c.last_name
ORDER BY total_paid DESC;

-- 5. Rank clients by total payments
SELECT
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_paid,
    RANK() OVER (
        ORDER BY SUM(p.amount) DESC
    ) AS payment_rank
FROM clients c
JOIN payments p
    ON c.client_id = p.client_id
GROUP BY c.client_id, c.first_name, c.last_name
ORDER BY payment_rank;

-- 6. Find the most expensive membership
SELECT
    membership_name,
    price
FROM memberships
WHERE price = (
    SELECT MAX(price)
    FROM memberships
);

-- 7. Calculate booking count for each client
SELECT
    c.first_name,
    c.last_name,
    COUNT(b.booking_id) AS total_bookings
FROM clients c
LEFT JOIN bookings b
    ON c.client_id = b.client_id
GROUP BY c.client_id, c.first_name, c.last_name
ORDER BY total_bookings DESC;

-- 8. Find sessions with booking numbers above the average
WITH session_bookings AS (
    SELECT
        cs.session_id,
        cl.class_name,
        COUNT(b.booking_id) AS booking_count
    FROM class_sessions cs
    JOIN classes cl
        ON cs.class_id = cl.class_id
    LEFT JOIN bookings b
        ON cs.session_id = b.session_id
    GROUP BY cs.session_id, cl.class_name
)
SELECT *
FROM session_bookings
WHERE booking_count > (
    SELECT AVG(booking_count)
    FROM session_bookings
)
ORDER BY booking_count DESC;

-- 9. Show payment amounts with previous payment using LAG
SELECT
    payment_id,
    payment_date,
    amount,
    LAG(amount) OVER (
        ORDER BY payment_date, payment_id
    ) AS previous_payment
FROM payments;

-- 10. Calculate cumulative revenue
SELECT
    payment_id,
    payment_date,
    amount,
    SUM(amount) OVER (
        ORDER BY payment_date, payment_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM payments;
