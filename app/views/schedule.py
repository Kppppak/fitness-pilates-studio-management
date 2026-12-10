from datetime import date, time, timedelta

import streamlit as st

import lookups
from db import select_all
from ui import TIME_COLUMNS, run_call, show_flash, show_routine, show_view

st.title("Schedule")
show_flash()

c1, c2 = st.columns(2)
date_from = c1.date_input("From", value=date.today() - timedelta(days=14))
date_to = c2.date_input("To", value=date.today() + timedelta(days=30))

df = select_all("v_schedule")
df = df[(df["session_date"] >= date_from) & (df["session_date"] <= date_to)].reset_index(drop=True)
df["fill"] = (df["booked"] / df["capacity"] * 100).round() if not df.empty else []

st.caption(f"{len(df)} sessions · select a row to see who is booked")
event = st.dataframe(
    df,
    hide_index=True,
    on_select="rerun",
    selection_mode="single-row",
    key="sessions_table",
    column_config={
        **TIME_COLUMNS,
        "session_id": None,
        "fill": st.column_config.ProgressColumn("fill", min_value=0, max_value=100, format="%d%%"),
    },
)
show_view("v_schedule")

selected = event.selection.rows
if selected and selected[0] < len(df):
    row = df.iloc[selected[0]]
    st.subheader(f"{row['class_name']} · {row['session_date']:%a %d %b} {row['start_time']:%H:%M}")
    people = select_all("v_bookings")
    people = people[people["session_id"] == row["session_id"]]
    if people.empty:
        st.info("Nobody is booked yet.")
    else:
        st.dataframe(
            people[["client", "booking_status", "attendance_status", "booked_at"]], hide_index=True
        )

st.divider()
st.subheader("Add a session")

classes = lookups.classes()
instructors = lookups.instructors()
rooms = lookups.rooms()

c1, c2, c3 = st.columns(3)
class_id = c1.selectbox("Class", list(classes), format_func=classes.get)
instructor_id = c2.selectbox("Instructor", list(instructors), format_func=instructors.get)
room_id = c3.selectbox(
    "Room", list(rooms), format_func=lambda i: f"{rooms[i]['room_name']} (up to {rooms[i]['capacity']})"
)
session_date = c1.date_input("Date", value=date.today() + timedelta(days=1), key="new_session_date")
start_time = c2.time_input("Start", value=time(9, 0), step=timedelta(minutes=15))
end_time = c3.time_input("End", value=time(10, 0), step=timedelta(minutes=15))
capacity = c1.number_input(
    "Places", min_value=1, value=int(rooms[room_id]["capacity"]), key=f"capacity_{room_id}"
)

if st.button("Add session", type="primary"):
    if run_call("add_session", class_id, instructor_id, room_id, session_date,
                start_time, end_time, int(capacity)):
        st.rerun()
st.caption("The database checks the room size and that the room and the instructor are free "
           "(trigger trg_class_sessions_check, see SQL → Database objects).")
show_routine("add_session")
show_routine("check_class_session")
