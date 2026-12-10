from datetime import date, timedelta

import streamlit as st

import db
import lookups
from db import select_all
from ui import flash, show_flash, show_routine, show_view

st.title("Attendance")
show_flash()

schedule = select_all("v_schedule")
past = schedule[
    (schedule["session_date"] <= date.today())
    & (schedule["session_date"] >= date.today() - timedelta(days=60))
].iloc[::-1]  # most recent first
if past.empty:
    st.info("No sessions in the last 60 days.")
    st.stop()

sessions = lookups.session_labels(past)
session_id = st.selectbox("Session", list(sessions), format_func=sessions.get)

roster = select_all("v_bookings")
roster = roster[(roster["session_id"] == session_id) & (roster["booking_status"] != "cancelled")]
roster = roster[["booking_id", "client", "booking_status", "attendance_status"]].reset_index(drop=True)

if roster.empty:
    st.info("Nobody was booked into this session.")
else:
    # Pre-tick everyone who has not been marked absent
    roster["present"] = roster["attendance_status"].fillna("present") == "present"
    st.caption("Tick who came, untick who did not, then save.")
    edited = st.data_editor(
        roster,
        hide_index=True,
        key=f"attendance_{session_id}",
        column_config={
            "booking_id": None,
            "present": st.column_config.CheckboxColumn("present"),
        },
        disabled=["client", "booking_status", "attendance_status"],
    )
    c1, c2 = st.columns([1, 3])
    if c1.button("Save attendance", type="primary"):
        calls = [
            (int(r["booking_id"]), "present" if r["present"] else "absent")
            for r in edited.to_dict("records")
        ]
        try:
            # All CALLs run in one transaction: either every mark is saved or none
            db.call_many("record_attendance", calls)
            present = sum(1 for _, s in calls if s == "present")
            flash(f"Attendance saved: {present} present, {len(calls) - present} absent.")
            st.rerun()
        except db.DatabaseError as exc:
            st.error(str(exc))
    c2.caption(f"{int(edited['present'].sum())} of {len(edited)} present")

show_view("v_bookings")
show_routine("record_attendance")
show_routine("check_attendance")
show_routine("complete_booking")
