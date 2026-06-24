"""
generate_admission_date_sql.py

1. Reads id + enr_on from admission_date__missing_prod.xlsx
2. Connects to MongoDB (mdm.Admission collection)
3. Fetches admitted_at for each enrolment_number (batched in chunks of 500)
4. Writes UPDATE SQL filtering by enr_on column (not id/student_id)
   Only records found in MongoDB are included in the SQL output.
"""

from datetime import datetime, timezone
from openpyxl import load_workbook
from pymongo import MongoClient

# ─── Config ───────────────────────────────────────────────────────────────────
MONGO_URI      = "mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm"
MONGO_DATABASE = "mdm"
EXCEL_FILE     = "admission_date_missing_prod.xlsx"
OUTPUT_SQL     = "update_admission_dates.sql"
CHUNK_SIZE     = 500

# ─── Helpers ──────────────────────────────────────────────────────────────────
def to_sql_date(value):
    if value is None:
        return None
    if isinstance(value, datetime):
        return value.strftime("%Y-%m-%d")
    try:
        return datetime.fromisoformat(str(value)).strftime("%Y-%m-%d")
    except Exception:
        return None

def chunk(lst, size):
    for i in range(0, len(lst), size):
        yield lst[i:i + size]

# ─── Step 1: Read Excel ────────────────────────────────────────────────────────
print(f"\n📂 Reading Excel: {EXCEL_FILE}")
wb = load_workbook(EXCEL_FILE, read_only=True)
ws = wb.active
rows = list(ws.iter_rows(values_only=True))

header  = [str(c).strip() for c in rows[0]]
enr_idx = header.index("enr_on")

# Collect unique enr_on values
enr_numbers = []
seen = set()
for row in rows[1:]:
    enr_val = row[enr_idx]
    if enr_val is not None:
        enr = str(enr_val).strip()
        if enr not in seen:
            enr_numbers.append(enr)
            seen.add(enr)

print(f"✅ {len(enr_numbers)} unique enr_on values loaded from Excel\n")

# ─── Step 2: Connect to MongoDB ───────────────────────────────────────────────
print(f"🔗 Connecting to MongoDB: mdm @ 10.38.20.3:27017")
client = MongoClient(MONGO_URI, directConnection=True, serverSelectionTimeoutMS=10000)
client.admin.command("ping")
print("✅ Connected\n")

db = client[MONGO_DATABASE]

all_collections = db.list_collection_names()
adm_coll = next(
    (n for n in all_collections if n == "Admission"),
    next((n for n in all_collections if n.lower() == "admission"), "Admission")
)
print(f"📂 Using collection : \"{adm_coll}\"")

# ─── Step 3: Batch fetch from MongoDB ─────────────────────────────────────────
all_chunks   = list(chunk(enr_numbers, CHUNK_SIZE))
admitted_map = {}  # enr_on -> admitted_at date string

print(f"🔍 Fetching {len(enr_numbers)} enrolment numbers in {len(all_chunks)} batch(es)...\n")

for i, batch in enumerate(all_chunks):
    docs = db[adm_coll].find(
        {"enrolment_number": {"$in": batch}},
        {"_id": 0, "enrolment_number": 1, "admitted_at": 1}
    )
    count = 0
    for doc in docs:
        sql_date = to_sql_date(doc.get("admitted_at"))
        if sql_date:
            admitted_map[doc["enrolment_number"]] = sql_date
            count += 1
    print(f"   Batch {i + 1}/{len(all_chunks)}: {count} found with valid date")

client.close()
print(f"\n✅ Total matched with valid admitted_at: {len(admitted_map)} / {len(enr_numbers)}\n")

# ─── Step 4: Build SQL — only found records, filter by enr_on ─────────────────
lines = []

lines.append("-- ================================================================")
lines.append("-- UPDATE admission_date in mdm_ac_student_academic_details")
lines.append(f"-- Generated  : {datetime.now(timezone.utc).isoformat()}")
lines.append(f"-- Source     : {EXCEL_FILE}  ({len(enr_numbers)} unique enr_on values)")
lines.append("-- MongoDB    : mdm.Admission  ->  field: admitted_at (ISODate)")
lines.append("-- PostgreSQL : mdm_ac_student_academic_details  ->  col: admission_date")
lines.append("-- Filter     : WHERE enr_on = '...'  (handles multiple records per student)")
lines.append("-- ================================================================")
lines.append("")
lines.append("BEGIN;")
lines.append("")

for enr, sql_date in admitted_map.items():
    lines.append(f"-- enr_on: {enr}  |  admission_date: {sql_date}")
    lines.append(f"UPDATE mdm_ac_student_academic_details")
    lines.append(f"  SET admission_date = '{sql_date}'")
    lines.append(f"WHERE enr_on = '{enr}';")
    lines.append("")

lines.append("COMMIT;")
lines.append("")
lines.append(f"-- Total UPDATEs : {len(admitted_map)}")

with open(OUTPUT_SQL, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))

print("── Final Summary ──────────────────────────────────────────────")
print(f"   Unique enr_on in Excel  : {len(enr_numbers)}")
print(f"   UPDATEs generated       : {len(admitted_map)}")
print(f"   Skipped (not found)     : {len(enr_numbers) - len(admitted_map)}")
print(f"\n🎉 SQL saved -> {OUTPUT_SQL}")