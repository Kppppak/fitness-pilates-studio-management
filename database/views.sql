-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- VIEWS
-- ============================================
-- Saved queries. The web interface reads its pages from these views,
-- and they can be used like tables in pgAdmin or psql, for example:
--     SELECT * FROM v_schedule WHERE free_places > 0;
-- Run after schema.sql.

-- 1. CLIENTS WITH THEIR CURRENT MEMBERSHIP
CREATE VIEW v_clients AS
SELECT
    c.client_id,
    c.first_name,
    c.last_name,
    c.first_name || ' ' || c.last_name AS client,
    c.email,
    c.phone,
    c.date_of_birth,
    c.registration_date,
    c.status,
    m.membership_name AS current_plan,
    cm.end_date AS plan_until,
    cm.remaining_sessions AS sessions_left
FROM clients c
LEFT JOIN LATERAL (
    -- the membership valid today that ends last
    SELECT x.membership_id, x.end_date, x.remaining_sessions
    FROM client_memberships x
    WHERE x.client_id = c.client_id
      AND x.status = 'active'
      AND CURRENT_DATE BETWEEN x.start_date AND x.end_date
    ORDER BY x.end_date DESC
    LIMIT 1
) cm ON TRUE
LEFT JOIN memberships m
    ON m.membership_id = cm.membership_id
ORDER BY c.last_name, c.first_name;

COMMENT ON VIEW v_clients IS 'Clients with the membership that is valid today';


-- 2. SCHEDULE: SESSIONS WITH BOOKED AND FREE PLACES
CREATE VIEW v_schedule AS
SELECT
    cs.session_id,
    cs.session_date,
    cs.start_time,
    cs.end_time,
    cl.class_name,
    cl.class_type,
    e.first_name || ' ' || e.last_name AS instructor,
    r.room_name,
    cs.capacity,
    COUNT(b.booking_id) FILTER (WHERE b.status <> 'cancelled') AS booked,
    cs.capacity - COUNT(b.booking_id) FILTER (WHERE b.status <> 'cancelled') AS free_places
FROM class_sessions cs
JOIN classes cl
    ON cl.class_id = cs.class_id
JOIN instructors i
    ON i.instructor_id = cs.instructor_id
JOIN employees e
    ON e.employee_id = i.employee_id
JOIN rooms r
    ON r.room_id = cs.room_id
LEFT JOIN bookings b
    ON b.session_id = cs.session_id
GROUP BY cs.session_id, cl.class_name, cl.class_type, e.first_name, e.last_name, r.room_name
ORDER BY cs.session_date, cs.start_time;

COMMENT ON VIEW v_schedule IS 'Class sessions with instructor, room, booked and free places';


-- 3. BOOKINGS WITH CLIENT, SESSION AND ATTENDANCE
CREATE VIEW v_bookings AS
SELECT
    b.booking_id,
    b.client_id,
    c.first_name || ' ' || c.last_name AS client,
    b.session_id,
    cs.session_date,
    cs.start_time,
    cl.class_name,
    e.first_name || ' ' || e.last_name AS instructor,
    b.status AS booking_status,
    a.attendance_status,
    b.booking_date AS booked_at
FROM bookings b
JOIN clients c
    ON c.client_id = b.client_id
JOIN class_sessions cs
    ON cs.session_id = b.session_id
JOIN classes cl
    ON cl.class_id = cs.class_id
JOIN instructors i
    ON i.instructor_id = cs.instructor_id
JOIN employees e
    ON e.employee_id = i.employee_id
LEFT JOIN attendance a
    ON a.booking_id = b.booking_id
ORDER BY cs.session_date DESC, cs.start_time, client;

COMMENT ON VIEW v_bookings IS 'Bookings with client, session and attendance';


-- 4. MEMBERSHIPS SOLD TO CLIENTS
CREATE VIEW v_client_memberships AS
SELECT
    cm.client_membership_id,
    cm.client_id,
    c.first_name || ' ' || c.last_name AS client,
    m.membership_name AS plan,
    cm.start_date,
    cm.end_date,
    m.session_limit,
    cm.remaining_sessions AS sessions_left,
    cm.status,
    (cm.status = 'active' AND CURRENT_DATE BETWEEN cm.start_date AND cm.end_date) AS valid_today
FROM client_memberships cm
JOIN clients c
    ON c.client_id = cm.client_id
JOIN memberships m
    ON m.membership_id = cm.membership_id
ORDER BY cm.end_date DESC, client;

