"""Everything defined in the database, read from the PostgreSQL catalog.

A view, procedure or trigger created in pgAdmin or psql appears here
without changing this code.
"""
import streamlit as st

import db

st.title("Database objects")
st.caption(
    "Read live from the PostgreSQL catalog. Create a view, function or trigger in pgAdmin "
    "or psql and it appears here after a page refresh."
)

tab_views, tab_routines, tab_triggers, tab_tables = st.tabs(
    ["Views", "Procedures & functions", "Triggers", "Tables"]
)

with tab_views:
    views = db.list_views()
    st.caption(f"{len(views)} views")
    st.dataframe(views, hide_index=True)
    name = st.selectbox("Open a view", views["view"], index=None, placeholder="Choose a view")
    if name:
        st.code(db.view_definition(name), language="sql")
        try:
            data = db.select_all(name)
            st.dataframe(data, hide_index=True)
            st.caption(f"{len(data)} rows")
        except db.DatabaseError as exc:
            st.error(str(exc))

with tab_routines:
    routines = db.list_routines()
    regular = routines[~routines["is_trigger_function"]]
    st.caption(f"{len(regular)} procedures and functions (+ {len(routines) - len(regular)} trigger functions)")
    st.dataframe(
        routines.drop(columns=["oid"]),
        hide_index=True,
        column_config={"is_trigger_function": "trigger function"},
    )
    name = st.selectbox("Open", routines["name"], index=None, placeholder="Choose a procedure or function")
    if name:
        st.code(db.routine_definition(name), language="sql")

with tab_triggers:
    triggers = db.list_triggers()
    st.caption(f"{len(triggers)} triggers")
    st.dataframe(triggers.drop(columns=["definition"]), hide_index=True)
    name = st.selectbox("Open a trigger", triggers["trigger"], index=None, placeholder="Choose a trigger")
    if name:
        row = triggers[triggers["trigger"] == name].iloc[0]
        st.code(row["definition"] + ";", language="sql")
        st.caption(f"It runs function {row['function']}():")
        st.code(db.routine_definition(row["function"]), language="sql")

with tab_tables:
    tables = db.list_tables()
    st.dataframe(tables, hide_index=True)
    name = st.selectbox("Open a table", tables["table"], index=None, placeholder="Choose a table")
    if name:
        st.markdown("**Columns**")
        st.dataframe(db.table_columns(name), hide_index=True)
        st.markdown("**Keys and checks**")
        st.dataframe(db.table_constraints(name), hide_index=True)
        st.markdown("**Rows**")
        st.dataframe(db.select_all(name), hide_index=True)
