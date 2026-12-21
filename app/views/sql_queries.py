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


tab_files, tab_console, tab_injection = st.tabs(["Project queries", "SQL console", "SQL Injection Demo"])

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


with tab_injection:
    st.subheader("SQL Injection: уязвимый и защищённый запрос")
    st.warning(
        "Учебная демонстрация на вымышленных пользователях. "
        "Реальные таблицы и данные студии не используются."
    )

    st.markdown(
        "Попробуй ввести в поле Username: "
        "`' OR '1'='1' --`"
    )

    username = st.text_input(
        "Username",
        value="' OR '1'='1' --",
        key="injection_username",
    )
    password = st.text_input(
        "Password",
        value="anything",
        type="password",
        key="injection_password",
    )

    if st.button("Compare queries", type="primary", key="run_injection_demo"):
        vulnerable_sql = f"""
        SELECT username
        FROM (VALUES ('admin', 'demo123'), ('member', 'pilates1'))
             AS demo_users(username, password)
        WHERE username = '{username}' AND password = '{password}'
        """

        safe_sql = """
        SELECT username
        FROM (VALUES ('admin', 'demo123'), ('member', 'pilates1'))
             AS demo_users(username, password)
        WHERE username = %s AND password = %s
        """

        try:
            with connect() as conn:
                with conn.transaction(force_rollback=True):
                    conn.execute("SET TRANSACTION READ ONLY")

                    vulnerable_rows = conn.execute(vulnerable_sql).fetchall()
                    safe_rows = conn.execute(
                        safe_sql, (username, password)
                    ).fetchall()

            st.markdown("#### 1. Vulnerable query")
            st.code(vulnerable_sql, language="sql")

            if vulnerable_rows:
                st.error(
                    f"Vulnerability demonstrated: query returned "
                    f"{len(vulnerable_rows)} user(s) without valid credentials."
                )
                st.dataframe(vulnerable_rows, hide_index=True)
            else:
                st.info("No users returned.")

            st.markdown("#### 2. Protected query")
            st.code(
                'conn.execute(sql, (username, password))',
                language="python",
            )

            if safe_rows:
                st.success("A matching demo user was found.")
                st.dataframe(safe_rows, hide_index=True)
            else:
                st.success(
                    "Access denied: the input was treated as ordinary text."
                )

            st.caption(
                "The vulnerable query is intentionally unsafe for this isolated "
                "demonstration. The protected query uses parameterized SQL."
            )

        except psycopg.Error as exc:
            st.error(f"Database error: {str(exc).strip()}")
