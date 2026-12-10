-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- FUNCTIONS AND PROCEDURES
-- ============================================
-- Every change the web interface makes goes through one of these procedures.
-- A procedure runs as one transaction: if any check fails, RAISE EXCEPTION
-- stops it and nothing is saved. RAISE NOTICE reports what was done
-- (pgAdmin shows it on the Messages tab, the web interface as a green message).
--
-- Try them in pgAdmin or psql, for example:
--     CALL sell_membership(1, 2, CURRENT_DATE, 'card');
--     SELECT * FROM client_history(1);
--
-- Run after schema.sql and views.sql. Rules that must hold for every insert
-- (free places, room and instructor clashes) are in triggers.sql.


-- ============================================
-- FUNCTIONS (return a value or a table)
-- ============================================

-- 1. The membership a client can use on a date: active, valid on that date
--    and with sessions left. Unlimited plans first, then the one ending soonest.
CREATE FUNCTION valid_membership(p_client_id INT, p_date DATE)
RETURNS INT
LANGUAGE sql
STABLE
AS $$
    SELECT cm.client_membership_id
    FROM client_memberships cm
    WHERE cm.client_id = p_client_id
      AND cm.status = 'active'
      AND p_date BETWEEN cm.start_date AND cm.end_date
      AND (cm.remaining_sessions IS NULL OR cm.remaining_sessions > 0)
    ORDER BY cm.remaining_sessions IS NULL DESC, cm.end_date
    LIMIT 1;
$$;

COMMENT ON FUNCTION valid_membership(INT, DATE)
    IS 'Membership a client can use on a date, or NULL';


-- 2. A client's training history (a view cannot take parameters, a function can)
CREATE FUNCTION client_history(p_client_id INT)
RETURNS TABLE (
    session_date DATE,
    start_time TIME,
    class_name VARCHAR,
    instructor TEXT,
    booking_status VARCHAR,
    attendance_status VARCHAR
)
LANGUAGE sql
STABLE
AS $$
    SELECT session_date, start_time, class_name, instructor,
           booking_status, attendance_status
    FROM v_bookings
    WHERE client_id = p_client_id
    ORDER BY session_date DESC, start_time DESC;
$$;

COMMENT ON FUNCTION client_history(INT) IS 'Training history of one client';


-- ============================================
-- CLIENTS
-- ============================================

