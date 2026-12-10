from datetime import date

import streamlit as st

from db import select_all, select_function
from ui import (TIME_COLUMNS, form_key, reset_form, run_call, show_flash, show_routine,
                show_view)

st.title("Clients")
show_flash()


def render_profile(client: dict) -> None:
    client_id = int(client["client_id"])
    st.divider()
    st.subheader(client["client"])
    st.caption(
        f"Client #{client_id} · registered {client['registration_date']:%d %b %Y} · "
        f"status **{client['status']}**"
    )

    t_memb, t_hist, t_pay, t_edit = st.tabs(
        ["Memberships", "Training history", "Payments", "Edit details"]
    )

    with t_memb:
        df = select_all("v_client_memberships")
        df = df[df["client_id"] == client_id].drop(columns=["client_membership_id", "client_id", "client"])
        if df.empty:
            st.info("No memberships yet.")
        else:
            st.dataframe(df, hide_index=True)
        show_view("v_client_memberships")

    with t_hist:
        df = select_function("client_history", client_id)
        if df.empty:
            st.info("No bookings yet.")
        else:
            st.dataframe(df, hide_index=True, column_config=TIME_COLUMNS)
        show_routine("client_history")

    with t_pay:
        df = select_all("v_payments")
        df = df[df["client_id"] == client_id].drop(columns=["payment_id", "client_id", "client"])
        if df.empty:
            st.info("No payments yet.")
        else:
            st.dataframe(df, hide_index=True)
            paid = df.loc[df["payment_status"] == "completed", "amount"].sum()
            st.caption(f"Total paid: {paid:,.0f}")
        show_view("v_payments")

    with t_edit:
        with st.form(f"edit_client_{client_id}"):
            email = st.text_input("Email", client["email"])
            phone = st.text_input("Phone", client["phone"] or "")
            status = st.radio(
                "Status", ["active", "inactive"],
                index=0 if client["status"] == "active" else 1, horizontal=True,
            )
            if st.form_submit_button("Save changes", type="primary"):
                if run_call("update_client", client_id, email.strip(), phone.strip(), status):
                    st.rerun()
        show_routine("update_client")


tab_list, tab_add = st.tabs(["All clients", "Add client"])

with tab_list:
    c1, c2 = st.columns([3, 1])
    search = c1.text_input("Search by name, email or phone", placeholder="e.g. Emma").strip().lower()
    status = c2.selectbox("Status", ["all", "active", "inactive"])

    df = select_all("v_clients")
    if search:
        text = (df["client"] + " " + df["email"] + " " + df["phone"].fillna("")).str.lower()
        df = df[text.str.contains(search, regex=False)]
    if status != "all":
        df = df[df["status"] == status]
    df = df.reset_index(drop=True)

    st.caption(f"{len(df)} clients · select a row to open the client's profile")
    event = st.dataframe(
        df.drop(columns=["first_name", "last_name"]),
        hide_index=True,
        on_select="rerun",
        selection_mode="single-row",
        key="clients_table",
    )
    show_view("v_clients")

    selected = event.selection.rows
    if selected and selected[0] < len(df):
        render_profile(df.iloc[selected[0]].to_dict())

with tab_add:
    with st.form(form_key("add_client")):
        c1, c2 = st.columns(2)
        first_name = c1.text_input("First name *")
        last_name = c2.text_input("Last name *")
        email = c1.text_input("Email *")
        phone = c2.text_input("Phone", placeholder="+996...")
        dob = c1.date_input(
            "Date of birth", value=None, min_value=date(1920, 1, 1), max_value=date.today()
        )
        submitted = st.form_submit_button("Add client", type="primary")

    if submitted:
        if not (first_name.strip() and last_name.strip() and "@" in email):
            st.error("First name, last name and a valid email are required.")
        elif run_call("add_client", first_name.strip(), last_name.strip(), email.strip(),
                      phone.strip(), dob):
            reset_form("add_client")
            st.rerun()
    show_routine("add_client")
