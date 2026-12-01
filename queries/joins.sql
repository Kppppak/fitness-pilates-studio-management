-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- ============================================

-- 1. Display clients and their memberships
SELECT
    c.first_name,
    c.last_name,
    m.membership_name,
    cm.start_date,
    cm.end_date
FROM clients c
JOIN client_memberships cm
    ON c.client_id = cm.client_id
JOIN memberships m
    ON cm.membership_id = m.membership_id;

-- 2. Display class sessions with class names and instructors
SELECT
    cs.session_date,
    cs.start_time,
    cl.class_name,
    e.first_name AS instructor_first_name,
    e.last_name AS instructor_last_name
FROM class_sessions cs
JOIN classes cl
    ON cs.class_id = cl.class_id
JOIN instructors i
    ON cs.instructor_id = i.instructor_id
JOIN employees e
    ON i.employee_id = e.employee_id
ORDER BY cs.session_date, cs.start_time;

-- 3. Display bookings with client and session information
SELECT
    b.booking_id,
    c.first_name,
    c.last_name,
    cs.session_date,
    cs.start_time,
    b.status
FROM bookings b
JOIN clients c
    ON b.client_id = c.client_id
JOIN class_sessions cs
    ON b.session_id = cs.session_id;

-- 4. Display payments with client names
SELECT
    p.payment_id,
    c.first_name,
    c.last_name,
    p.amount,
    p.payment_date,
    p.payment_method
FROM payments p
JOIN clients c
    ON p.client_id = c.client_id;

-- 5. Display all clients, including those without bookings
SELECT
    c.first_name,
    c.last_name,
    b.booking_id,
    b.status
FROM clients c
LEFT JOIN bookings b
    ON c.client_id = b.client_id
ORDER BY c.client_id;

-- 6. Display classes and their rooms
SELECT
    cl.class_name,
    cs.session_date,
    r.room_name,
    r.capacity
FROM class_sessions cs
JOIN classes cl
    ON cs.class_id = cl.class_id
JOIN rooms r
    ON cs.room_id = r.room_id
ORDER BY cs.session_date;
