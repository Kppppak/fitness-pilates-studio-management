from datetime import date, timedelta

import streamlit as st

import lookups
from db import select_all
from ui import TIME_COLUMNS, run_call, show_flash, show_routine, show_view

st.title("Bookings")
show_flash()

tab_book, tab_list = st.tabs(["Book a client", "All bookings"])

with tab_book:
    schedule = select_all("v_schedule")
    upcoming = schedule[
        (schedule["session_date"] >= date.today()) & (schedule["free_places"] > 0)
    ]
    if upcoming.empty:
        st.info("There are no upcoming sessions with free places.")
        st.page_link("views/schedule.py", label="Add sessions on the Schedule page", icon=":material/add:")
    else:
        sessions = lookups.session_labels(upcoming)
        clients = lookups.clients(active_only=True)

        session_id = st.selectbox("Session", list(sessions), format_func=sessions.get)
        client_id = st.selectbox(
            "Client", list(clients), format_func=clients.get, index=None, placeholder="Choose a client"
        )

        if client_id is not None:
            session_date = upcoming.loc[upcoming["session_id"] == session_id, "session_date"].iloc[0]
            valid = select_all("v_client_memberships")
            valid = valid[
                (valid["client_id"] == client_id)
                & (valid["status"] == "active")
                & (valid["start_date"] <= session_date)
                & (valid["end_date"] >= session_date)
            ]
            if valid.empty:
                st.warning(
                    f"The client has no membership valid on {session_date:%d %b %Y}. "
                    "Sell one on the Memberships page first."
                )
            else:
                st.caption(f"Memberships valid on {session_date:%d %b %Y}:")
                st.dataframe(
                    valid[["plan", "start_date", "end_date", "sessions_left"]], hide_index=True
                )

        if st.button("Book", type="primary", disabled=client_id is None):
            if run_call("book_session", client_id, session_id):
                st.rerun()
    show_routine("book_session")
    show_routine("valid_membership")
    show_routine("check_booking")

with tab_list:
    c1, c2, c3 = st.columns(3)
    status = c1.selectbox("Status", ["all", "confirmed", "completed", "cancelled"])
    date_from = c2.date_input("Sessions from", value=date.today() - timedelta(days=30))
    date_to = c3.date_input("Sessions to", value=date.today() + timedelta(days=60))

    df = select_all("v_bookings")
    df = df[(df["session_date"] >= date_from) & (df["session_date"] <= date_to)]
    if status != "all":
        df = df[df["booking_status"] == status]
    df = df.reset_index(drop=True)

    st.caption(f"{len(df)} bookings · select a confirmed future booking to cancel it")
    event = st.dataframe(
        df,
        hide_index=True,
        on_select="rerun",
        selection_mode="single-row",
        key="bookings_table",
        column_config={**TIME_COLUMNS, "booking_id": None, "client_id": None, "session_id": None},
    )
    show_view("v_bookings")

    selected = event.selection.rows
    if selected and selected[0] < len(df):
        row = df.iloc[selected[0]]
        can_cancel = row["booking_status"] == "confirmed" and row["session_date"] >= date.today()
        label = f"Cancel booking: {row['client']}, {row['class_name']} on {row['session_date']:%d %b}"
        if st.button(label, disabled=not can_cancel):
            if run_call("cancel_booking", int(row["booking_id"])):
                st.rerun()
        if not can_cancel:
            st.caption("Only confirmed bookings for sessions that have not happened yet can be cancelled.")
    show_routine("cancel_booking")
