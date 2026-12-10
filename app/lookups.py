"""Options for select boxes, read from views and tables."""
from db import select_all


def clients(active_only: bool = True) -> dict:
    df = select_all("v_clients")
    if active_only:
        df = df[df["status"] == "active"]
    df = df.sort_values("client")
    return {int(r["client_id"]): f"{r['client']} · {r['email']}" for r in df.to_dict("records")}


def classes() -> dict:
    df = select_all("classes").sort_values("class_name")
    return {int(r["class_id"]): f"{r['class_name']} ({r['class_type']})" for r in df.to_dict("records")}


def instructors() -> dict:
    df = select_all("v_instructors").sort_values("instructor")
    return {
        int(r["instructor_id"]): f"{r['instructor']} · {r['specialization']}"
        for r in df.to_dict("records")
    }


def rooms() -> dict:
    df = select_all("rooms").sort_values("room_name")
    return {int(r["room_id"]): r for r in df.to_dict("records")}


def plans() -> dict:
    df = select_all("v_plans")
    return {int(r["membership_id"]): r for r in df.to_dict("records")}


def session_labels(df) -> dict:
    """{session_id: 'Mon 01 Dec 09:00 · Reformer Pilates · Anna Smith · 7 free'} from v_schedule rows."""
    return {
        int(r["session_id"]): f"{r['session_date']:%a %d %b} {r['start_time']:%H:%M} · "
        f"{r['class_name']} · {r['instructor']} · {r['free_places']} free"
        for r in df.to_dict("records")
    }
