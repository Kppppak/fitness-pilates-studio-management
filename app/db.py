"""Connection to PostgreSQL.

The interface keeps no business logic of its own. It reads views
(database/views.sql), calls functions and procedures (database/functions.sql),
and the database enforces its rules with triggers (database/triggers.sql).
"""
import os
from contextlib import contextmanager
from decimal import Decimal

import pandas as pd
import psycopg
from psycopg import sql
from psycopg.rows import dict_row, tuple_row
from psycopg.types.numeric import FloatLoader

# Matches docker-compose.yml. Override with the DATABASE_URL environment variable.
DATABASE_URL = os.environ.get(
    "DATABASE_URL", "postgresql://studio:studio_dev@localhost:5432/fitness_studio"
)

# Read NUMERIC columns (prices, salaries, amounts) as float so pandas and charts can use them.
psycopg.adapters.register_loader("numeric", FloatLoader)


class DatabaseError(Exception):
    """An error raised by the database, e.g. RAISE EXCEPTION in a procedure or trigger."""


@contextmanager
def connect():
    with psycopg.connect(
        DATABASE_URL, row_factory=dict_row, autocommit=True, connect_timeout=5
    ) as conn:
        yield conn


def to_frame(cursor) -> pd.DataFrame:
    """Turn the rows of an executed tuple-row cursor into a DataFrame with unique column names."""
    columns, seen = [], {}
    for col in cursor.description:
        name = col.name
        if name in seen:
            seen[name] += 1
            name = f"{name}_{seen[name]}"
        else:
            seen[name] = 0
        columns.append(name)
    return pd.DataFrame(cursor.fetchall(), columns=columns)


def _value(v):
    """Convert values from pandas/widgets to types PostgreSQL matches to procedure parameters."""
    if hasattr(v, "item"):  # numpy number -> Python number
        v = v.item()
    if isinstance(v, float):  # float8 does not cast to NUMERIC implicitly; Decimal does
        v = Decimal(str(v))
    return v


def _run(statement, args=()) -> pd.DataFrame:
    try:
        with connect() as conn:
            cur = conn.cursor(row_factory=tuple_row)
            cur.execute(statement, [_value(a) for a in args])
            return to_frame(cur)
    except psycopg.Error as exc:
        raise DatabaseError(exc.diag.message_primary or str(exc)) from None


def select_all(relation: str) -> pd.DataFrame:
    """SELECT * FROM a view or table."""
    return _run(sql.SQL("SELECT * FROM {}").format(sql.Identifier(relation)))


def select_function(function: str, *args) -> pd.DataFrame:
    """SELECT * FROM a set-returning function, e.g. client_history(5)."""
    placeholders = sql.SQL(", ").join(sql.Placeholder() * len(args))
    return _run(
        sql.SQL("SELECT * FROM {}({})").format(sql.Identifier(function), placeholders), args
    )


def call(procedure: str, *args) -> list[str]:
    """CALL a procedure. Returns its RAISE NOTICE messages; RAISE EXCEPTION becomes DatabaseError."""
    return call_many(procedure, [args])


def call_many(procedure: str, arg_lists) -> list[str]:
    """CALL a procedure several times in one transaction: all calls succeed or none is saved."""
    notices = []
    try:
        with connect() as conn:
            conn.add_notice_handler(lambda d: notices.append(d.message_primary))
            with conn.transaction():
                for args in arg_lists:
                    placeholders = sql.SQL(", ").join(sql.Placeholder() * len(args))
                    conn.execute(
                        sql.SQL("CALL {}({})").format(sql.Identifier(procedure), placeholders),
                        [_value(a) for a in args],
                    )
    except psycopg.Error as exc:
        raise DatabaseError(exc.diag.message_primary or str(exc)) from None
    return notices


# ------------------------------------------------------------------ database catalog

def list_views() -> pd.DataFrame:
    return _run(
        """
        SELECT c.relname AS view, obj_description(c.oid, 'pg_class') AS description
        FROM pg_class c
        WHERE c.relkind = 'v' AND c.relnamespace = 'public'::regnamespace
        ORDER BY c.relname
        """
    )


def view_definition(view: str) -> str:
    df = _run("SELECT pg_get_viewdef(%s::regclass, true) AS def", [view])
    return f"CREATE VIEW {view} AS\n{df['def'].iloc[0].rstrip()}"


def list_routines() -> pd.DataFrame:
    return _run(
        """
        SELECT p.oid::int AS oid,
               p.proname AS name,
               CASE p.prokind WHEN 'p' THEN 'procedure' ELSE 'function' END AS kind,
               pg_get_function_arguments(p.oid) AS arguments,
               obj_description(p.oid, 'pg_proc') AS description,
               p.prorettype = 'trigger'::regtype AS is_trigger_function
        FROM pg_proc p
        WHERE p.pronamespace = 'public'::regnamespace
        ORDER BY kind DESC, name
        """
    )


def routine_definition(name: str) -> str:
    df = _run(
        "SELECT pg_get_functiondef(p.oid) AS def FROM pg_proc p "
        "WHERE p.proname = %s AND p.pronamespace = 'public'::regnamespace",
        [name],
    )
    return "\n\n".join(df["def"]) if not df.empty else f"-- {name} not found"


def list_triggers() -> pd.DataFrame:
    return _run(
        """
        SELECT t.tgname AS trigger, t.tgrelid::regclass::text AS on_table,
               p.proname AS function, pg_get_triggerdef(t.oid, true) AS definition
        FROM pg_trigger t
        JOIN pg_proc p ON p.oid = t.tgfoid
        WHERE NOT t.tgisinternal
        ORDER BY on_table, trigger
        """
    )


def list_tables() -> pd.DataFrame:
    return _run(
        """
        SELECT c.relname AS table,
               obj_description(c.oid, 'pg_class') AS description,
               (SELECT COUNT(*) FROM pg_attribute a
                 WHERE a.attrelid = c.oid AND a.attnum > 0 AND NOT a.attisdropped) AS columns,
               (SELECT string_agg(DISTINCT r.relname, ', ')
                  FROM pg_constraint k JOIN pg_class r ON r.oid = k.confrelid
                 WHERE k.conrelid = c.oid AND k.contype = 'f') AS references_tables
        FROM pg_class c
        WHERE c.relkind = 'r' AND c.relnamespace = 'public'::regnamespace
        ORDER BY c.relname
        """
    )


def table_columns(table: str) -> pd.DataFrame:
    return _run(
        """
        SELECT column_name, data_type, character_maximum_length AS max_length,
               is_nullable, column_default
        FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = %s
        ORDER BY ordinal_position
        """,
        [table],
    )


def table_constraints(table: str) -> pd.DataFrame:
    return _run(
        """
        SELECT conname AS name,
               CASE contype WHEN 'p' THEN 'primary key' WHEN 'f' THEN 'foreign key'
                            WHEN 'u' THEN 'unique' WHEN 'c' THEN 'check' ELSE contype::text END AS type,
               pg_get_constraintdef(oid) AS definition
        FROM pg_constraint
        WHERE conrelid = %s::regclass
        ORDER BY contype, conname
        """,
        [table],
    )


def check_connection() -> str | None:
    """Return None when the database answers, otherwise the error text."""
    try:
        with connect() as conn:
            conn.execute("SELECT 1")
    except psycopg.Error as exc:
        return str(exc)
    return None
