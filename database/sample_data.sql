
-- ============================================
-- FITNESS AND PILATES STUDIO MANAGEMENT SYSTEM
-- SAMPLE DATA
-- ============================================

-- 1. EMPLOYEES
INSERT INTO employees
(first_name, last_name, email, phone, position, salary)
VALUES
('Anna', 'Smith', 'anna.smith@studio.com', '+996700111222', 'Pilates Instructor', 45000),
('Maria', 'Brown', 'maria.brown@studio.com', '+996700111223', 'Fitness Instructor', 50000),
('Daniel', 'Lee', 'daniel.lee@studio.com', '+996700111224', 'Studio Manager', 60000),
('Sofia', 'Kim', 'sofia.kim@studio.com', '+996700111225', 'Yoga Instructor', 48000),
('Olivia', 'Wilson', 'olivia.wilson@studio.com', '+996700111226', 'Pilates Instructor', 47000),
('James', 'Taylor', 'james.taylor@studio.com', '+996700111227', 'Personal Trainer', 52000),
('Emily', 'Davis', 'emily.davis@studio.com', '+996700111228', 'Pilates Instructor', 46000),
('Michael', 'Anderson', 'michael.anderson@studio.com', '+996700111229', 'Fitness Instructor', 49000),
('Sophia', 'Garcia', 'sophia.garcia@studio.com', '+996700111230', 'Yoga Instructor', 45000),
('William', 'Martin', 'william.martin@studio.com', '+996700111231', 'Personal Trainer', 53000),
('Isabella', 'Clark', 'isabella.clark@studio.com', '+996700111232', 'Receptionist', 30000),
('Ethan', 'Lewis', 'ethan.lewis@studio.com', '+996700111233', 'Receptionist', 30000),
('Charlotte', 'Walker', 'charlotte.walker@studio.com', '+996700111234', 'Accountant', 40000),
('Benjamin', 'Hall', 'benjamin.hall@studio.com', '+996700111235', 'Cleaning Staff', 25000),
('Amelia', 'Young', 'amelia.young@studio.com', '+996700111236', 'Marketing Specialist', 38000);

-- 2. INSTRUCTORS
INSERT INTO instructors
(employee_id, specialization, experience_years)
VALUES
(1, 'Pilates Reformer', 5),
(2, 'Fitness and Strength', 7),
(4, 'Yoga and Stretching', 3),
(5, 'Mat Pilates', 4),
(6, 'Personal Training', 8),
(7, 'Pilates Reformer', 6),
(8, 'Functional Fitness', 5),
(9, 'Hatha Yoga', 4),
(10, 'Personal Training', 9);

-- 3. MEMBERSHIPS
INSERT INTO memberships
(membership_name, duration_days, session_limit, price, description)
VALUES
('Basic', 30, 4, 2500, '4 group sessions per month'),
('Standard', 30, 8, 4500, '8 group sessions per month'),
('Premium', 30, 12, 6500, '12 group sessions per month'),
('Unlimited', 30, NULL, 9000, 'Unlimited group sessions'),
('Personal Training', 30, 4, 12000, '4 personal training sessions');

-- 4. CLASSES
INSERT INTO classes
(class_name, class_type, description)
VALUES
('Reformer Pilates', 'pilates', 'Pilates training using reformer equipment'),
('Mat Pilates', 'pilates', 'Pilates exercises performed on a mat'),
('Full Body Workout', 'fitness', 'Full body strength and conditioning'),
('Functional Training', 'fitness', 'Functional movement and strength exercises'),
('Morning Yoga', 'yoga', 'Yoga for flexibility and relaxation'),
('Stretching', 'yoga', 'Mobility and stretching session'),
('Personal Training', 'personal_training', 'Individual training with an instructor');

-- 5. ROOMS
INSERT INTO rooms
(room_name, capacity, equipment)
VALUES
('Pilates Room', 10, 'Reformer machines, mats, resistance bands'),
('Fitness Room', 15, 'Dumbbells, barbells, exercise mats'),
('Yoga Room', 12, 'Yoga mats, blocks, straps'),
('Private Training Room', 3, 'Training bench, dumbbells, resistance bands');