-- 3. Register a client
CREATE PROCEDURE add_client(
    p_first_name VARCHAR,
    p_last_name VARCHAR,
    p_email VARCHAR,
    p_phone VARCHAR DEFAULT NULL,
    p_date_of_birth DATE DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_client_id INT;
BEGIN
    INSERT INTO clients (first_name, last_name, email, phone, date_of_birth)
    VALUES (p_first_name, p_last_name, p_email, NULLIF(p_phone, ''), p_date_of_birth)
    RETURNING client_id INTO v_client_id;

    RAISE NOTICE 'Client % % added (#%)', p_first_name, p_last_name, v_client_id;
EXCEPTION
    WHEN unique_violation THEN
        RAISE EXCEPTION 'A client with this email or phone number already exists';
END;
$$;

COMMENT ON PROCEDURE add_client(VARCHAR, VARCHAR, VARCHAR, VARCHAR, DATE)
    IS 'Register a new client';


-- 4. Change a client's contacts and status
CREATE PROCEDURE update_client(
    p_client_id INT,
    p_email VARCHAR,
    p_phone VARCHAR,
    p_status VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE clients
    SET email = p_email,
        phone = NULLIF(p_phone, ''),
        status = p_status
    WHERE client_id = p_client_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Client % not found', p_client_id;
    END IF;

    RAISE NOTICE 'Client details saved';
EXCEPTION
    WHEN unique_violation THEN
        RAISE EXCEPTION 'Another client already uses this email or phone number';
END;
$$;

COMMENT ON PROCEDURE update_client(INT, VARCHAR, VARCHAR, VARCHAR)
    IS 'Change email, phone and status of a client';


-- ============================================
-- MEMBERSHIPS
-- ============================================

-- 5. Sell a membership: the client membership and its payment are saved together
CREATE PROCEDURE sell_membership(
    p_client_id INT,
    p_membership_id INT,
    p_start_date DATE,
    p_payment_method VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_client clients%ROWTYPE;
    v_plan memberships%ROWTYPE;
    v_end_date DATE;
    v_client_membership_id INT;
BEGIN
    SELECT * INTO v_client FROM clients WHERE client_id = p_client_id;
    IF NOT FOUND OR v_client.status <> 'active' THEN
        RAISE EXCEPTION 'Memberships can be sold only to active clients';
    END IF;

    SELECT * INTO v_plan FROM memberships WHERE membership_id = p_membership_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Membership plan % not found', p_membership_id;
    END IF;

    -- A 30-day plan starting on the 1st ends on the 30th
    v_end_date := p_start_date + v_plan.duration_days - 1;

    INSERT INTO client_memberships
        (client_id, membership_id, start_date, end_date, remaining_sessions, status)
    VALUES
        (p_client_id, p_membership_id, p_start_date, v_end_date, v_plan.session_limit, 'active')
    RETURNING client_membership_id INTO v_client_membership_id;

    INSERT INTO payments
        (client_id, client_membership_id, amount, payment_method, payment_status)
    VALUES
        (p_client_id, v_client_membership_id, v_plan.price, p_payment_method, 'completed');

    RAISE NOTICE 'Sold % to % %, valid until %. Payment of % recorded',
        v_plan.membership_name, v_client.first_name, v_client.last_name,
        to_char(v_end_date, 'DD Mon YYYY'), v_plan.price;
END;
$$;

COMMENT ON PROCEDURE sell_membership(INT, INT, DATE, VARCHAR)
    IS 'Sell a membership to a client and record the payment';


-- 6. Mark memberships whose end date has passed as expired
CREATE PROCEDURE expire_memberships()
LANGUAGE plpgsql
AS $$
DECLARE
    v_count INT;
BEGIN
    UPDATE client_memberships
    SET status = 'expired'
    WHERE status = 'active'
      AND end_date < CURRENT_DATE;

    GET DIAGNOSTICS v_count = ROW_COUNT;
    RAISE NOTICE '% memberships marked as expired', v_count;
END;
$$;

COMMENT ON PROCEDURE expire_memberships() IS 'Mark memberships past their end date as expired';


-- 7. Add a membership plan
CREATE PROCEDURE add_plan(
    p_name VARCHAR,
    p_duration_days INT,
    p_session_limit INT,
    p_price NUMERIC,
    p_description TEXT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO memberships (membership_name, duration_days, session_limit, price, description)
    VALUES (p_name, p_duration_days, p_session_limit, p_price, NULLIF(p_description, ''));

    RAISE NOTICE 'Plan % added', p_name;
EXCEPTION
    WHEN unique_violation THEN
        RAISE EXCEPTION 'A plan with this name already exists';
END;
$$;

COMMENT ON PROCEDURE add_plan(VARCHAR, INT, INT, NUMERIC, TEXT)
    IS 'Add a membership plan (session limit NULL = unlimited)';


-- ============================================
-- SCHEDULE AND BOOKINGS
-- ============================================

-- 8. Add a class session (room size and clashes are checked by trigger trg_class_sessions_check)
CREATE PROCEDURE add_session(
    p_class_id INT,
    p_instructor_id INT,
    p_room_id INT,
    p_session_date DATE,
    p_start_time TIME,
    p_end_time TIME,
    p_capacity INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO class_sessions
        (class_id, instructor_id, room_id, session_date, start_time, end_time, capacity)
    VALUES
        (p_class_id, p_instructor_id, p_room_id, p_session_date, p_start_time, p_end_time, p_capacity);

    RAISE NOTICE 'Session added: % at %',
        to_char(p_session_date, 'DD Mon YYYY'), to_char(p_start_time, 'HH24:MI');
END;
$$;

COMMENT ON PROCEDURE add_session(INT, INT, INT, DATE, TIME, TIME, INT)
    IS 'Add a class session to the schedule';


-- 9. Book a client into a session and take one session off the membership.
--    Free places are checked by trigger trg_bookings_check.
CREATE PROCEDURE book_session(p_client_id INT, p_session_id INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_client clients%ROWTYPE;
    v_session_date DATE;
    v_booking bookings%ROWTYPE;
    v_membership_id INT;
    v_plan VARCHAR;
    v_left INT;
BEGIN
    SELECT session_date INTO v_session_date
    FROM class_sessions
    WHERE session_id = p_session_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Session % not found', p_session_id;
    END IF;
    IF v_session_date < CURRENT_DATE THEN
        RAISE EXCEPTION 'This session has already taken place';
    END IF;

    SELECT * INTO v_client FROM clients WHERE client_id = p_client_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Client % not found', p_client_id;
    END IF;
    IF v_client.status <> 'active' THEN
        RAISE EXCEPTION 'The client is inactive';
    END IF;

    SELECT * INTO v_booking
    FROM bookings
    WHERE client_id = p_client_id AND session_id = p_session_id;
    IF FOUND AND v_booking.status <> 'cancelled' THEN
        RAISE EXCEPTION 'The client is already booked into this session';
    END IF;

    v_membership_id := valid_membership(p_client_id, v_session_date);
    IF v_membership_id IS NULL THEN
        RAISE EXCEPTION 'The client has no valid membership with sessions left on %',
            to_char(v_session_date, 'DD Mon YYYY');
    END IF;

    -- (client, session) is unique, so a cancelled booking is confirmed again
    IF v_booking.booking_id IS NOT NULL THEN
        UPDATE bookings
        SET status = 'confirmed', booking_date = CURRENT_TIMESTAMP
        WHERE booking_id = v_booking.booking_id;
    ELSE
        INSERT INTO bookings (client_id, session_id)
        VALUES (p_client_id, p_session_id);
    END IF;

    -- Unlimited plans have remaining_sessions = NULL and are not changed
    UPDATE client_memberships
    SET remaining_sessions = remaining_sessions - 1
    WHERE client_membership_id = v_membership_id
      AND remaining_sessions IS NOT NULL
    RETURNING remaining_sessions INTO v_left;

    SELECT m.membership_name INTO v_plan
    FROM client_memberships cm
    JOIN memberships m ON m.membership_id = cm.membership_id
    WHERE cm.client_membership_id = v_membership_id;

    RAISE NOTICE 'Booked % % into the session on %. Used: %',
        v_client.first_name, v_client.last_name, to_char(v_session_date, 'DD Mon YYYY'),
        v_plan || COALESCE(', ' || v_left || ' sessions left', '');
END;
$$;

COMMENT ON PROCEDURE book_session(INT, INT)
    IS 'Book a client into a session using a valid membership';


-- 10. Cancel a future booking and give the session back to the membership
CREATE PROCEDURE cancel_booking(p_booking_id INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_booking bookings%ROWTYPE;
    v_session_date DATE;
    v_membership_id INT;
BEGIN
    SELECT * INTO v_booking
    FROM bookings
    WHERE booking_id = p_booking_id
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Booking % not found', p_booking_id;
    END IF;
    IF v_booking.status <> 'confirmed' THEN
        RAISE EXCEPTION 'Only confirmed bookings can be cancelled (this one is %)', v_booking.status;
    END IF;

    SELECT session_date INTO v_session_date
    FROM class_sessions
    WHERE session_id = v_booking.session_id;
    IF v_session_date < CURRENT_DATE THEN
        RAISE EXCEPTION 'The session has already taken place';
    END IF;

    UPDATE bookings SET status = 'cancelled' WHERE booking_id = p_booking_id;

    -- The booking does not store which membership paid for it, so mirror
    -- valid_membership(): nothing to return if an unlimited plan covered it,
    -- otherwise return it to the limited plan that ends soonest.
    IF EXISTS (
        SELECT 1
        FROM client_memberships
        WHERE client_id = v_booking.client_id
          AND status = 'active'
          AND v_session_date BETWEEN start_date AND end_date
          AND remaining_sessions IS NULL
    ) THEN
        RAISE NOTICE 'Booking cancelled';
        RETURN;
    END IF;

    UPDATE client_memberships
    SET remaining_sessions = remaining_sessions + 1
    WHERE client_membership_id = (
        SELECT cm.client_membership_id
        FROM client_memberships cm
        JOIN memberships m ON m.membership_id = cm.membership_id
        WHERE cm.client_id = v_booking.client_id
          AND cm.status = 'active'
          AND v_session_date BETWEEN cm.start_date AND cm.end_date
          AND cm.remaining_sessions < m.session_limit
        ORDER BY cm.end_date
        LIMIT 1
    )
    RETURNING client_membership_id INTO v_membership_id;

    IF v_membership_id IS NULL THEN
        RAISE NOTICE 'Booking cancelled';
    ELSE
        RAISE NOTICE 'Booking cancelled. One session was returned to the membership';
    END IF;
END;
$$;

COMMENT ON PROCEDURE cancel_booking(INT)
    IS 'Cancel a future booking and return the session to the membership';


-- 11. Record whether a client came ('present' or 'absent').
--     Triggers check the session date and mark the booking completed.
CREATE PROCEDURE record_attendance(p_booking_id INT, p_status VARCHAR)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO attendance (booking_id, attendance_status)
    VALUES (p_booking_id, p_status)
    ON CONFLICT (booking_id) DO UPDATE
    SET attendance_status = EXCLUDED.attendance_status,
        recorded_at = CURRENT_TIMESTAMP;
END;
$$;

COMMENT ON PROCEDURE record_attendance(INT, VARCHAR)
    IS 'Record present or absent for a booking';


-- ============================================
-- STAFF AND EXPENSES
-- ============================================

-- 12. Hire an employee; with a specialization the employee is also an instructor
CREATE PROCEDURE add_employee(
    p_first_name VARCHAR,
    p_last_name VARCHAR,
    p_email VARCHAR,
    p_phone VARCHAR,
    p_position VARCHAR,
    p_salary NUMERIC,
    p_specialization VARCHAR DEFAULT NULL,
    p_experience_years INT DEFAULT 0
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_employee_id INT;
BEGIN
    INSERT INTO employees (first_name, last_name, email, phone, position, salary)
    VALUES (p_first_name, p_last_name, p_email, NULLIF(p_phone, ''), p_position, p_salary)
    RETURNING employee_id INTO v_employee_id;

    IF NULLIF(p_specialization, '') IS NOT NULL THEN
        INSERT INTO instructors (employee_id, specialization, experience_years)
        VALUES (v_employee_id, p_specialization, p_experience_years);
        RAISE NOTICE 'Instructor % % added', p_first_name, p_last_name;
    ELSE
        RAISE NOTICE 'Employee % % added', p_first_name, p_last_name;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RAISE EXCEPTION 'An employee with this email already exists';
END;
$$;

COMMENT ON PROCEDURE add_employee(VARCHAR, VARCHAR, VARCHAR, VARCHAR, VARCHAR, NUMERIC, VARCHAR, INT)
    IS 'Add an employee, and an instructor record when a specialization is given';


-- 13. Record an expense
CREATE PROCEDURE add_expense(
    p_name VARCHAR,
    p_category VARCHAR,
    p_amount NUMERIC,
    p_expense_date DATE DEFAULT CURRENT_DATE,
    p_description TEXT DEFAULT NULL
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO expenses (expense_name, category, amount, expense_date, description)
    VALUES (p_name, p_category, p_amount, p_expense_date, NULLIF(p_description, ''));

    RAISE NOTICE 'Expense % (%) added', p_name, p_amount;
END;
$$;

COMMENT ON PROCEDURE add_expense(VARCHAR, VARCHAR, NUMERIC, DATE, TEXT) IS 'Record an expense';
