"""Load schema.sql and sample_data.sql into an in-memory SQLite database
and run a few example queries. Python 3 standard library only.

    python demo.py
"""
import sqlite3
from pathlib import Path

here = Path(__file__).parent
db = sqlite3.connect(":memory:")
db.executescript((here / "schema.sql").read_text())
db.executescript((here / "sample_data.sql").read_text())

print("Visits per patient:")
for row in db.execute(
    "SELECT p.full_name, COUNT(v.id) FROM patients p "
    "LEFT JOIN visits v ON v.patient_id = p.id GROUP BY p.id ORDER BY p.full_name"
):
    print("  ", row)

print("Visits provider p2 may see (active consent only):")
for row in db.execute(
    "SELECT patient_id, visit_date, visit_type FROM provider_visible_visits "
    "WHERE viewer_id = 'p2' ORDER BY visit_date"
):
    print("  ", row)
