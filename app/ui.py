"""Small UI helpers shared by all pages."""
import streamlit as st

import db

TIME_COLUMNS = {
    "start_time": st.column_config.TimeColumn("start_time", format="HH:mm"),
    "end_time": st.column_config.TimeColumn("end_time", format="HH:mm"),
}


def show_view(view: str) -> None:
    """Show the definition of a view, as it is stored in the database."""
    with st.expander(f"View {view}", icon=":material/table_view:"):
        st.code(db.view_definition(view), language="sql")


def show_routine(name: str) -> None:
    """Show the source of a procedure or function, as it is stored in the database."""
    with st.expander(f"Procedure {name}", icon=":material/code:"):
        st.code(db.routine_definition(name), language="sql")


def run_call(procedure: str, *args) -> bool:
    """CALL a procedure; on success remember its notices for the next rerun, on error show it."""
    try:
        notices = db.call(procedure, *args)
    except db.DatabaseError as exc:
        st.error(str(exc))
        return False
    flash(" ".join(notices) or "Done.")
    return True


def flash(message: str, kind: str = "success") -> None:
    """Remember a message to show after st.rerun()."""
    st.session_state["_flash"] = (kind, message)


def show_flash() -> None:
    item = st.session_state.pop("_flash", None)
    if item:
        kind, message = item
        getattr(st, kind)(message)


def form_key(name: str) -> str:
    """A form key that changes after reset_form(), which clears the form's fields."""
    return f"{name}_{st.session_state.get(f'_form_{name}', 0)}"


def reset_form(name: str) -> None:
    st.session_state[f"_form_{name}"] = st.session_state.get(f"_form_{name}", 0) + 1


def money(value) -> str:
    return f"{value or 0:,.0f}"


def compact(value) -> str:
    """1105500 -> 1.11M, 39500 -> 39.5K: short enough for a metric card."""
    v = float(value or 0)
    for threshold, unit, suffix in ((999_500, 1e6, "M"), (999.5, 1e3, "K")):
        if abs(v) >= threshold:
            return f"{v / unit:.2f}".rstrip("0").rstrip(".") + suffix
    return f"{v:,.0f}"
