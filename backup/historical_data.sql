--
-- PostgreSQL database dump
--

\restrict FbRGPo1mHgz9UdwZMwdxcsOJtdPyt7XYnxwtWcfJWjd0cyB3JSxMTVMLfHwcA0v

-- Dumped from database version 18.6 (Homebrew)
-- Dumped by pg_dump version 18.6 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: classes; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (1, 'Reformer Pilates', 'pilates', 'Pilates training using reformer equipment');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (2, 'Mat Pilates', 'pilates', 'Pilates exercises performed on a mat');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (3, 'Full Body Workout', 'fitness', 'Full body strength and conditioning');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (4, 'Functional Training', 'fitness', 'Functional movement and strength exercises');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (5, 'Morning Yoga', 'yoga', 'Yoga for flexibility and relaxation');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (6, 'Stretching', 'yoga', 'Mobility and stretching session');
INSERT INTO public.classes OVERRIDING SYSTEM VALUE VALUES (7, 'Personal Training', 'personal_training', 'Individual training with an instructor');


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (1, 'Anna', 'Smith', 'anna.smith@studio.com', '+996700111222', 'Pilates Instructor', '2026-11-30', 45000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (2, 'Maria', 'Brown', 'maria.brown@studio.com', '+996700111223', 'Fitness Instructor', '2026-11-30', 50000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (3, 'Daniel', 'Lee', 'daniel.lee@studio.com', '+996700111224', 'Studio Manager', '2026-11-30', 60000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (4, 'Sofia', 'Kim', 'sofia.kim@studio.com', '+996700111225', 'Yoga Instructor', '2026-11-30', 48000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (5, 'Olivia', 'Wilson', 'olivia.wilson@studio.com', '+996700111226', 'Pilates Instructor', '2026-11-30', 47000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (6, 'James', 'Taylor', 'james.taylor@studio.com', '+996700111227', 'Personal Trainer', '2026-11-30', 52000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (7, 'Emily', 'Davis', 'emily.davis@studio.com', '+996700111228', 'Pilates Instructor', '2026-11-30', 46000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (8, 'Michael', 'Anderson', 'michael.anderson@studio.com', '+996700111229', 'Fitness Instructor', '2026-11-30', 49000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (9, 'Sophia', 'Garcia', 'sophia.garcia@studio.com', '+996700111230', 'Yoga Instructor', '2026-11-30', 45000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (10, 'William', 'Martin', 'william.martin@studio.com', '+996700111231', 'Personal Trainer', '2026-11-30', 53000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (11, 'Isabella', 'Clark', 'isabella.clark@studio.com', '+996700111232', 'Receptionist', '2026-11-30', 30000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (12, 'Ethan', 'Lewis', 'ethan.lewis@studio.com', '+996700111233', 'Receptionist', '2026-11-30', 30000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (13, 'Charlotte', 'Walker', 'charlotte.walker@studio.com', '+996700111234', 'Accountant', '2026-11-30', 40000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (14, 'Benjamin', 'Hall', 'benjamin.hall@studio.com', '+996700111235', 'Cleaning Staff', '2026-11-30', 25000.00);
INSERT INTO public.employees OVERRIDING SYSTEM VALUE VALUES (15, 'Amelia', 'Young', 'amelia.young@studio.com', '+996700111236', 'Marketing Specialist', '2026-11-30', 38000.00);


--
-- Data for Name: instructors; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Pilates Reformer', 5);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (2, 2, 'Fitness and Strength', 7);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (3, 4, 'Yoga and Stretching', 3);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (4, 5, 'Mat Pilates', 4);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (5, 6, 'Personal Training', 8);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (6, 7, 'Pilates Reformer', 6);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (7, 8, 'Functional Fitness', 5);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (8, 9, 'Hatha Yoga', 4);
INSERT INTO public.instructors OVERRIDING SYSTEM VALUE VALUES (9, 10, 'Personal Training', 9);


--
-- Data for Name: rooms; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.rooms OVERRIDING SYSTEM VALUE VALUES (1, 'Pilates Room', 10, 'Reformer machines, mats, resistance bands');
INSERT INTO public.rooms OVERRIDING SYSTEM VALUE VALUES (2, 'Fitness Room', 15, 'Dumbbells, barbells, exercise mats');
INSERT INTO public.rooms OVERRIDING SYSTEM VALUE VALUES (3, 'Yoga Room', 12, 'Yoga mats, blocks, straps');
INSERT INTO public.rooms OVERRIDING SYSTEM VALUE VALUES (4, 'Private Training Room', 3, 'Training bench, dumbbells, resistance bands');


--
-- Data for Name: class_sessions; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 1, '2026-12-01', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (2, 2, 4, 1, '2026-12-01', '10:30:00', '11:30:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (3, 3, 2, 2, '2026-12-01', '12:00:00', '13:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (4, 4, 7, 2, '2026-12-02', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (5, 5, 3, 3, '2026-12-02', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (6, 6, 8, 3, '2026-12-02', '13:00:00', '14:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (7, 7, 5, 4, '2026-12-03', '15:00:00', '16:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (8, 1, 6, 1, '2026-12-03', '17:00:00', '18:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (9, 3, 2, 2, '2026-12-04', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (10, 5, 9, 3, '2026-12-04', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (11, 4, 2, 2, '2026-02-10', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (12, 6, 6, 3, '2026-09-01', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (13, 2, 3, 1, '2026-11-24', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (14, 2, 3, 1, '2026-04-16', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (15, 3, 7, 2, '2026-07-02', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (16, 5, 1, 3, '2026-03-10', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (17, 2, 7, 1, '2026-02-26', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (18, 2, 1, 1, '2026-05-12', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (19, 7, 1, 4, '2026-11-17', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (20, 4, 4, 2, '2026-01-15', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (21, 3, 3, 2, '2026-01-13', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (22, 6, 8, 3, '2026-08-06', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (23, 7, 3, 4, '2026-10-22', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (24, 4, 6, 2, '2026-07-30', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (25, 1, 3, 1, '2026-07-21', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (26, 6, 2, 3, '2026-10-20', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (27, 3, 1, 2, '2026-09-15', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (28, 6, 5, 3, '2026-05-26', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (29, 1, 6, 1, '2026-02-24', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (30, 4, 2, 2, '2026-09-17', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (31, 1, 1, 1, '2026-01-06', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (32, 4, 4, 2, '2026-08-25', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (33, 4, 7, 2, '2026-11-05', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (34, 5, 6, 3, '2026-04-28', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (35, 1, 4, 1, '2026-03-19', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (36, 6, 4, 3, '2026-02-17', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (37, 3, 1, 2, '2026-02-05', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (38, 5, 8, 3, '2026-04-02', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (39, 3, 6, 2, '2026-03-26', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (40, 2, 2, 1, '2026-08-18', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (41, 1, 8, 1, '2026-09-08', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (42, 7, 5, 4, '2026-09-29', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (43, 3, 8, 2, '2026-03-03', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (44, 1, 4, 1, '2026-10-27', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (45, 1, 2, 1, '2026-04-14', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (46, 5, 8, 3, '2026-11-10', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (47, 6, 9, 3, '2026-04-07', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (48, 5, 2, 3, '2026-06-16', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (49, 2, 5, 1, '2026-10-29', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (50, 4, 9, 2, '2026-10-13', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (51, 1, 8, 1, '2026-01-29', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (52, 4, 9, 2, '2026-03-05', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (53, 6, 6, 3, '2026-01-22', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (54, 5, 5, 3, '2026-01-20', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (55, 2, 2, 1, '2026-01-08', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (56, 5, 9, 3, '2026-07-09', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (57, 5, 5, 3, '2026-08-27', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (58, 3, 8, 2, '2026-10-08', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (59, 4, 3, 2, '2026-05-19', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (60, 2, 9, 1, '2026-09-10', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (61, 5, 4, 3, '2026-05-21', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (62, 1, 1, 1, '2026-08-13', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (63, 1, 7, 1, '2026-06-02', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (64, 1, 6, 1, '2026-10-01', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (65, 4, 1, 2, '2026-06-11', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (66, 5, 3, 3, '2026-02-12', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (67, 2, 7, 1, '2026-10-06', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (68, 4, 7, 2, '2026-03-31', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (69, 6, 2, 3, '2026-03-12', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (70, 3, 9, 2, '2026-06-09', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (71, 3, 6, 2, '2026-11-03', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (72, 2, 4, 1, '2026-07-23', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (73, 2, 6, 1, '2026-06-30', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (74, 4, 8, 2, '2026-07-07', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (75, 6, 1, 3, '2026-07-14', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (76, 3, 2, 2, '2026-05-14', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (77, 1, 9, 1, '2026-05-07', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (78, 7, 5, 4, '2026-02-19', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (79, 5, 3, 3, '2026-09-22', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (80, 3, 5, 2, '2026-07-28', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (81, 1, 5, 1, '2026-06-25', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (82, 6, 4, 3, '2026-09-24', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (83, 7, 9, 4, '2026-08-11', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (84, 7, 4, 4, '2026-06-23', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (85, 4, 5, 2, '2026-04-23', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (86, 5, 1, 3, '2026-10-15', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (87, 6, 3, 3, '2026-06-18', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (88, 6, 7, 3, '2026-04-30', '11:00:00', '12:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (89, 7, 2, 4, '2026-07-16', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (90, 2, 9, 1, '2026-02-03', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (91, 7, 7, 4, '2026-01-27', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (92, 3, 4, 2, '2026-11-26', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (93, 3, 3, 2, '2026-08-20', '11:00:00', '12:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (94, 7, 3, 4, '2026-03-17', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (95, 3, 4, 2, '2026-04-21', '09:00:00', '10:00:00', 15);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (96, 2, 5, 1, '2026-03-24', '09:00:00', '10:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (97, 2, 8, 1, '2026-06-04', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (98, 7, 7, 4, '2026-09-03', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (99, 7, 6, 4, '2026-05-28', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (100, 7, 1, 4, '2026-04-09', '11:00:00', '12:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (101, 5, 7, 3, '2026-08-04', '09:00:00', '10:00:00', 12);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (102, 7, 8, 4, '2026-05-05', '09:00:00', '10:00:00', 3);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (103, 1, 2, 1, '2026-11-19', '11:00:00', '12:00:00', 10);
INSERT INTO public.class_sessions OVERRIDING SYSTEM VALUE VALUES (104, 6, 9, 3, '2026-11-12', '11:00:00', '12:00:00', 12);


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (1, 'Emma', 'Johnson', 'emma.johnson@email.com', '+996555100001', '1998-04-12', '2026-01-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (2, 'Noah', 'Williams', 'noah.williams@email.com', '+996555100002', '1995-08-23', '2026-01-12', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (3, 'Olivia', 'Brown', 'olivia.brown@email.com', '+996555100003', '2000-02-15', '2026-01-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (4, 'Liam', 'Jones', 'liam.jones@email.com', '+996555100004', '1997-11-30', '2026-02-01', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (5, 'Ava', 'Miller', 'ava.miller@email.com', '+996555100005', '1999-06-18', '2026-02-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (6, 'Ethan', 'Davis', 'ethan.davis@email.com', '+996555100006', '1996-09-09', '2026-02-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (7, 'Sophia', 'Wilson', 'sophia.wilson@email.com', '+996555100007', '2001-01-25', '2026-02-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (8, 'Mason', 'Moore', 'mason.moore@email.com', '+996555100008', '1994-12-03', '2026-02-20', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (9, 'Isabella', 'Taylor', 'isabella.taylor@email.com', '+996555100009', '1998-07-14', '2026-03-01', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (10, 'James', 'Anderson', 'james.anderson@email.com', '+996555100010', '1993-05-27', '2026-03-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (11, 'Mia', 'Thomas', 'mia.thomas@email.com', '+996555100011', '2002-03-19', '2026-03-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (12, 'Lucas', 'Jackson', 'lucas.jackson@email.com', '+996555100012', '1997-10-08', '2026-03-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (13, 'Charlotte', 'White', 'charlotte.white@email.com', '+996555100013', '1999-04-21', '2026-03-20', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (14, 'Amelia', 'Harris', 'amelia.harris@email.com', '+996555100014', '1996-08-11', '2026-04-01', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (15, 'Benjamin', 'Martin', 'benjamin.martin@email.com', '+996555100015', '1995-01-17', '2026-04-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (16, 'Harper', 'Thompson', 'harper.thompson@email.com', '+996555100016', '2000-12-22', '2026-04-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (17, 'Henry', 'Garcia', 'henry.garcia@email.com', '+996555100017', '1992-06-06', '2026-04-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (18, 'Evelyn', 'Martinez', 'evelyn.martinez@email.com', '+996555100018', '1998-09-29', '2026-04-20', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (19, 'Alexander', 'Robinson', 'alexander.robinson@email.com', '+996555100019', '1994-02-08', '2026-05-01', 'inactive');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (20, 'Ella', 'Clark', 'ella.clark@email.com', '+996555100020', '2001-07-03', '2026-05-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (21, 'Daniel', 'Rodriguez', 'daniel.rodriguez@email.com', '+996555100021', '1997-03-14', '2026-05-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (22, 'Grace', 'Lewis', 'grace.lewis@email.com', '+996555100022', '1999-11-26', '2026-05-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (23, 'Jack', 'Lee', 'jack.lee@email.com', '+996555100023', '1993-04-30', '2026-05-20', 'inactive');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (24, 'Chloe', 'Walker', 'chloe.walker@email.com', '+996555100024', '2000-10-16', '2026-06-01', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (25, 'Sebastian', 'Hall', 'sebastian.hall@email.com', '+996555100025', '1996-05-09', '2026-06-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (26, 'Oliver', 'Scott', 'growth3@fitnessstudio.test', NULL, NULL, '2026-10-04', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (27, 'Ella', 'Nelson', 'growth12@fitnessstudio.test', NULL, NULL, '2026-11-03', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (28, 'Ryan', 'Mitchell', 'growth15@fitnessstudio.test', NULL, NULL, '2026-11-06', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (29, 'Leo', 'Green', 'growth9@fitnessstudio.test', NULL, NULL, '2026-10-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (30, 'Zoe', 'Phillips', 'growth18@fitnessstudio.test', NULL, NULL, '2026-11-09', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (31, 'Lily', 'Campbell', 'growth14@fitnessstudio.test', NULL, NULL, '2026-11-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (32, 'Adam', 'Stewart', 'growth23@fitnessstudio.test', NULL, NULL, '2026-11-14', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (33, 'Sophie', 'Turner', 'growth2@fitnessstudio.test', NULL, NULL, '2026-10-03', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (34, 'Aria', 'Roberts', 'growth16@fitnessstudio.test', NULL, NULL, '2026-11-07', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (35, 'Noah', 'Carter', 'growth17@fitnessstudio.test', NULL, NULL, '2026-11-08', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (36, 'Lucas', 'Young', 'growth5@fitnessstudio.test', NULL, NULL, '2026-10-06', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (37, 'Daniel', 'Clark', 'growth1@fitnessstudio.test', NULL, NULL, '2026-10-02', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (38, 'Henry', 'Adams', 'growth11@fitnessstudio.test', NULL, NULL, '2026-11-02', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (39, 'Maya', 'Morris', 'growth24@fitnessstudio.test', NULL, NULL, '2026-11-15', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (40, 'Emma', 'Walker', 'growth4@fitnessstudio.test', NULL, NULL, '2026-10-05', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (41, 'Ethan', 'King', 'growth7@fitnessstudio.test', NULL, NULL, '2026-10-08', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (42, 'Ruby', 'Parker', 'growth20@fitnessstudio.test', NULL, NULL, '2026-11-11', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (43, 'James', 'Rogers', 'growth25@fitnessstudio.test', NULL, NULL, '2026-11-16', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (44, 'Grace', 'Baker', 'growth10@fitnessstudio.test', NULL, NULL, '2026-10-11', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (45, 'Oscar', 'Evans', 'growth19@fitnessstudio.test', NULL, NULL, '2026-11-10', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (46, 'Jack', 'Hill', 'growth13@fitnessstudio.test', NULL, NULL, '2026-11-04', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (47, 'Mia', 'Allen', 'growth6@fitnessstudio.test', NULL, NULL, '2026-10-07', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (48, 'Chloe', 'Wright', 'growth8@fitnessstudio.test', NULL, NULL, '2026-10-09', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (49, 'Ivy', 'Collins', 'growth22@fitnessstudio.test', NULL, NULL, '2026-11-13', 'active');
INSERT INTO public.clients OVERRIDING SYSTEM VALUE VALUES (50, 'Leo', 'Edwards', 'growth21@fitnessstudio.test', NULL, NULL, '2026-11-12', 'active');


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, '2026-11-25 10:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (2, 2, 1, '2026-11-25 10:15:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (3, 3, 2, '2026-11-25 11:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (4, 4, 3, '2026-11-25 12:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (5, 5, 4, '2026-11-26 09:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (6, 6, 5, '2026-11-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (7, 7, 5, '2026-11-26 10:30:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (8, 8, 6, '2026-11-26 11:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (9, 9, 7, '2026-11-27 12:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (10, 10, 8, '2026-11-27 13:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (11, 11, 9, '2026-11-27 14:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (12, 12, 10, '2026-11-27 15:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (13, 13, 1, '2026-11-28 10:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (14, 14, 2, '2026-11-28 11:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (15, 15, 3, '2026-11-28 12:00:00', 'confirmed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (16, 1, 11, '2026-02-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (17, 2, 11, '2026-02-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (18, 3, 11, '2026-02-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (19, 1, 12, '2026-08-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (20, 2, 12, '2026-08-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (21, 3, 12, '2026-08-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (22, 1, 13, '2026-11-19 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (23, 2, 13, '2026-11-18 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (24, 3, 13, '2026-11-17 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (25, 1, 14, '2026-04-10 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (26, 2, 14, '2026-04-09 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (27, 3, 14, '2026-04-08 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (28, 1, 15, '2026-06-25 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (29, 2, 15, '2026-06-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (30, 3, 15, '2026-06-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (31, 1, 16, '2026-03-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (32, 2, 16, '2026-03-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (33, 3, 16, '2026-02-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (34, 1, 17, '2026-02-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (35, 2, 17, '2026-02-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (36, 3, 17, '2026-02-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (37, 1, 18, '2026-05-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (38, 2, 18, '2026-05-11 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (39, 3, 18, '2026-05-10 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (40, 1, 19, '2026-11-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (41, 2, 19, '2026-11-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (42, 3, 19, '2026-11-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (43, 1, 20, '2026-01-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (44, 2, 20, '2026-01-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (45, 1, 21, '2026-01-10 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (46, 2, 21, '2026-01-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (47, 1, 22, '2026-08-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (48, 2, 22, '2026-08-01 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (49, 3, 22, '2026-07-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (50, 1, 23, '2026-10-17 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (51, 2, 23, '2026-10-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (52, 3, 23, '2026-10-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (53, 1, 24, '2026-07-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (54, 2, 24, '2026-07-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (55, 3, 24, '2026-07-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (56, 1, 25, '2026-07-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (57, 2, 25, '2026-07-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (58, 3, 25, '2026-07-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (59, 1, 26, '2026-10-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (60, 2, 26, '2026-10-11 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (61, 3, 26, '2026-10-10 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (62, 1, 27, '2026-09-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (63, 2, 27, '2026-09-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (64, 3, 27, '2026-09-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (65, 1, 28, '2026-05-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (66, 2, 28, '2026-05-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (67, 3, 28, '2026-05-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (68, 1, 29, '2026-02-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (69, 2, 29, '2026-02-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (70, 3, 29, '2026-02-21 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (71, 1, 30, '2026-09-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (72, 2, 30, '2026-09-14 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (73, 3, 30, '2026-09-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (74, 1, 32, '2026-08-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (75, 2, 32, '2026-08-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (76, 3, 32, '2026-08-19 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (77, 1, 33, '2026-10-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (78, 2, 33, '2026-10-30 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (79, 3, 33, '2026-10-29 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (80, 1, 34, '2026-04-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (81, 2, 34, '2026-04-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (82, 3, 34, '2026-04-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (83, 1, 35, '2026-03-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (84, 2, 35, '2026-03-11 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (85, 3, 35, '2026-03-10 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (86, 1, 36, '2026-02-09 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (87, 2, 36, '2026-02-08 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (88, 3, 36, '2026-02-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (89, 1, 37, '2026-01-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (90, 2, 37, '2026-01-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (91, 3, 37, '2026-02-04 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (92, 1, 38, '2026-03-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (93, 2, 38, '2026-04-01 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (94, 3, 38, '2026-03-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (95, 1, 39, '2026-03-25 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (96, 2, 39, '2026-03-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (97, 3, 39, '2026-03-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (98, 1, 40, '2026-08-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (99, 2, 40, '2026-08-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (100, 3, 40, '2026-08-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (101, 1, 41, '2026-09-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (102, 2, 41, '2026-09-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (103, 3, 41, '2026-09-03 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (104, 1, 42, '2026-09-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (105, 2, 42, '2026-09-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (106, 3, 42, '2026-09-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (107, 1, 43, '2026-02-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (108, 2, 43, '2026-02-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (109, 3, 43, '2026-02-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (110, 25, 44, '2026-10-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (111, 1, 44, '2026-10-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (112, 2, 44, '2026-10-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (113, 1, 45, '2026-04-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (114, 2, 45, '2026-04-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (115, 3, 45, '2026-04-05 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (116, 24, 46, '2026-11-09 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (117, 25, 46, '2026-11-08 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (118, 1, 46, '2026-11-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (119, 1, 47, '2026-03-29 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (120, 2, 47, '2026-03-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (121, 3, 47, '2026-04-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (122, 22, 48, '2026-06-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (123, 23, 48, '2026-06-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (124, 24, 48, '2026-06-13 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (125, 22, 49, '2026-10-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (126, 23, 49, '2026-10-26 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (127, 24, 49, '2026-10-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (128, 21, 50, '2026-10-11 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (129, 22, 50, '2026-10-10 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (130, 23, 50, '2026-10-09 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (131, 1, 51, '2026-01-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (132, 2, 51, '2026-01-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (133, 3, 51, '2026-01-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (134, 1, 52, '2026-03-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (135, 2, 52, '2026-02-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (136, 3, 52, '2026-02-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (137, 1, 53, '2026-01-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (138, 2, 53, '2026-01-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (139, 3, 53, '2026-01-15 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (140, 1, 54, '2026-01-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (141, 2, 54, '2026-01-13 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (142, 3, 54, '2026-01-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (143, 16, 56, '2026-07-06 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (144, 17, 56, '2026-07-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (145, 18, 56, '2026-07-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (146, 16, 57, '2026-08-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (147, 17, 57, '2026-08-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (148, 18, 57, '2026-08-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (149, 15, 58, '2026-10-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (150, 16, 58, '2026-10-03 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (151, 17, 58, '2026-10-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (152, 14, 59, '2026-05-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (153, 15, 59, '2026-05-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (154, 16, 59, '2026-05-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (155, 13, 60, '2026-09-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (156, 14, 60, '2026-09-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (157, 15, 60, '2026-09-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (158, 12, 61, '2026-05-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (159, 13, 61, '2026-05-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (160, 14, 61, '2026-05-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (161, 12, 62, '2026-08-08 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (162, 13, 62, '2026-08-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (163, 14, 62, '2026-08-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (164, 11, 63, '2026-05-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (165, 12, 63, '2026-05-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (166, 13, 63, '2026-05-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (167, 10, 64, '2026-09-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (168, 11, 64, '2026-09-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (169, 12, 64, '2026-09-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (170, 9, 65, '2026-06-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (171, 10, 65, '2026-06-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (172, 11, 65, '2026-06-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (173, 1, 66, '2026-02-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (174, 2, 66, '2026-02-03 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (175, 3, 66, '2026-02-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (176, 8, 67, '2026-09-30 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (177, 9, 67, '2026-09-29 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (178, 10, 67, '2026-09-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (179, 7, 68, '2026-03-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (180, 8, 68, '2026-03-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (181, 9, 68, '2026-03-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (182, 6, 69, '2026-03-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (183, 7, 69, '2026-03-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (184, 8, 69, '2026-03-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (185, 6, 70, '2026-06-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (186, 7, 70, '2026-06-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (187, 8, 70, '2026-05-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (188, 5, 71, '2026-10-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (189, 6, 71, '2026-10-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (190, 7, 71, '2026-10-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (191, 4, 72, '2026-07-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (192, 5, 72, '2026-07-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (193, 6, 72, '2026-07-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (194, 3, 73, '2026-06-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (195, 4, 73, '2026-06-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (196, 5, 73, '2026-06-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (197, 3, 74, '2026-06-29 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (198, 4, 74, '2026-06-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (199, 5, 74, '2026-06-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (200, 2, 75, '2026-07-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (201, 3, 75, '2026-07-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (202, 4, 75, '2026-07-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (203, 1, 76, '2026-05-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (204, 2, 76, '2026-05-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (205, 3, 76, '2026-05-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (206, 1, 77, '2026-04-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (207, 2, 77, '2026-04-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (208, 3, 77, '2026-05-06 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (209, 1, 78, '2026-02-09 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (210, 2, 78, '2026-02-18 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (211, 3, 78, '2026-02-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (212, 1, 79, '2026-09-21 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (213, 2, 79, '2026-09-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (214, 3, 79, '2026-09-19 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (215, 1, 80, '2026-07-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (216, 2, 80, '2026-07-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (217, 3, 80, '2026-07-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (218, 1, 81, '2026-06-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (219, 2, 81, '2026-06-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (220, 3, 81, '2026-06-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (221, 1, 82, '2026-09-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (222, 2, 82, '2026-09-19 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (223, 3, 82, '2026-09-18 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (224, 1, 83, '2026-08-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (225, 2, 83, '2026-08-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (226, 3, 83, '2026-08-04 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (227, 1, 84, '2026-06-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (228, 2, 84, '2026-06-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (229, 3, 84, '2026-06-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (230, 1, 85, '2026-04-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (231, 2, 85, '2026-04-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (232, 3, 85, '2026-04-14 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (233, 1, 86, '2026-10-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (234, 2, 86, '2026-10-06 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (235, 3, 86, '2026-10-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (236, 1, 87, '2026-06-09 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (237, 2, 87, '2026-06-08 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (238, 3, 87, '2026-06-17 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (239, 1, 88, '2026-04-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (240, 2, 88, '2026-04-29 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (241, 3, 88, '2026-04-28 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (242, 1, 89, '2026-07-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (243, 2, 89, '2026-07-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (244, 3, 89, '2026-07-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (245, 1, 90, '2026-02-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (246, 2, 90, '2026-01-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (247, 3, 90, '2026-01-30 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (248, 1, 91, '2026-01-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (249, 2, 91, '2026-01-23 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (250, 3, 91, '2026-01-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (251, 1, 92, '2026-11-22 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (252, 2, 92, '2026-11-21 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (253, 3, 92, '2026-11-20 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (254, 1, 93, '2026-08-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (255, 2, 93, '2026-08-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (256, 3, 93, '2026-08-13 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (257, 1, 94, '2026-03-11 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (258, 2, 94, '2026-03-10 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (259, 3, 94, '2026-03-09 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (260, 1, 95, '2026-04-14 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (261, 2, 95, '2026-04-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (262, 3, 95, '2026-04-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (263, 1, 96, '2026-03-16 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (264, 2, 96, '2026-03-15 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (265, 3, 96, '2026-03-14 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (266, 1, 97, '2026-05-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (267, 2, 97, '2026-05-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (268, 3, 97, '2026-06-03 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (269, 1, 98, '2026-08-24 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (270, 2, 98, '2026-09-02 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (271, 3, 98, '2026-09-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (272, 1, 99, '2026-05-27 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (273, 2, 99, '2026-05-26 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (274, 3, 99, '2026-05-25 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (275, 1, 100, '2026-04-07 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (276, 2, 100, '2026-04-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (277, 3, 100, '2026-04-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (278, 1, 101, '2026-08-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (279, 2, 101, '2026-07-31 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (280, 3, 101, '2026-07-30 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (281, 1, 102, '2026-05-01 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (282, 2, 102, '2026-04-30 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (283, 3, 102, '2026-04-29 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (284, 1, 103, '2026-11-14 10:00:00', 'cancelled');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (285, 2, 103, '2026-11-13 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (286, 3, 103, '2026-11-12 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (287, 1, 104, '2026-11-06 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (288, 2, 104, '2026-11-05 10:00:00', 'completed');
INSERT INTO public.bookings OVERRIDING SYSTEM VALUE VALUES (289, 3, 104, '2026-11-04 10:00:00', 'completed');


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (1, 6, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (2, 16, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (3, 17, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (4, 18, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (5, 19, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (6, 20, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (7, 21, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (8, 22, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (9, 23, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (10, 25, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (11, 27, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (12, 29, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (13, 30, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (14, 31, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (15, 32, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (16, 33, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (17, 34, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (18, 35, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (19, 36, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (20, 37, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (21, 38, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (22, 39, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (23, 40, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (24, 41, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (25, 42, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (26, 43, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (27, 44, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (28, 45, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (29, 46, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (30, 47, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (31, 49, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (32, 51, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (33, 52, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (34, 53, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (35, 54, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (36, 55, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (37, 56, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (38, 57, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (39, 58, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (40, 59, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (41, 60, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (42, 61, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (43, 62, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (44, 63, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (45, 64, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (46, 65, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (47, 66, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (48, 67, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (49, 68, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (50, 69, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (51, 71, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (52, 73, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (53, 74, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (54, 75, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (55, 76, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (56, 77, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (57, 78, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (58, 79, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (59, 80, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (60, 81, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (61, 82, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (62, 83, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (63, 84, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (64, 85, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (65, 86, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (66, 87, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (67, 88, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (68, 89, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (69, 90, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (70, 92, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (71, 94, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (72, 96, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (73, 97, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (74, 98, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (75, 99, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (76, 100, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (77, 101, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (78, 102, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (79, 103, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (80, 104, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (81, 105, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (82, 106, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (83, 107, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (84, 108, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (85, 109, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (86, 110, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (87, 111, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (88, 112, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (89, 113, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (90, 114, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (91, 116, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (92, 117, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (93, 118, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (94, 120, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (95, 121, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (96, 122, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (97, 123, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (98, 125, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (99, 127, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (100, 128, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (101, 130, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (102, 131, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (103, 132, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (104, 133, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (105, 134, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (106, 135, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (107, 136, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (108, 137, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (109, 138, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (110, 140, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (111, 142, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (112, 144, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (113, 145, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (114, 146, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (115, 147, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (116, 148, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (117, 149, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (118, 150, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (119, 151, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (120, 152, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (121, 153, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (122, 154, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (123, 155, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (124, 156, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (125, 157, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (126, 158, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (127, 159, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (128, 160, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (129, 161, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (130, 162, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (131, 163, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (132, 164, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (133, 165, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (134, 166, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (135, 167, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (136, 168, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (137, 169, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (138, 170, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (139, 171, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (140, 172, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (141, 173, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (142, 174, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (143, 175, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (144, 176, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (145, 177, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (146, 178, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (147, 179, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (148, 180, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (149, 181, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (150, 182, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (151, 183, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (152, 184, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (153, 185, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (154, 186, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (155, 187, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (156, 188, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (157, 189, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (158, 190, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (159, 191, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (160, 192, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (161, 193, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (162, 194, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (163, 195, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (164, 196, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (165, 197, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (166, 198, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (167, 199, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (168, 200, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (169, 201, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (170, 202, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (171, 203, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (172, 204, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (173, 205, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (174, 206, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (175, 207, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (176, 209, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (177, 211, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (178, 213, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (179, 214, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (180, 215, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (181, 216, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (182, 217, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (183, 218, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (184, 219, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (185, 220, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (186, 221, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (187, 222, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (188, 223, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (189, 224, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (190, 225, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (191, 226, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (192, 227, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (193, 228, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (194, 229, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (195, 230, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (196, 231, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (197, 233, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (198, 235, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (199, 237, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (200, 238, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (201, 239, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (202, 240, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (203, 241, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (204, 242, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (205, 243, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (206, 244, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (207, 245, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (208, 246, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (209, 247, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (210, 248, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (211, 249, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (212, 250, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (213, 251, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (214, 252, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (215, 253, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (216, 254, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (217, 255, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (218, 257, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (219, 259, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (220, 261, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (221, 262, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (222, 263, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (223, 264, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (224, 265, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (225, 266, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (226, 267, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (227, 268, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (228, 269, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (229, 270, 'absent', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (230, 271, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (231, 272, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (232, 273, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (233, 274, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (234, 275, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (235, 276, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (236, 277, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (237, 278, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (238, 279, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (239, 281, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (240, 283, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (241, 285, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (242, 286, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (243, 287, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (244, 288, 'present', '2026-12-16 21:23:45.226598');
INSERT INTO public.attendance OVERRIDING SYSTEM VALUE VALUES (245, 289, 'present', '2026-12-16 21:23:45.226598');


--
-- Data for Name: memberships; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.memberships OVERRIDING SYSTEM VALUE VALUES (1, 'Basic', 30, 4, 3000.00, '4 group sessions per month');
INSERT INTO public.memberships OVERRIDING SYSTEM VALUE VALUES (2, 'Standard', 30, 8, 5500.00, '8 group sessions per month');
INSERT INTO public.memberships OVERRIDING SYSTEM VALUE VALUES (3, 'Premium', 30, 12, 7500.00, '12 group sessions per month');
INSERT INTO public.memberships OVERRIDING SYSTEM VALUE VALUES (4, 'Unlimited', 30, NULL, 10000.00, 'Unlimited group sessions');
INSERT INTO public.memberships OVERRIDING SYSTEM VALUE VALUES (5, 'Personal Training', 30, 4, 14000.00, '4 personal training sessions');


--
-- Data for Name: client_memberships; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (1, 1, 3, '2026-11-01', '2026-11-30', 8, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (2, 2, 2, '2026-11-05', '2026-12-04', 5, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (3, 3, 4, '2026-11-01', '2026-11-30', NULL, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (4, 4, 1, '2026-11-10', '2026-12-09', 2, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (5, 5, 5, '2026-11-01', '2026-11-30', 3, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (6, 6, 3, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (7, 7, 2, '2026-11-15', '2026-12-14', 6, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (8, 8, 4, '2026-11-01', '2026-11-30', NULL, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (9, 9, 1, '2026-11-20', '2026-12-19', 3, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (10, 10, 3, '2026-11-01', '2026-11-30', 7, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (11, 11, 2, '2026-11-10', '2026-12-09', 4, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (12, 12, 5, '2026-11-01', '2026-11-30', 2, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (13, 13, 3, '2026-11-05', '2026-12-04', 9, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (14, 14, 4, '2026-11-01', '2026-11-30', NULL, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (15, 15, 1, '2026-11-15', '2026-12-14', 1, 'active');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (16, 4, 4, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (17, 20, 5, '2026-05-05', '2026-06-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (18, 23, 3, '2026-05-20', '2026-06-18', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (19, 24, 4, '2026-06-01', '2026-06-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (20, 5, 5, '2026-02-05', '2026-03-06', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (21, 17, 2, '2026-04-15', '2026-05-14', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (22, 2, 2, '2026-01-12', '2026-02-10', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (23, 21, 1, '2026-05-10', '2026-06-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (24, 11, 1, '2026-03-10', '2026-04-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (25, 8, 3, '2026-02-20', '2026-03-21', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (26, 18, 3, '2026-04-20', '2026-05-19', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (27, 10, 5, '2026-03-05', '2026-04-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (28, 9, 4, '2026-03-01', '2026-03-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (29, 13, 3, '2026-03-20', '2026-04-18', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (30, 3, 3, '2026-01-15', '2026-02-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (31, 6, 1, '2026-02-10', '2026-03-11', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (32, 22, 2, '2026-05-15', '2026-06-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (33, 14, 4, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (34, 12, 2, '2026-03-15', '2026-04-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (35, 7, 2, '2026-02-15', '2026-03-16', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (36, 25, 5, '2026-06-05', '2026-07-04', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (37, 19, 4, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (38, 1, 1, '2026-01-10', '2026-02-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (39, 16, 1, '2026-04-10', '2026-05-09', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (40, 15, 5, '2026-04-05', '2026-05-04', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (41, 1, 1, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (42, 1, 1, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (43, 1, 1, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (44, 1, 1, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (45, 1, 1, '2026-11-01', '2026-11-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (46, 6, 1, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (47, 6, 1, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (48, 6, 1, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (49, 6, 1, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (50, 11, 1, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (51, 2, 2, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (52, 2, 2, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (53, 2, 2, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (54, 2, 2, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (55, 2, 2, '2026-11-01', '2026-11-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (56, 7, 2, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (57, 7, 2, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (58, 7, 2, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (59, 7, 2, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (60, 12, 2, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (61, 3, 3, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (62, 3, 3, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (63, 3, 3, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (64, 3, 3, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (65, 3, 3, '2026-11-01', '2026-11-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (66, 8, 3, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (67, 8, 3, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (68, 8, 3, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (69, 8, 3, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (70, 13, 3, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (71, 4, 4, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (72, 4, 4, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (73, 4, 4, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (74, 4, 4, '2026-11-01', '2026-11-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (75, 9, 4, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (76, 9, 4, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (77, 9, 4, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (78, 9, 4, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (79, 5, 5, '2026-02-01', '2026-03-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (80, 5, 5, '2026-04-01', '2026-04-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (81, 5, 5, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (82, 5, 5, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (83, 10, 5, '2026-05-01', '2026-05-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (84, 10, 5, '2026-10-01', '2026-10-30', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (85, 9, 1, '2026-07-21', '2026-08-19', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (86, 16, 1, '2026-08-21', '2026-09-19', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (87, 23, 1, '2026-09-21', '2026-10-20', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (88, 25, 1, '2026-07-03', '2026-08-01', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (89, 7, 1, '2026-08-03', '2026-09-01', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (90, 14, 1, '2026-09-03', '2026-10-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (91, 10, 2, '2026-07-23', '2026-08-21', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (92, 17, 2, '2026-08-23', '2026-09-21', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (93, 24, 2, '2026-09-23', '2026-10-22', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (94, 2, 2, '2026-07-07', '2026-08-05', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (95, 9, 2, '2026-08-07', '2026-09-05', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (96, 16, 2, '2026-09-07', '2026-10-06', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (97, 1, 2, '2026-07-05', '2026-08-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (98, 8, 2, '2026-08-05', '2026-09-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (99, 15, 2, '2026-09-05', '2026-10-04', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (100, 5, 3, '2026-07-13', '2026-08-11', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (101, 12, 3, '2026-08-13', '2026-09-11', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (102, 19, 3, '2026-09-13', '2026-10-12', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (103, 4, 3, '2026-07-11', '2026-08-09', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (104, 11, 3, '2026-08-11', '2026-09-09', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (105, 18, 3, '2026-09-11', '2026-10-10', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (106, 3, 3, '2026-07-09', '2026-08-07', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (107, 10, 3, '2026-08-09', '2026-09-07', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (108, 17, 3, '2026-09-09', '2026-10-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (109, 6, 4, '2026-07-15', '2026-08-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (110, 13, 4, '2026-08-15', '2026-09-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (111, 20, 4, '2026-09-15', '2026-10-14', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (112, 8, 5, '2026-07-19', '2026-08-17', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (113, 15, 5, '2026-08-19', '2026-09-17', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (114, 22, 5, '2026-09-19', '2026-10-18', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (115, 7, 5, '2026-07-17', '2026-08-15', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (116, 14, 5, '2026-08-17', '2026-09-15', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (117, 21, 5, '2026-09-17', '2026-10-16', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (118, 37, 4, '2026-10-02', '2026-10-31', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (119, 33, 3, '2026-10-03', '2026-11-01', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (120, 26, 5, '2026-10-04', '2026-11-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (121, 40, 4, '2026-10-05', '2026-11-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (122, 36, 3, '2026-10-06', '2026-11-04', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (123, 47, 5, '2026-10-07', '2026-11-05', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (124, 41, 4, '2026-10-08', '2026-11-06', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (125, 48, 3, '2026-10-09', '2026-11-07', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (126, 29, 5, '2026-10-10', '2026-11-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (127, 44, 4, '2026-10-11', '2026-11-09', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (128, 38, 3, '2026-11-02', '2026-12-01', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (129, 27, 5, '2026-11-03', '2026-12-02', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (130, 46, 4, '2026-11-04', '2026-12-03', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (131, 31, 3, '2026-11-05', '2026-12-04', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (132, 28, 5, '2026-11-06', '2026-12-05', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (133, 34, 4, '2026-11-07', '2026-12-06', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (134, 35, 3, '2026-11-08', '2026-12-07', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (135, 30, 5, '2026-11-09', '2026-12-08', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (136, 45, 4, '2026-11-10', '2026-12-09', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (137, 42, 3, '2026-11-11', '2026-12-10', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (138, 50, 5, '2026-11-12', '2026-12-11', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (139, 49, 4, '2026-11-13', '2026-12-12', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (140, 32, 3, '2026-11-14', '2026-12-13', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (141, 39, 5, '2026-11-15', '2026-12-14', 0, 'expired');
INSERT INTO public.client_memberships OVERRIDING SYSTEM VALUE VALUES (142, 43, 4, '2026-11-16', '2026-12-15', 0, 'expired');


--
-- Data for Name: expenses; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (1, 'Rent', 'Facility', 80000.00, '2026-11-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (2, 'Electricity', 'Utilities', 8000.00, '2026-11-05', 'Electricity bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (3, 'Water', 'Utilities', 2500.00, '2026-11-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (4, 'Cleaning Supplies', 'Supplies', 3500.00, '2026-11-07', 'Cleaning products');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (6, 'Equipment Maintenance', 'Maintenance', 7000.00, '2026-11-12', 'Pilates equipment maintenance');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (7, 'Internet', 'Utilities', 2000.00, '2026-11-15', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (8, 'Office Supplies', 'Supplies', 1800.00, '2026-11-18', 'Office stationery');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (9, 'Water', 'Utilities', 3300.00, '2026-08-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (10, 'Rent', 'Facility', 80000.00, '2026-03-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (11, 'Rent', 'Facility', 80000.00, '2026-07-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (12, 'Cleaning Supplies', 'Supplies', 3000.00, '2026-01-15', 'Cleaning products');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (13, 'Water', 'Utilities', 2300.00, '2026-02-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (14, 'Water', 'Utilities', 2800.00, '2026-09-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (15, 'Electricity', 'Utilities', 4500.00, '2026-04-05', 'Electricity bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (16, 'Water', 'Utilities', 3200.00, '2026-07-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (17, 'Internet', 'Utilities', 2000.00, '2026-03-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (18, 'Marketing Campaign', 'Marketing', 7000.00, '2026-03-15', 'Spring promotion');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (19, 'Internet', 'Utilities', 2000.00, '2026-02-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (20, 'Internet', 'Utilities', 2000.00, '2026-07-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (21, 'Water', 'Utilities', 2500.00, '2026-03-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (22, 'Water', 'Utilities', 3000.00, '2026-06-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (23, 'Marketing Campaign', 'Marketing', 15000.00, '2026-09-15', 'Back to routine promotion');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (24, 'Rent', 'Facility', 80000.00, '2026-04-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (25, 'Water', 'Utilities', 2500.00, '2026-01-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (26, 'Office Supplies', 'Supplies', 3500.00, '2026-10-18', 'Office stationery');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (27, 'Equipment Maintenance', 'Maintenance', 8500.00, '2026-08-18', 'Equipment servicing');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (28, 'Rent', 'Facility', 80000.00, '2026-10-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (29, 'Rent', 'Facility', 80000.00, '2026-05-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (30, 'Electricity', 'Utilities', 5000.00, '2026-05-05', 'Electricity bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (31, 'Electricity', 'Utilities', 6000.00, '2026-10-05', 'Heating season electricity');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (32, 'Rent', 'Facility', 80000.00, '2026-01-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (33, 'Electricity', 'Utilities', 5000.00, '2026-03-05', 'Electricity bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (34, 'Electricity', 'Utilities', 6500.00, '2026-06-05', 'Electricity and cooling');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (35, 'Internet', 'Utilities', 2000.00, '2026-06-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (36, 'Rent', 'Facility', 80000.00, '2026-09-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (37, 'Internet', 'Utilities', 2000.00, '2026-04-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (38, 'Rent', 'Facility', 80000.00, '2026-08-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (39, 'Internet', 'Utilities', 2000.00, '2026-10-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (40, 'Water', 'Utilities', 2600.00, '2026-04-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (41, 'Electricity', 'Utilities', 7500.00, '2026-07-05', 'Summer air conditioning');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (42, 'Equipment Maintenance', 'Maintenance', 4500.00, '2026-02-18', 'Equipment inspection');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (43, 'Electricity', 'Utilities', 5500.00, '2026-09-05', 'Electricity bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (44, 'Electricity', 'Utilities', 7000.00, '2026-02-05', 'Winter heating costs');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (45, 'Internet', 'Utilities', 2000.00, '2026-01-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (46, 'Internet', 'Utilities', 2000.00, '2026-08-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (47, 'Electricity', 'Utilities', 7000.00, '2026-08-05', 'Summer cooling costs');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (48, 'Internet', 'Utilities', 2000.00, '2026-05-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (49, 'Water', 'Utilities', 2800.00, '2026-05-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (50, 'Internet', 'Utilities', 2000.00, '2026-09-10', 'Monthly internet service');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (51, 'Water', 'Utilities', 2700.00, '2026-10-05', 'Water bill');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (52, 'Rent', 'Facility', 80000.00, '2026-02-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (53, 'Cleaning Supplies', 'Supplies', 4000.00, '2026-07-15', 'Cleaning products');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (54, 'Electricity', 'Utilities', 6500.00, '2026-01-05', 'Winter electricity and heating');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (55, 'Rent', 'Facility', 80000.00, '2026-06-01', 'Monthly studio rent');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (56, 'Cleaning Supplies', 'Supplies', 3500.00, '2026-04-17', 'Cleaning products');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (57, 'Marketing Campaign', 'Marketing', 12000.00, '2026-05-15', 'Summer enrollment campaign');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (58, 'Equipment Maintenance', 'Maintenance', 6000.00, '2026-06-20', 'Pilates equipment maintenance');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (5, 'Marketing Campaign', 'Marketing', 40000.00, '2026-11-10', 'Expanded social media advertising campaign for new client acquisition');
INSERT INTO public.expenses OVERRIDING SYSTEM VALUE VALUES (59, 'Marketing Campaign', 'Marketing', 25000.00, '2026-10-20', 'Autumn advertising campaign for new client acquisition');


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: ekaterinapak
--

INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 6500.00, '2026-11-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (2, 2, 2, 4500.00, '2026-11-05 10:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (3, 3, 3, 9000.00, '2026-11-01 11:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (4, 4, 4, 2500.00, '2026-11-10 12:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (5, 5, 5, 12000.00, '2026-11-01 13:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (6, 6, 6, 6500.00, '2026-10-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (7, 7, 7, 4500.00, '2026-11-15 10:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (8, 8, 8, 9000.00, '2026-11-01 11:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (9, 9, 9, 2500.00, '2026-11-20 12:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (10, 10, 10, 6500.00, '2026-11-01 13:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (11, 11, 11, 4500.00, '2026-11-10 14:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (12, 12, 12, 12000.00, '2026-11-01 15:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (13, 13, 13, 6500.00, '2026-11-05 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (14, 14, 14, 9000.00, '2026-11-01 10:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (15, 15, 15, 2500.00, '2026-11-15 11:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (16, 16, 39, 2500.00, '2026-04-10 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (17, 1, 38, 2500.00, '2026-01-10 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (18, 6, 31, 2500.00, '2026-02-10 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (19, 11, 24, 2500.00, '2026-03-10 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (20, 21, 23, 2500.00, '2026-05-10 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (21, 7, 35, 4500.00, '2026-02-15 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (22, 12, 34, 4500.00, '2026-03-15 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (23, 22, 32, 4500.00, '2026-05-15 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (24, 2, 22, 4500.00, '2026-01-12 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (25, 17, 21, 4500.00, '2026-04-15 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (26, 3, 30, 6500.00, '2026-01-15 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (27, 13, 29, 6500.00, '2026-03-20 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (28, 18, 26, 6500.00, '2026-04-20 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (29, 8, 25, 6500.00, '2026-02-20 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (30, 23, 18, 6500.00, '2026-05-20 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (31, 19, 37, 9000.00, '2026-05-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (32, 14, 33, 9000.00, '2026-04-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (33, 9, 28, 9000.00, '2026-03-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (34, 24, 19, 9000.00, '2026-06-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (35, 4, 16, 9000.00, '2026-02-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (36, 15, 40, 12000.00, '2026-04-05 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (37, 25, 36, 12000.00, '2026-06-05 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (38, 10, 27, 12000.00, '2026-03-05 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (39, 5, 20, 12000.00, '2026-02-05 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (40, 20, 17, 12000.00, '2026-05-05 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (41, 1, 41, 3000.00, '2026-02-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (42, 1, 42, 3000.00, '2026-04-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (43, 1, 43, 3000.00, '2026-05-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (44, 1, 44, 3000.00, '2026-10-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (45, 1, 45, 3000.00, '2026-11-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (46, 6, 46, 3000.00, '2026-02-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (47, 6, 47, 3000.00, '2026-04-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (48, 6, 48, 3000.00, '2026-05-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (49, 6, 49, 3000.00, '2026-10-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (50, 11, 50, 3000.00, '2026-10-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (51, 2, 51, 5500.00, '2026-02-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (52, 2, 52, 5500.00, '2026-04-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (53, 2, 53, 5500.00, '2026-05-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (54, 2, 54, 5500.00, '2026-10-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (55, 2, 55, 5500.00, '2026-11-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (56, 7, 56, 5500.00, '2026-02-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (57, 7, 57, 5500.00, '2026-04-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (58, 7, 58, 5500.00, '2026-05-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (59, 7, 59, 5500.00, '2026-10-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (60, 12, 60, 5500.00, '2026-10-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (61, 3, 61, 7500.00, '2026-02-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (62, 3, 62, 7500.00, '2026-04-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (63, 3, 63, 7500.00, '2026-05-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (64, 3, 64, 7500.00, '2026-10-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (65, 3, 65, 7500.00, '2026-11-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (66, 8, 66, 7500.00, '2026-02-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (67, 8, 67, 7500.00, '2026-04-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (68, 8, 68, 7500.00, '2026-05-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (69, 8, 69, 7500.00, '2026-10-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (70, 13, 70, 7500.00, '2026-10-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (71, 4, 71, 10000.00, '2026-04-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (72, 4, 72, 10000.00, '2026-05-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (73, 4, 73, 10000.00, '2026-10-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (74, 4, 74, 10000.00, '2026-11-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (75, 9, 75, 10000.00, '2026-02-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (76, 9, 76, 10000.00, '2026-04-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (77, 9, 77, 10000.00, '2026-05-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (78, 9, 78, 10000.00, '2026-10-01 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (79, 5, 79, 14000.00, '2026-02-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (80, 5, 80, 14000.00, '2026-04-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (81, 5, 81, 14000.00, '2026-05-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (82, 5, 82, 14000.00, '2026-10-01 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (83, 10, 83, 14000.00, '2026-05-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (84, 10, 84, 14000.00, '2026-10-01 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (85, 9, 85, 3000.00, '2026-07-21 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (86, 16, 86, 3000.00, '2026-08-21 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (87, 23, 87, 3000.00, '2026-09-21 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (88, 25, 88, 3000.00, '2026-07-03 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (89, 7, 89, 3000.00, '2026-08-03 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (90, 14, 90, 3000.00, '2026-09-03 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (91, 10, 91, 5500.00, '2026-07-23 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (92, 17, 92, 5500.00, '2026-08-23 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (93, 24, 93, 5500.00, '2026-09-23 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (94, 2, 94, 5500.00, '2026-07-07 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (95, 9, 95, 5500.00, '2026-08-07 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (96, 16, 96, 5500.00, '2026-09-07 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (97, 1, 97, 5500.00, '2026-07-05 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (98, 8, 98, 5500.00, '2026-08-05 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (99, 15, 99, 5500.00, '2026-09-05 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (100, 5, 100, 7500.00, '2026-07-13 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (101, 12, 101, 7500.00, '2026-08-13 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (102, 19, 102, 7500.00, '2026-09-13 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (103, 4, 103, 7500.00, '2026-07-11 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (104, 11, 104, 7500.00, '2026-08-11 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (105, 18, 105, 7500.00, '2026-09-11 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (106, 3, 106, 7500.00, '2026-07-09 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (107, 10, 107, 7500.00, '2026-08-09 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (108, 17, 108, 7500.00, '2026-09-09 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (109, 6, 109, 10000.00, '2026-07-15 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (110, 13, 110, 10000.00, '2026-08-15 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (111, 20, 111, 10000.00, '2026-09-15 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (112, 8, 112, 14000.00, '2026-07-19 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (113, 15, 113, 14000.00, '2026-08-19 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (114, 22, 114, 14000.00, '2026-09-19 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (115, 7, 115, 14000.00, '2026-07-17 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (116, 14, 116, 14000.00, '2026-08-17 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (117, 21, 117, 14000.00, '2026-09-17 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (118, 37, 118, 10000.00, '2026-10-02 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (119, 33, 119, 7500.00, '2026-10-03 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (120, 26, 120, 14000.00, '2026-10-04 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (121, 40, 121, 10000.00, '2026-10-05 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (122, 36, 122, 7500.00, '2026-10-06 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (123, 47, 123, 14000.00, '2026-10-07 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (124, 41, 124, 10000.00, '2026-10-08 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (125, 48, 125, 7500.00, '2026-10-09 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (126, 29, 126, 14000.00, '2026-10-10 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (127, 44, 127, 10000.00, '2026-10-11 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (128, 38, 128, 7500.00, '2026-11-02 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (129, 27, 129, 14000.00, '2026-11-03 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (130, 46, 130, 10000.00, '2026-11-04 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (131, 31, 131, 7500.00, '2026-11-05 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (132, 28, 132, 14000.00, '2026-11-06 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (133, 34, 133, 10000.00, '2026-11-07 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (134, 35, 134, 7500.00, '2026-11-08 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (135, 30, 135, 14000.00, '2026-11-09 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (136, 45, 136, 10000.00, '2026-11-10 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (137, 42, 137, 7500.00, '2026-11-11 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (138, 50, 138, 14000.00, '2026-11-12 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (139, 49, 139, 10000.00, '2026-11-13 09:00:00', 'card', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (140, 32, 140, 7500.00, '2026-11-14 09:00:00', 'bank_transfer', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (141, 39, 141, 14000.00, '2026-11-15 09:00:00', 'cash', 'completed');
INSERT INTO public.payments OVERRIDING SYSTEM VALUE VALUES (142, 43, 142, 10000.00, '2026-11-16 09:00:00', 'card', 'completed');


--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 245, true);


--
-- Name: bookings_booking_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.bookings_booking_id_seq', 289, true);


--
-- Name: class_sessions_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.class_sessions_session_id_seq', 104, true);


--
-- Name: classes_class_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.classes_class_id_seq', 7, true);


--
-- Name: client_memberships_client_membership_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.client_memberships_client_membership_id_seq', 142, true);


--
-- Name: clients_client_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.clients_client_id_seq', 50, true);


--
-- Name: employees_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.employees_employee_id_seq', 15, true);


--
-- Name: expenses_expense_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.expenses_expense_id_seq', 59, true);


--
-- Name: instructors_instructor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.instructors_instructor_id_seq', 9, true);


--
-- Name: memberships_membership_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.memberships_membership_id_seq', 5, true);


--
-- Name: payments_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.payments_payment_id_seq', 142, true);


--
-- Name: rooms_room_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ekaterinapak
--

SELECT pg_catalog.setval('public.rooms_room_id_seq', 4, true);


--
-- PostgreSQL database dump complete
--

\unrestrict FbRGPo1mHgz9UdwZMwdxcsOJtdPyt7XYnxwtWcfJWjd0cyB3JSxMTVMLfHwcA0v

