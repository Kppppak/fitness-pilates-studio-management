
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

