import csv
import logging
from datetime import datetime
from pathlib import Path

import streamlit as st
from streamlit.runtime.scriptrunner import get_script_run_ctx

LOG_DIR = Path(__file__).resolve().parent / "logs"
LOG_DIR.mkdir(exist_ok=True)

CSV_PATH = LOG_DIR / "predictions.csv"   # one row per prediction (inputs + output)
LOG_PATH = LOG_DIR / "app.log"           # one line per visit / prediction / error


@st.cache_resource
def get_logger():
    """Create the file logger once, so reruns don't add duplicate handlers."""
    logger = logging.getLogger("premium_app")
    logger.setLevel(logging.INFO)
    if not logger.handlers:
        handler = logging.FileHandler(LOG_PATH, encoding="utf-8")
        handler.setFormatter(logging.Formatter("%(asctime)s | %(levelname)s | %(message)s"))
        logger.addHandler(handler)
    return logger


def _session_id() -> str:
    ctx = get_script_run_ctx()
    return ctx.session_id if ctx else "unknown"


def _client_info():
    """IP and browser of the visitor (needs Streamlit >= 1.37)."""
    try:
        headers = st.context.headers
        ip = headers.get("X-Forwarded-For", "unknown").split(",")[0].strip()
        user_agent = headers.get("User-Agent", "unknown")
    except Exception:
        ip, user_agent = "unknown", "unknown"
    return ip, user_agent


def log_visit():
    """Log one line per browser session. Streamlit reruns the script on every
    widget change, so session_state makes sure we only log the first run."""
    if "visit_logged" not in st.session_state:
        st.session_state["visit_logged"] = True
        ip, user_agent = _client_info()
        get_logger().info(
            "VISIT | session=%s | ip=%s | agent=%s", _session_id(), ip, user_agent
        )


def log_prediction(input_dict: dict, prediction: int):
    """Append the inputs and the prediction to the CSV, and add a line to the log."""
    row = {
        "timestamp": datetime.now().isoformat(timespec="seconds"),
        "session_id": _session_id(),
        **input_dict,
        "prediction": prediction,
    }

    write_header = not CSV_PATH.exists()
    with open(CSV_PATH, "a", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(row.keys()))
        if write_header:
            writer.writeheader()
        writer.writerow(row)

    get_logger().info(
        "PREDICTION | session=%s | prediction=%s | inputs=%s",
        _session_id(), prediction, input_dict,
    )
