import re
from pathlib import Path

import psycopg
import streamlit as st
from psycopg.rows import tuple_row

from db import connect, to_frame

st.title("SQL queries")

ROOT = Path(__file__).resolve().parents[2]
# Every file in queries/, plus the scripts in database/ that only read (SELECT),
# so they are safe to run again and again from the interface.
READ_ONLY_DATABASE_FILES = ["constraints.sql"]


def split_statements(text: str) -> list[tuple[str, str]]:
    """Split a .sql file into (title, statement) pairs; the title comes from the comment above."""
    result = []
    for chunk in text.split(";"):
        lines = chunk.strip().splitlines()
        comments = [l.strip().lstrip("-").strip() for l in lines if l.strip().startswith("--")]
        code = "\n".join(l for l in lines if not l.strip().startswith("--")).strip()
        if not code:
            continue
        numbered = [c for c in comments if re.match(r"\d+\.", c)]
        title = numbered[-1] if numbered else ""
        result.append((title, code))
    return result


def run_statement(cur, sql):
    try:
        cur.execute(sql)
    except psycopg.Error as exc:
        st.error(str(exc).strip())
        return
    if cur.description:
        df = to_frame(cur)
        st.dataframe(df, hide_index=True)
        st.caption(f"{len(df)} rows")
    else:
        st.caption(cur.statusmessage)


tab_files, tab_console = st.tabs(["Project queries", "SQL console"])

with tab_files:
    files = sorted((ROOT / "queries").glob("*.sql")) + [
        f for name in READ_ONLY_DATABASE_FILES if (f := ROOT / "database" / name).exists()
    ]
    chosen = st.selectbox(
        "File", files, format_func=lambda p: p.relative_to(ROOT).as_posix()
    )
    statements = split_statements(chosen.read_text(encoding="utf-8"))
    st.caption(f"{len(statements)} statements, run one after another on one connection")

    with connect() as conn:
        cur = conn.cursor(row_factory=tuple_row)
        for title, sql in statements:
            with st.container(border=True):
                if title:
                    st.markdown(f"**{title}**")
                st.code(sql, language="sql")
                run_statement(cur, sql)

with tab_console:
    st.caption(
        "Runs one statement in a read-only transaction that is always rolled back, "
        "so nothing in the database can change. Time limit: 5 seconds."
    )
    sql = st.text_area(
        "SQL", height=180,
        value="SELECT class_type, COUNT(*) AS classes\nFROM classes\nGROUP BY class_type;",
    )
    if st.button("Run", type="primary"):
        statement = sql.strip().rstrip(";").strip()
        if not statement:
            st.warning("Enter a query.")
        elif ";" in statement:
            st.warning("Run one statement at a time.")
        else:
            with connect() as conn:
                try:
                    with conn.transaction(force_rollback=True):
                        conn.execute("SET TRANSACTION READ ONLY")
                        conn.execute("SET LOCAL statement_timeout = '5s'")
                        run_statement(conn.cursor(row_factory=tuple_row), statement)
                except psycopg.Error as exc:
                    st.error(str(exc).strip())
