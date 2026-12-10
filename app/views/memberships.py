from datetime import date, timedelta

import streamlit as st

import lookups
from db import select_all
from ui import (form_key, money, reset_form, run_call, show_flash, show_routine, show_view)

st.title("Memberships")
show_flash()

tab_sell, tab_list, tab_plans = st.tabs(["Sell a membership", "Client memberships", "Plans"])

with tab_sell:
    clients = lookups.clients(active_only=True)
    plans = lookups.plans()

    c1, c2 = st.columns(2)
    client_id = c1.selectbox("Client", list(clients), format_func=clients.get, index=None,
                             placeholder="Choose a client")
    plan_id = c2.selectbox(
        "Plan",
        list(plans),
        format_func=lambda i: f"{plans[i]['plan']} — {money(plans[i]['price'])} · "
        f"{plans[i]['session_limit'] or 'unlimited'} sessions / {plans[i]['duration_days']} days",
    )
    start_date = c1.date_input("Start date", value=date.today())
    method = c2.selectbox("Payment method", ["card", "cash", "bank_transfer"])

    plan = plans[plan_id]
    end_date = start_date + timedelta(days=int(plan["duration_days"]) - 1)
    st.info(
        f"**{plan['plan']}**: valid {start_date:%d %b %Y} – {end_date:%d %b %Y}, "
        f"{plan['session_limit'] or 'unlimited'} sessions. Payment: **{money(plan['price'])}** by {method}."
    )

    if client_id is not None:
        current = select_all("v_client_memberships")
        current = current[
            (current["client_id"] == client_id)
            & (current["status"] == "active")
            & (current["end_date"] >= date.today())
        ]
        if not current.empty:
            st.caption("The client already has these memberships:")
            st.dataframe(
                current[["plan", "start_date", "end_date", "sessions_left"]], hide_index=True
            )

    if st.button("Sell membership", type="primary", disabled=client_id is None):
        if run_call("sell_membership", client_id, plan_id, start_date, method):
            st.rerun()
    show_routine("sell_membership")

with tab_list:
    status = st.selectbox("Status", ["all", "active", "expired", "cancelled"])
    df = select_all("v_client_memberships")
    outdated = int(((df["status"] == "active") & (df["end_date"] < date.today())).sum())
    if status != "all":
        df = df[df["status"] == status]
    st.dataframe(df.drop(columns=["client_id"]), hide_index=True)
    show_view("v_client_memberships")

    if outdated:
        st.warning(f"{outdated} memberships are still marked active although their end date has passed.")
        if st.button("Mark them as expired"):
            if run_call("expire_memberships"):
                st.rerun()
        show_routine("expire_memberships")

with tab_plans:
    st.dataframe(select_all("v_plans").drop(columns=["membership_id"]), hide_index=True)
    show_view("v_plans")

    st.subheader("Add a plan")
    with st.form(form_key("add_plan")):
        c1, c2 = st.columns(2)
        name = c1.text_input("Name *")
        price = c2.number_input("Price *", min_value=0.0, step=500.0)
        duration = c1.number_input("Duration, days *", min_value=1, value=30)
        limit = c2.number_input("Session limit (0 = unlimited)", min_value=0, value=8)
        description = st.text_input("Description")
        submitted = st.form_submit_button("Add plan", type="primary")
    if submitted:
        if not name.strip():
            st.error("Enter a name.")
        elif run_call("add_plan", name.strip(), int(duration), int(limit) or None, price,
                      description.strip()):
            reset_form("add_plan")
            st.rerun()
    show_routine("add_plan")
