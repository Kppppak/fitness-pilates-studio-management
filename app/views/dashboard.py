from datetime import date, timedelta

import streamlit as st

from db import select_all
from ui import TIME_COLUMNS, compact, show_view

st.title("Fitness & Pilates Studio")
st.caption(f"Overview for {date.today():%A, %d %B %Y}")

kpi = select_all("v_dashboard").iloc[0]
c1, c2, c3, c4, c5 = st.columns(5)
c1.metric("Active clients", int(kpi["active_clients"]), border=True)
c2.metric("Valid memberships", int(kpi["valid_memberships"]), border=True)
c3.metric("Sessions, 7 days", int(kpi["sessions_next_7_days"]), border=True)
c4.metric("Revenue (all time)", compact(kpi["revenue"]), border=True)
c5.metric("Profit (all time)", compact(kpi["profit"]), border=True)
show_view("v_dashboard")

left, right = st.columns([3, 2])

with left:
    st.subheader("Upcoming sessions")
    schedule = select_all("v_schedule")
    upcoming = schedule[
        (schedule["session_date"] >= date.today())
        & (schedule["session_date"] <= date.today() + timedelta(days=6))
    ]
    if upcoming.empty:
        st.info("No sessions in the next 7 days.")
        st.page_link("views/schedule.py", label="Add sessions on the Schedule page", icon=":material/add:")
    else:
        st.dataframe(
            upcoming.drop(columns=["session_id", "class_type"]),
            hide_index=True,
            column_config=TIME_COLUMNS,
        )
    show_view("v_schedule")

with right:
    st.subheader("Memberships ending within 7 days")
    ending = select_all("v_memberships_ending")
    if ending.empty:
        st.info("None.")
    else:
        st.dataframe(ending, hide_index=True)
    show_view("v_memberships_ending")

st.subheader("Latest bookings")
latest = select_all("v_bookings").sort_values("booked_at", ascending=False).head(10)
st.dataframe(
    latest[["booked_at", "client", "class_name", "session_date", "start_time", "booking_status"]],
    hide_index=True,
    column_config=TIME_COLUMNS,
)
show_view("v_bookings")