COMMENT ON VIEW v_client_memberships IS 'Memberships sold to clients, with sessions left';


-- 5. MEMBERSHIPS ENDING WITHIN 7 DAYS
CREATE VIEW v_memberships_ending AS
SELECT
    c.first_name || ' ' || c.last_name AS client,
    c.phone,
    m.membership_name AS plan,
    cm.end_date,
    cm.remaining_sessions AS sessions_left
FROM client_memberships cm
JOIN clients c
    ON c.client_id = cm.client_id
JOIN memberships m
    ON m.membership_id = cm.membership_id
WHERE cm.status = 'active'
  AND cm.end_date BETWEEN CURRENT_DATE AND CURRENT_DATE + 7
ORDER BY cm.end_date;

COMMENT ON VIEW v_memberships_ending IS 'Active memberships that end within the next 7 days';


-- 6. MEMBERSHIP PLANS AND HOW MANY WERE SOLD
CREATE VIEW v_plans AS
SELECT
    m.membership_id,
    m.membership_name AS plan,
    m.price,
    m.duration_days,
    m.session_limit,
    m.description,
    COUNT(cm.client_membership_id) AS sold
FROM memberships m
LEFT JOIN client_memberships cm
    ON cm.membership_id = m.membership_id
GROUP BY m.membership_id
ORDER BY m.price;

COMMENT ON VIEW v_plans IS 'Membership plans and how many of each were sold';


-- 7. PAYMENTS WITH CLIENT AND PLAN
CREATE VIEW v_payments AS
SELECT
    p.payment_id,
    p.client_id,
    c.first_name || ' ' || c.last_name AS client,
    m.membership_name AS plan,
    p.amount,
    p.payment_method,
    p.payment_status,
    p.payment_date
FROM payments p
JOIN clients c
    ON c.client_id = p.client_id
LEFT JOIN client_memberships cm
    ON cm.client_membership_id = p.client_membership_id
LEFT JOIN memberships m
    ON m.membership_id = cm.membership_id
ORDER BY p.payment_date DESC;

COMMENT ON VIEW v_payments IS 'Payments with client and membership plan';


-- 8. EMPLOYEES
CREATE VIEW v_employees AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS employee,
    e.position,
    e.email,
    e.phone,
    e.hire_date,
    e.salary,
    i.instructor_id IS NOT NULL AS is_instructor,
    i.specialization
FROM employees e
LEFT JOIN instructors i
    ON i.employee_id = e.employee_id
ORDER BY e.position, e.last_name;

COMMENT ON VIEW v_employees IS 'Employees; instructors are marked';


-- 9. INSTRUCTORS AND THEIR WORKLOAD
CREATE VIEW v_instructors AS
WITH per_session AS (
    SELECT
        cs.session_id,
        cs.instructor_id,
        EXTRACT(EPOCH FROM cs.end_time - cs.start_time) / 3600 AS hours,
        COUNT(b.booking_id) FILTER (WHERE b.status <> 'cancelled') AS booked
    FROM class_sessions cs
    LEFT JOIN bookings b
        ON b.session_id = cs.session_id
    GROUP BY cs.session_id
)
SELECT
    i.instructor_id,
    e.first_name || ' ' || e.last_name AS instructor,
    i.specialization,
    i.experience_years,
    COUNT(ps.session_id) AS sessions,
    ROUND(COALESCE(SUM(ps.hours), 0), 1) AS hours,
    COALESCE(SUM(ps.booked), 0) AS clients_taught
FROM instructors i
JOIN employees e
    ON e.employee_id = i.employee_id
LEFT JOIN per_session ps
    ON ps.instructor_id = i.instructor_id
GROUP BY i.instructor_id, e.first_name, e.last_name
ORDER BY sessions DESC, instructor;

COMMENT ON VIEW v_instructors IS 'Instructors with sessions taught, hours and clients';


-- 10. KEY NUMBERS FOR THE DASHBOARD
CREATE VIEW v_dashboard AS
SELECT
    (SELECT COUNT(*) FROM clients WHERE status = 'active') AS active_clients,
    (SELECT COUNT(*) FROM client_memberships
      WHERE status = 'active' AND CURRENT_DATE BETWEEN start_date AND end_date) AS valid_memberships,
    (SELECT COUNT(*) FROM class_sessions
      WHERE session_date BETWEEN CURRENT_DATE AND CURRENT_DATE + 6) AS sessions_next_7_days,
    (SELECT COALESCE(SUM(amount), 0) FROM payments WHERE payment_status = 'completed') AS revenue,
    (SELECT COALESCE(SUM(amount), 0) FROM expenses) AS expenses,
    (SELECT COALESCE(SUM(amount), 0) FROM payments WHERE payment_status = 'completed')
      - (SELECT COALESCE(SUM(amount), 0) FROM expenses) AS profit;

