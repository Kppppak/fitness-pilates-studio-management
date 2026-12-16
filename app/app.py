"""Fitness & Pilates Studio — web interface.

Run from the repository root:  streamlit run app/app.py
"""
import streamlit as st

from db import check_connection

st.set_page_config(page_title="Fitness & Pilates Studio", page_icon="🧘", layout="wide")

error = check_connection()
if error:
    st.error("Cannot connect to the database. Start it from the repository folder:")
    st.code("docker compose up -d", language="bash")
    st.caption(error)
    st.stop()

pages = {
    "Studio": [
        st.Page("views/dashboard.py", title="Dashboard", icon=":material/dashboard:", default=True),
        st.Page("views/schedule.py", title="Schedule", icon=":material/calendar_month:"),
        st.Page("views/bookings.py", title="Bookings", icon=":material/event_available:"),
        st.Page("views/attendance.py", title="Attendance", icon=":material/fact_check:"),
    ],
    "People": [
        st.Page("views/clients.py", title="Clients", icon=":material/group:"),
        st.Page("views/memberships.py", title="Memberships", icon=":material/card_membership:"),
        st.Page("views/staff.py", title="Staff", icon=":material/badge:"),
    ],
    "Money": [
        st.Page("views/finance.py", title="Payments & expenses", icon=":material/payments:"),
        st.Page("views/reports.py", title="Reports", icon=":material/bar_chart:"),
    ],
    "SQL": [
        st.Page("views/database_objects.py", title="Database objects", icon=":material/database:"),
        st.Page("views/sql_queries.py", title="SQL queries", icon=":material/terminal:"),
        st.Page("views/documentation.py", title="Documentation", icon=":material/description:"),
    ],
}

st.navigation(pages).run()
