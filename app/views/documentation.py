"""docs/database_documentation.md, shown as it is in the repository."""
from pathlib import Path

import streamlit as st

DOC = Path(__file__).resolve().parents[2] / "docs" / "database_documentation.md"

if DOC.exists():
    st.markdown(DOC.read_text(encoding="utf-8"))
    st.caption(f"From {DOC.relative_to(DOC.parents[1]).as_posix()}")
else:
    st.warning("docs/database_documentation.md not found.")
