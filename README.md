# Fitness and pilates studio management system
A database system for managing fitness and Pilates studio  daily operations. The system will help manage clients, employees, instructors, attendance, salaries, booking and payments.
Main features:
- Client management (regisrtations and profile)
- Employee managment (registration and management of instructors and employees)
- Class Management (group classes and individual training sessions)
- Schedule Management (managing instructors, rooms, and training schedules)
- Booking System (booking and cancellation of training sessions)
- Availability Checking (checking available places before booking)
- Attendance Tracking (recording client attendance)
- Payment Processing (recording and tracking payments)
- Training History (viewing clients previous training history)
- Salary management (employees and instructors salary payments history)
- Reports (generating reports about revenue, attendance, memberships, and class popularity) 

  Expected Outcome

The final result will be a functional relational database system that demonstrates how SQL and PostgreSQL can be used to support real business processes in a fitness and Pilates studio. The project will be presented through practical demonstrations using real database operations and connected data.


## Running locally

Requires Docker Desktop.

```
docker compose up -d
```

This starts two containers:

- **db**: PostgreSQL 17. On first start it runs the files in `database/` on an empty
  database, in this order: `schema.sql`, `sample_data.sql`, `views.sql`, `functions.sql`,
  `triggers.sql`. Connect with pgAdmin, DBeaver or any client:
  host `localhost`, port `5433`, database `fitness_studio`, user `studio`, password `studio_dev`
  (local development credentials only; the port is open to this computer only).
- **app**: the web interface at **http://localhost:8501**.

To rebuild the database from scratch after changing the SQL files:

```
docker compose down -v
docker compose up -d
```

### Historical data

`backup/historical_data.sql` is a data-only dump with more data (50 clients, 104 sessions,
289 bookings, payments and expenses for 2026). To start the database with it instead of
`sample_data.sql`, create a file named `.env` next to `docker-compose.yml` with this line:

```
DATA_FILE=./backup/historical_data.sql
```

and rebuild the database with the two commands above. Delete `.env` (and rebuild) to go back
to the sample data. The dump is loaded before the triggers are created, so the past bookings
and attendance in it are accepted; everything added afterwards through the interface is
checked by the triggers as usual.

After changing `requirements.txt` or `app/Dockerfile`, rebuild the app image with
`docker compose up -d --build`. Changes to the Python code in `app/` are picked up
automatically; refresh the page.

## Database objects

All the logic of the studio lives in the database, in plain SQL files. They can be run and
tested in pgAdmin or psql without the web interface, in the order listed:

| File | What it contains |
|---|---|
| `database/schema.sql` | 12 tables with primary keys, foreign keys and `CHECK` constraints |
| `database/sample_data.sql` | Sample data |
| `database/constraints.sql` | Queries that list the primary keys, foreign keys and unique constraints (read only; runs on the SQL queries page) |
| `backup/historical_data.sql` | A larger data set, used instead of `sample_data.sql` when chosen (see *Historical data*) |
| `database/views.sql` | 15 views (`CREATE VIEW`): saved queries for every page and report, e.g. `v_schedule`, `v_revenue_by_month` |
| `database/functions.sql` | Functions and procedures in PL/pgSQL for every change, e.g. `book_session`, `sell_membership`, `cancel_booking` |
| `database/triggers.sql` | 4 triggers: rules the database enforces on every insert, wherever it comes from |

Examples:

```sql
SELECT * FROM v_schedule WHERE free_places > 0;    -- view
SELECT * FROM client_history(1);                    -- function that returns a table
CALL sell_membership(1, 2, CURRENT_DATE, 'card');   -- procedure: membership + payment in one transaction
CALL book_session(1, 11);                           -- procedure: checks, booking, one session taken off
```

A procedure runs as one transaction. When a rule is broken it stops with `RAISE EXCEPTION`
and nothing is saved; on success it reports what it did with `RAISE NOTICE`
(pgAdmin shows it on the Messages tab).

Booking rules:

- the session has not taken place yet and has a free place (trigger `trg_bookings_check`;
  it locks the session row, so two bookings cannot take the last place at once);
- the client is active and not already booked into it (procedure `book_session`);
- the client has a membership valid on the session date with sessions left
  (function `valid_membership`: an unlimited plan first, otherwise the one that ends soonest);
- one session is taken off a limited membership and given back if the booking is cancelled
  (procedures `book_session`, `cancel_booking`).

Class sessions: the room must be big enough and the room and the instructor free at that time
(trigger `trg_class_sessions_check`). Attendance can be recorded only on or after the session
date, and recording it marks the booking `completed` (triggers `trg_attendance_check`,
`trg_attendance_complete`).

## Web interface

A [Streamlit](https://streamlit.io) app in `app/`, opened at http://localhost:8501.
It has no business logic of its own: pages read the views, buttons `CALL` the procedures, and
errors and messages come from `RAISE EXCEPTION` / `RAISE NOTICE` in the database.

| Page | Reads | Calls |
|---|---|---|
| Dashboard | `v_dashboard`, `v_schedule`, `v_memberships_ending`, `v_bookings` | |
| Schedule | `v_schedule`, `v_bookings` | `add_session` |
| Bookings | `v_schedule`, `v_client_memberships`, `v_bookings` | `book_session`, `cancel_booking` |
| Attendance | `v_schedule`, `v_bookings` | `record_attendance` |
| Clients | `v_clients`, `v_client_memberships`, `v_payments`, `client_history()` | `add_client`, `update_client` |
| Memberships | `v_plans`, `v_client_memberships` | `sell_membership`, `expire_memberships`, `add_plan` |
| Staff | `v_employees`, `v_instructors` | `add_employee` |
| Payments & expenses | `v_dashboard`, `v_payments`, `expenses` | `add_expense` |
| Reports | `v_revenue_by_month`, `v_revenue_by_plan`, `v_revenue_by_method`, `v_class_popularity`, `v_attendance_by_class`, `v_instructors` | |
| Database objects | the PostgreSQL catalog: all views, functions, procedures, triggers and tables | |
| SQL queries | runs every file in `queries/` and `database/constraints.sql`; a read-only SQL console | |
| Documentation | `docs/database_documentation.md` | |

Every page shows the definition of the views and procedures it uses, read from the database.
The **Database objects** page lists whatever exists in the database, so a view or procedure
created in pgAdmin appears there without changing the Python code.

To change what a page shows, change its view in `database/views.sql` (or run
`CREATE OR REPLACE VIEW` in pgAdmin). Pages that show a whole view pick up its new columns
automatically.

The look (colors, font, rounded corners) is set in `.streamlit/config.toml`; after changing it,
restart the app container: `docker compose restart app`.

Code layout: `app/app.py` (navigation), `app/views/` (one file per page), `app/db.py`
(reads views, calls procedures), `app/lookups.py` (options for select boxes).

Course: Database
Project: Fitness and Pilates Studio Management System
Student: Ekaterina Pak
