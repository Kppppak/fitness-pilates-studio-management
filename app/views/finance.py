from datetime import date

import streamlit as st

from db import select_all
from ui import form_key, money, reset_form, run_call, show_flash, show_routine, show_view

st.title("Payments & expenses")
show_flash()

totals = select_all("v_dashboard").iloc[0]
c1, c2, c3 = st.columns(3)
c1.metric("Revenue", money(totals["revenue"]))
c2.metric("Expenses", money(totals["expenses"]))
c3.metric("Profit", money(totals["profit"]))

tab_pay, tab_exp = st.tabs(["Payments", "Expenses"])

with tab_pay:
    c1, c2 = st.columns(2)
    method = c1.selectbox("Method", ["all", "card", "cash", "bank_transfer"])
    status = c2.selectbox("Status", ["all", "completed", "pending", "failed", "refunded"])
    df = select_all("v_payments")
    if method != "all":
        df = df[df["payment_method"] == method]
    if status != "all":
        df = df[df["payment_status"] == status]
    st.dataframe(df.drop(columns=["client_id"]), hide_index=True)
    st.caption(f"{len(df)} payments · {money(df['amount'].sum())} in total. "
               "Payments are created when a membership is sold on the Memberships page.")
    show_view("v_payments")

with tab_exp:
    expenses = select_all("expenses").sort_values("expense_date", ascending=False)
    st.dataframe(expenses.drop(columns=["expense_id"]), hide_index=True)

    st.subheader("Add an expense")
    categories = sorted(expenses["category"].unique())
    with st.form(form_key("add_expense")):
        c1, c2 = st.columns(2)
        name = c1.text_input("Name *", placeholder="e.g. Rent")
        category = c2.selectbox("Category", categories, accept_new_options=True)
        amount = c1.number_input("Amount *", min_value=0.0, step=500.0)
        expense_date = c2.date_input("Date", value=date.today())
        description = st.text_input("Description")
        submitted = st.form_submit_button("Add expense", type="primary")
    if submitted:
        if not name.strip() or not category or amount <= 0:
            st.error("Enter a name, a category and an amount above zero.")
        elif run_call("add_expense", name.strip(), category, amount, expense_date, description.strip()):
            reset_form("add_expense")
            st.rerun()
    show_routine("add_expense")
