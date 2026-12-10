import streamlit as st

from db import select_all
from ui import form_key, reset_form, run_call, show_flash, show_routine, show_view

st.title("Staff")
show_flash()

tab_emp, tab_inst, tab_add = st.tabs(["Employees", "Instructors", "Add employee"])

with tab_emp:
    df = select_all("v_employees")
    st.dataframe(df, hide_index=True)
    st.caption(f"{len(df)} employees · monthly payroll {df['salary'].sum():,.0f}")
    show_view("v_employees")

with tab_inst:
    st.dataframe(select_all("v_instructors").drop(columns=["instructor_id"]), hide_index=True)
    show_view("v_instructors")

with tab_add:
    with st.form(form_key("add_employee")):
        c1, c2 = st.columns(2)
        first_name = c1.text_input("First name *")
        last_name = c2.text_input("Last name *")
        email = c1.text_input("Email *")
        phone = c2.text_input("Phone")
        position = c1.text_input("Position *", placeholder="e.g. Pilates Instructor")
        salary = c2.number_input("Monthly salary", min_value=0.0, step=1000.0)
        st.markdown("**Instructor details** (only if this person teaches classes)")
        c1, c2 = st.columns(2)
        specialization = c1.text_input("Specialization", placeholder="e.g. Mat Pilates; empty = not an instructor")
        years = c2.number_input("Experience, years", min_value=0, value=0)
        submitted = st.form_submit_button("Add employee", type="primary")

    if submitted:
        if not (first_name.strip() and last_name.strip() and "@" in email and position.strip()):
            st.error("First name, last name, a valid email and position are required.")
        elif run_call("add_employee", first_name.strip(), last_name.strip(), email.strip(),
                      phone.strip(), position.strip(), salary, specialization.strip(), int(years)):
            reset_form("add_employee")
            st.rerun()
    show_routine("add_employee")
