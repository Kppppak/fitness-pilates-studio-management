import streamlit as st

from db import select_all
from ui import show_view

st.title("Reports")
st.caption("Every chart reads one view from database/views.sql.")

st.header("Revenue and expenses by month")
monthly = select_all("v_revenue_by_month")
st.bar_chart(monthly, x="month", y=["revenue", "expenses"], stack=False)
st.dataframe(monthly, hide_index=True)
show_view("v_revenue_by_month")

c1, c2 = st.columns(2)
with c1:
    st.subheader("Revenue by plan")
    st.bar_chart(select_all("v_revenue_by_plan"), x="plan", y="revenue", horizontal=True)
    show_view("v_revenue_by_plan")
with c2:
    st.subheader("Revenue by payment method")
    st.bar_chart(select_all("v_revenue_by_method"), x="payment_method", y="revenue", horizontal=True)
    show_view("v_revenue_by_method")

st.header("Class popularity")
popularity = select_all("v_class_popularity")
st.bar_chart(popularity, x="class_name", y="bookings", horizontal=True)
st.dataframe(
    popularity,
    hide_index=True,
    column_config={
        "fill_rate_pct": st.column_config.ProgressColumn(
            "fill rate", min_value=0, max_value=100, format="%.1f%%"
        )
    },
)
show_view("v_class_popularity")

st.header("Attendance")
attendance = select_all("v_attendance_by_class")
if attendance.empty:
    st.info("No attendance recorded yet. Mark it on the Attendance page.")
else:
    st.bar_chart(attendance, x="class_name", y=["present", "absent"], horizontal=True)
    st.dataframe(attendance, hide_index=True)
show_view("v_attendance_by_class")

st.header("Instructor workload")
workload = select_all("v_instructors")
st.bar_chart(workload, x="instructor", y="sessions", horizontal=True)
st.dataframe(workload.drop(columns=["instructor_id"]), hide_index=True)
show_view("v_instructors")