-- 6. CLIENTS
INSERT INTO clients
(first_name, last_name, email, phone, date_of_birth, registration_date, status)
VALUES
('Emma', 'Johnson', 'emma.johnson@email.com', '+996555100001', '1998-04-12', '2026-01-10', 'active'),
('Noah', 'Williams', 'noah.williams@email.com', '+996555100002', '1995-08-23', '2026-01-12', 'active'),
('Olivia', 'Brown', 'olivia.brown@email.com', '+996555100003', '2000-02-15', '2026-01-15', 'active'),
('Liam', 'Jones', 'liam.jones@email.com', '+996555100004', '1997-11-30', '2026-02-01', 'active'),
('Ava', 'Miller', 'ava.miller@email.com', '+996555100005', '1999-06-18', '2026-02-05', 'active'),
('Ethan', 'Davis', 'ethan.davis@email.com', '+996555100006', '1996-09-09', '2026-02-10', 'active'),
('Sophia', 'Wilson', 'sophia.wilson@email.com', '+996555100007', '2001-01-25', '2026-02-15', 'active'),
('Mason', 'Moore', 'mason.moore@email.com', '+996555100008', '1994-12-03', '2026-02-20', 'active'),
('Isabella', 'Taylor', 'isabella.taylor@email.com', '+996555100009', '1998-07-14', '2026-03-01', 'active'),
('James', 'Anderson', 'james.anderson@email.com', '+996555100010', '1993-05-27', '2026-03-05', 'active'),
('Mia', 'Thomas', 'mia.thomas@email.com', '+996555100011', '2002-03-19', '2026-03-10', 'active'),
('Lucas', 'Jackson', 'lucas.jackson@email.com', '+996555100012', '1997-10-08', '2026-03-15', 'active'),
('Charlotte', 'White', 'charlotte.white@email.com', '+996555100013', '1999-04-21', '2026-03-20', 'active'),
('Amelia', 'Harris', 'amelia.harris@email.com', '+996555100014', '1996-08-11', '2026-04-01', 'active'),
('Benjamin', 'Martin', 'benjamin.martin@email.com', '+996555100015', '1995-01-17', '2026-04-05', 'active'),
('Harper', 'Thompson', 'harper.thompson@email.com', '+996555100016', '2000-12-22', '2026-04-10', 'active'),
('Henry', 'Garcia', 'henry.garcia@email.com', '+996555100017', '1992-06-06', '2026-04-15', 'active'),
('Evelyn', 'Martinez', 'evelyn.martinez@email.com', '+996555100018', '1998-09-29', '2026-04-20', 'active'),
('Alexander', 'Robinson', 'alexander.robinson@email.com', '+996555100019', '1994-02-08', '2026-05-01', 'inactive'),
('Ella', 'Clark', 'ella.clark@email.com', '+996555100020', '2001-07-03', '2026-05-05', 'active'),
('Daniel', 'Rodriguez', 'daniel.rodriguez@email.com', '+996555100021', '1997-03-14', '2026-05-10', 'active'),
('Grace', 'Lewis', 'grace.lewis@email.com', '+996555100022', '1999-11-26', '2026-05-15', 'active'),
('Jack', 'Lee', 'jack.lee@email.com', '+996555100023', '1993-04-30', '2026-05-20', 'inactive'),
('Chloe', 'Walker', 'chloe.walker@email.com', '+996555100024', '2000-10-16', '2026-06-01', 'active'),
('Sebastian', 'Hall', 'sebastian.hall@email.com', '+996555100025', '1996-05-09', '2026-06-05', 'active');

-- 7. CLIENT MEMBERSHIPS
INSERT INTO client_memberships
(client_id, membership_id, start_date, end_date, remaining_sessions, status)
VALUES
(1, 3, '2026-11-01', '2026-11-30', 8, 'active'),
(2, 2, '2026-11-05', '2026-12-04', 5, 'active'),
(3, 4, '2026-11-01', '2026-11-30', NULL, 'active'),
(4, 1, '2026-11-10', '2026-12-09', 2, 'active'),
(5, 5, '2026-11-01', '2026-11-30', 3, 'active'),
(6, 3, '2026-10-01', '2026-10-30', 0, 'expired'),
(7, 2, '2026-11-15', '2026-12-14', 6, 'active'),
(8, 4, '2026-11-01', '2026-11-30', NULL, 'active'),
(9, 1, '2026-11-20', '2026-12-19', 3, 'active'),
(10, 3, '2026-11-01', '2026-11-30', 7, 'active'),
(11, 2, '2026-11-10', '2026-12-09', 4, 'active'),
(12, 5, '2026-11-01', '2026-11-30', 2, 'active'),
(13, 3, '2026-11-05', '2026-12-04', 9, 'active'),
(14, 4, '2026-11-01', '2026-11-30', NULL, 'active'),
(15, 1, '2026-11-15', '2026-12-14', 1, 'active');

