-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- TRIGGERS
-- ============================================
-- Rules the database enforces on every INSERT and UPDATE, wherever it comes
-- from: the web interface, pgAdmin or psql.
-- Run last, after sample_data.sql, so the sample data loads unchecked.


-- 1. CLASS SESSIONS: valid time, room big enough, room and instructor free
CREATE FUNCTION check_class_session()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_room rooms%ROWTYPE;
    v_clash RECORD;
BEGIN
    IF NEW.end_time <= NEW.start_time THEN
        RAISE EXCEPTION 'The session must end after it starts';
    END IF;

    SELECT * INTO v_room FROM rooms WHERE room_id = NEW.room_id;
    IF NEW.capacity > v_room.capacity THEN
        RAISE EXCEPTION '% holds at most % people', v_room.room_name, v_room.capacity;
    END IF;

    -- Two sessions overlap when each one starts before the other one ends
    SELECT cl.class_name, cs.start_time, cs.end_time INTO v_clash
    FROM class_sessions cs
    JOIN classes cl ON cl.class_id = cs.class_id
    WHERE cs.room_id = NEW.room_id
      AND cs.session_date = NEW.session_date
      AND cs.start_time < NEW.end_time
      AND cs.end_time > NEW.start_time
      AND cs.session_id IS DISTINCT FROM NEW.session_id
    LIMIT 1;
    IF FOUND THEN
        RAISE EXCEPTION '% is already taken: % %-%', v_room.room_name, v_clash.class_name,
            to_char(v_clash.start_time, 'HH24:MI'), to_char(v_clash.end_time, 'HH24:MI');
    END IF;

    SELECT cl.class_name, cs.start_time, cs.end_time INTO v_clash
    FROM class_sessions cs
    JOIN classes cl ON cl.class_id = cs.class_id
    WHERE cs.instructor_id = NEW.instructor_id
      AND cs.session_date = NEW.session_date
      AND cs.start_time < NEW.end_time
      AND cs.end_time > NEW.start_time
      AND cs.session_id IS DISTINCT FROM NEW.session_id
    LIMIT 1;
    IF FOUND THEN
        RAISE EXCEPTION 'The instructor already teaches % %-% that day', v_clash.class_name,
            to_char(v_clash.start_time, 'HH24:MI'), to_char(v_clash.end_time, 'HH24:MI');
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_class_sessions_check
BEFORE INSERT OR UPDATE ON class_sessions
FOR EACH ROW
EXECUTE FUNCTION check_class_session();


-- 2. BOOKINGS: the session has not taken place and still has a free place
CREATE FUNCTION check_booking()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_session class_sessions%ROWTYPE;
    v_booked INT;
BEGIN
    -- Check only when a place is taken: a new booking,
    -- or a cancelled booking that is confirmed again
    IF NEW.status <> 'confirmed'
       OR (TG_OP = 'UPDATE' AND OLD.status <> 'cancelled') THEN
        RETURN NEW;
    END IF;

    -- Lock the session row, so two bookings cannot take the last place at the same time
    SELECT * INTO v_session
    FROM class_sessions
    WHERE session_id = NEW.session_id
    FOR UPDATE;

    IF v_session.session_date < CURRENT_DATE THEN
        RAISE EXCEPTION 'This session has already taken place';
    END IF;

    SELECT COUNT(*) INTO v_booked
    FROM bookings
    WHERE session_id = NEW.session_id
      AND status <> 'cancelled'
      AND booking_id IS DISTINCT FROM NEW.booking_id;

    IF v_booked >= v_session.capacity THEN
        RAISE EXCEPTION 'No free places left in this session';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_bookings_check
BEFORE INSERT OR UPDATE OF status ON bookings
FOR EACH ROW
EXECUTE FUNCTION check_booking();


-- 3. ATTENDANCE: only for bookings that were not cancelled, on or after the session date
CREATE FUNCTION check_attendance()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_booking_status VARCHAR;
    v_session_date DATE;
BEGIN
    SELECT b.status, cs.session_date INTO v_booking_status, v_session_date
    FROM bookings b
    JOIN class_sessions cs ON cs.session_id = b.session_id
    WHERE b.booking_id = NEW.booking_id;

    IF v_booking_status = 'cancelled' THEN
        RAISE EXCEPTION 'The booking was cancelled';
    END IF;
    IF v_session_date > CURRENT_DATE THEN
        RAISE EXCEPTION 'Attendance can be recorded only on or after the session date';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_attendance_check
BEFORE INSERT OR UPDATE ON attendance
FOR EACH ROW
EXECUTE FUNCTION check_attendance();


-- 4. ATTENDANCE: once attendance is recorded, the booking is completed
CREATE FUNCTION complete_booking()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE bookings
    SET status = 'completed'
    WHERE booking_id = NEW.booking_id
      AND status = 'confirmed';

    RETURN NULL;  -- the result of an AFTER trigger is ignored
END;
$$;

CREATE TRIGGER trg_attendance_complete
AFTER INSERT OR UPDATE ON attendance
FOR EACH ROW
EXECUTE FUNCTION complete_booking();