COMMENT ON VIEW v_dashboard IS 'Key numbers: clients, memberships, sessions, revenue, expenses, profit';


-- 11. REPORT: REVENUE AND EXPENSES BY MONTH
CREATE VIEW v_revenue_by_month AS
WITH revenue AS (
    SELECT to_char(date_trunc('month', payment_date), 'YYYY-MM') AS month,
           SUM(amount) AS revenue
    FROM payments
    WHERE payment_status = 'completed'
    GROUP BY 1
),
spending AS (
    SELECT to_char(date_trunc('month', expense_date), 'YYYY-MM') AS month,
           SUM(amount) AS expenses
    FROM expenses
    GROUP BY 1
)
SELECT
    COALESCE(r.month, s.month) AS month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(s.expenses, 0) AS expenses,
    COALESCE(r.revenue, 0) - COALESCE(s.expenses, 0) AS profit
FROM revenue r
FULL JOIN spending s
    ON s.month = r.month
ORDER BY month;

COMMENT ON VIEW v_revenue_by_month IS 'Report: revenue, expenses and profit by month';


-- 12. REPORT: REVENUE BY MEMBERSHIP PLAN
CREATE VIEW v_revenue_by_plan AS
SELECT
    m.membership_name AS plan,
    COUNT(p.payment_id) AS payments,
    SUM(p.amount) AS revenue
FROM payments p
JOIN client_memberships cm
    ON cm.client_membership_id = p.client_membership_id
JOIN memberships m
    ON m.membership_id = cm.membership_id
WHERE p.payment_status = 'completed'
GROUP BY m.membership_id
ORDER BY revenue DESC;

COMMENT ON VIEW v_revenue_by_plan IS 'Report: revenue by membership plan';


-- 13. REPORT: REVENUE BY PAYMENT METHOD
CREATE VIEW v_revenue_by_method AS
SELECT
    payment_method,
    COUNT(*) AS payments,
    SUM(amount) AS revenue
FROM payments
WHERE payment_status = 'completed'
GROUP BY payment_method
ORDER BY revenue DESC;

COMMENT ON VIEW v_revenue_by_method IS 'Report: revenue by payment method';


-- 14. REPORT: CLASS POPULARITY
CREATE VIEW v_class_popularity AS
WITH per_session AS (
    SELECT
        cs.session_id,
        cs.class_id,
        cs.capacity,
        COUNT(b.booking_id) FILTER (WHERE b.status <> 'cancelled') AS booked
    FROM class_sessions cs
    LEFT JOIN bookings b
        ON b.session_id = cs.session_id
    GROUP BY cs.session_id
)
SELECT
    cl.class_name,
    cl.class_type,
    COUNT(ps.session_id) AS sessions,
    COALESCE(SUM(ps.booked), 0) AS bookings,
    ROUND(100.0 * SUM(ps.booked) / NULLIF(SUM(ps.capacity), 0), 1) AS fill_rate_pct
FROM classes cl
LEFT JOIN per_session ps
    ON ps.class_id = cl.class_id
GROUP BY cl.class_id
ORDER BY bookings DESC, cl.class_name;

COMMENT ON VIEW v_class_popularity IS 'Report: sessions, bookings and fill rate per class';


-- 15. REPORT: ATTENDANCE BY CLASS
CREATE VIEW v_attendance_by_class AS
SELECT
    cl.class_name,
    COUNT(*) FILTER (WHERE a.attendance_status = 'present') AS present,
    COUNT(*) FILTER (WHERE a.attendance_status = 'absent') AS absent,
    ROUND(100.0 * COUNT(*) FILTER (WHERE a.attendance_status = 'present') / COUNT(*), 1)
        AS attendance_rate_pct
FROM attendance a
JOIN bookings b
    ON b.booking_id = a.booking_id
JOIN class_sessions cs
    ON cs.session_id = b.session_id
JOIN classes cl
    ON cl.class_id = cs.class_id
GROUP BY cl.class_id
ORDER BY attendance_rate_pct DESC;

COMMENT ON VIEW v_attendance_by_class IS 'Report: present and absent clients per class';