-- 8. CLASS SESSIONS
INSERT INTO class_sessions
(class_id, instructor_id, room_id, session_date, start_time, end_time, capacity)
VALUES
(1, 1, 1, '2026-12-01', '09:00', '10:00', 10),
(2, 4, 1, '2026-12-01', '10:30', '11:30', 10),
(3, 2, 2, '2026-12-01', '12:00', '13:00', 15),
(4, 7, 2, '2026-12-02', '09:00', '10:00', 15),
(5, 3, 3, '2026-12-02', '11:00', '12:00', 12),
(6, 8, 3, '2026-12-02', '13:00', '14:00', 12),
(7, 5, 4, '2026-12-03', '15:00', '16:00', 3),
(1, 6, 1, '2026-12-03', '17:00', '18:00', 10),
(3, 2, 2, '2026-12-04', '09:00', '10:00', 15),
(5, 9, 3, '2026-12-04', '11:00', '12:00', 12);

-- 9. BOOKINGS
INSERT INTO bookings
(client_id, session_id, booking_date, status)
VALUES
(1, 1, '2026-11-25 10:00:00', 'confirmed'),
(2, 1, '2026-11-25 10:15:00', 'confirmed'),
(3, 2, '2026-11-25 11:00:00', 'confirmed'),
(4, 3, '2026-11-25 12:00:00', 'confirmed'),
(5, 4, '2026-11-26 09:00:00', 'confirmed'),
(6, 5, '2026-11-26 10:00:00', 'completed'),
(7, 5, '2026-11-26 10:30:00', 'confirmed'),
(8, 6, '2026-11-26 11:00:00', 'confirmed'),
(9, 7, '2026-11-27 12:00:00', 'confirmed'),
(10, 8, '2026-11-27 13:00:00', 'confirmed'),
(11, 9, '2026-11-27 14:00:00', 'confirmed'),
(12, 10, '2026-11-27 15:00:00', 'confirmed'),
(13, 1, '2026-11-28 10:00:00', 'confirmed'),
(14, 2, '2026-11-28 11:00:00', 'confirmed'),
(15, 3, '2026-11-28 12:00:00', 'confirmed');

-- 10. ATTENDANCE
INSERT INTO attendance
(booking_id, attendance_status)
VALUES
(1, 'present'),
(2, 'present'),
(3, 'present'),
(4, 'absent'),
(5, 'present'),
(6, 'present'),
(7, 'absent'),
(8, 'present'),
(9, 'present'),
(10, 'present'),
(11, 'absent'),
(12, 'present'),
(13, 'present'),
(14, 'present'),
(15, 'absent');

-- 11. PAYMENTS
INSERT INTO payments
(client_id, client_membership_id, amount, payment_date, payment_method, payment_status)
VALUES
(1, 1, 6500, '2026-11-01 09:00:00', 'card', 'completed'),
(2, 2, 4500, '2026-11-05 10:00:00', 'cash', 'completed'),
(3, 3, 9000, '2026-11-01 11:00:00', 'card', 'completed'),
(4, 4, 2500, '2026-11-10 12:00:00', 'bank_transfer', 'completed'),
(5, 5, 12000, '2026-11-01 13:00:00', 'card', 'completed'),
(6, 6, 6500, '2026-10-01 09:00:00', 'cash', 'completed'),
(7, 7, 4500, '2026-11-15 10:00:00', 'card', 'completed'),
(8, 8, 9000, '2026-11-01 11:00:00', 'bank_transfer', 'completed'),
(9, 9, 2500, '2026-11-20 12:00:00', 'cash', 'completed'),
(10, 10, 6500, '2026-11-01 13:00:00', 'card', 'completed'),
(11, 11, 4500, '2026-11-10 14:00:00', 'card', 'completed'),
(12, 12, 12000, '2026-11-01 15:00:00', 'bank_transfer', 'completed'),
(13, 13, 6500, '2026-11-05 09:00:00', 'cash', 'completed'),
(14, 14, 9000, '2026-11-01 10:00:00', 'card', 'completed'),
(15, 15, 2500, '2026-11-15 11:00:00', 'cash', 'completed');

-- 12. EXPENSES
INSERT INTO expenses
(expense_name, category, amount, expense_date, description)
VALUES
('Rent', 'Facility', 80000, '2026-11-01', 'Monthly studio rent'),
('Electricity', 'Utilities', 8000, '2026-11-05', 'Electricity bill'),
('Water', 'Utilities', 2500, '2026-11-05', 'Water bill'),
('Cleaning Supplies', 'Supplies', 3500, '2026-11-07', 'Cleaning products'),
('Marketing Campaign', 'Marketing', 12000, '2026-11-10', 'Social media advertising'),
('Equipment Maintenance', 'Maintenance', 7000, '2026-11-12', 'Pilates equipment maintenance'),
('Internet', 'Utilities', 2000, '2026-11-15', 'Monthly internet service'),
('Office Supplies', 'Supplies', 1800, '2026-11-18', 'Office stationery');
