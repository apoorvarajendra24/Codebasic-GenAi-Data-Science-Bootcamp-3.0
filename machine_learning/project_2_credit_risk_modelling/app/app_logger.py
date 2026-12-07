import csv
import logging
import threading
from datetime import datetime
from pathlib import Path

import streamlit as st
from streamlit.runtime.scriptrunner import get_script_run_ctx

LOG_DIR = Path(__file__).resolve().parent / "logs"
LOG_DIR.mkdir(exist_ok=True)

LOG_PATH = LOG_DIR / "app.log"            # running log: visits, results, errors
REQUESTS_CSV = LOG_DIR / "requests.csv"   # one row per "Calculate Risk" click

INPUT_FIELDS = [
    "age", "income", "loan_amount", "loan_tenure_months",
    "avg_dpd_per_delinquency", "delinquency_ratio", "credit_utilization_ratio",
    "num_open_accounts", "residence_type", "loan_purpose", "loan_type",
]
CSV_FIELDS = (
    ["timestamp", "session_id", "status"]
    + INPUT_FIELDS
    + ["default_probability", "credit_score", "rating", "error", "duration_ms"]
)

_csv_lock = threading.Lock()


@st.cache_resource
def get_logger():
    """Create the file logger once, so reruns don't add duplicate handlers."""
    logger = logging.getLogger("credit_risk_app")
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
    """Visitor IP and browser (needs Streamlit >= 1.37)."""
    try:
        headers = st.context.headers
        ip = headers.get("X-Forwarded-For", "unknown").split(",")[0].strip()
        agent = headers.get("User-Agent", "unknown")
    except Exception:
        ip, agent = "unknown", "unknown"
    return ip, agent


def log_visit():
    """One log line per browser session (Streamlit reruns the script on every
    widget change, so session_state makes sure we log only the first run)."""
    if "visit_logged" not in st.session_state:
        st.session_state["visit_logged"] = True
        ip, agent = _client_info()
        get_logger().info("VISIT | session=%s | ip=%s | agent=%s", _session_id(), ip, agent)


def log_request(inputs: dict, status: str, result=None, error: str = "", duration_ms: float = 0.0):
    """Record one button click, successful or not: inputs, outcome and timing.
    Never raises, so a logging problem can't break the app."""
    try:
        row = {
            "timestamp": datetime.now().isoformat(timespec="seconds"),
            "session_id": _session_id(),
            "status": status,
            **{k: inputs.get(k, "") for k in INPUT_FIELDS},
            "error": error,
            "duration_ms": round(duration_ms, 1),
        }
        if result is not None:
            probability, credit_score, rating = result
            row.update({
                "default_probability": round(float(probability), 6),
                "credit_score": int(credit_score),
                "rating": rating,
            })

        with _csv_lock:
            write_header = not REQUESTS_CSV.exists()
            with open(REQUESTS_CSV, "a", newline="", encoding="utf-8") as f:
                writer = csv.DictWriter(f, fieldnames=CSV_FIELDS, restval="", extrasaction="ignore")
                if write_header:
                    writer.writeheader()
                writer.writerow(row)

        logger = get_logger()
        if status == "success":
            logger.info("REQUEST_OK | session=%s | score=%s | rating=%s | %.0f ms",
                        row["session_id"], row.get("credit_score"), row.get("rating"), duration_ms)
        else:
            logger.error("REQUEST_FAILED | session=%s | error=%s | inputs=%s",
                         row["session_id"], error, inputs)
    except Exception:
        get_logger().exception("Could not write request log")