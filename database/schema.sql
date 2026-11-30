
-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- ============================================

-- 1. CLIENTS
CREATE TABLE clients (
    client_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    date_of_birth DATE,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    CHECK (status IN ('active', 'inactive'))
);

-- 2. EMPLOYEES
CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    position VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10,2) CHECK (salary >= 0)
);

-- 3. INSTRUCTORS
CREATE TABLE instructors (
    instructor_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    experience_years INTEGER DEFAULT 0,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CHECK (experience_years >= 0)
);

-- 4. MEMBERSHIPS
CREATE TABLE memberships (
    membership_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    membership_name VARCHAR(100) NOT NULL UNIQUE,
    duration_days INTEGER NOT NULL,
    session_limit INTEGER,
    price NUMERIC(10,2) NOT NULL,
    description TEXT,
    CHECK (duration_days > 0),
    CHECK (session_limit IS NULL OR session_limit > 0),
    CHECK (price >= 0)
);

-- 5. CLIENT MEMBERSHIPS
CREATE TABLE client_memberships (
    client_membership_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id INTEGER NOT NULL,
    membership_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    remaining_sessions INTEGER,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (membership_id) REFERENCES memberships(membership_id),
    CHECK (end_date >= start_date),
    CHECK (remaining_sessions IS NULL OR remaining_sessions >= 0),
    CHECK (status IN ('active', 'expired', 'cancelled'))
);

-- 6. CLASSES
CREATE TABLE classes (
    class_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    class_type VARCHAR(30) NOT NULL,
    description TEXT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    CHECK (class_type IN ('pilates', 'fitness', 'yoga', 'personal_training'))
);

-- 7. ROOMS
CREATE TABLE rooms (
    room_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL UNIQUE,
    capacity INTEGER NOT NULL,
    equipment TEXT,
    CHECK (capacity > 0)
);

-- 8. CLASS SESSIONS
CREATE TABLE class_sessions (
    session_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    class_id INTEGER NOT NULL,
    instructor_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL,
    session_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    capacity INTEGER NOT NULL,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id),
    CHECK (end_time > start_time),
    CHECK (capacity > 0)
);

-- 9. BOOKINGS
CREATE TABLE bookings (
    booking_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id INTEGER NOT NULL,
    session_id INTEGER NOT NULL,
    booking_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'confirmed',
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (session_id) REFERENCES class_sessions(session_id),
    UNIQUE (client_id, session_id),
    CHECK (status IN ('confirmed', 'cancelled', 'completed'))
);

-- 10. ATTENDANCE
CREATE TABLE attendance (
    attendance_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id INTEGER NOT NULL UNIQUE,
    attendance_status VARCHAR(20) NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    CHECK (attendance_status IN ('present', 'absent'))
);

-- 11. PAYMENTS
CREATE TABLE payments (
    payment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id INTEGER NOT NULL,
    client_membership_id INTEGER,
    amount NUMERIC(10,2) NOT NULL,
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'completed',
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (client_membership_id)
        REFERENCES client_memberships(client_membership_id),
    CHECK (amount >= 0),
    CHECK (payment_method IN ('cash', 'card', 'bank_transfer')),
    CHECK (payment_status IN ('pending', 'completed', 'failed', 'refunded'))
);

-- 12. EXPENSES
CREATE TABLE expenses (
    expense_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    expense_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    amount NUMERIC(10,2) NOT NULL,
    expense_date DATE NOT NULL DEFAULT CURRENT_DATE,
    description TEXT,
    CHECK (amount >= 0)
);

