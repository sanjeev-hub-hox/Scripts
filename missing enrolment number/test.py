"""
Script to find missing enrolment numbers between:
  - Student Details sheet (.xlsx) — column: 'edulearn_no'
  - Enquiry sheet (.csv)          — column: 'Enrolment Number'

Usage:
    python find_missing_enrolments.py
"""

import pandas as pd

# ── FILE PATHS (update if needed) ───────────────────────────────────────────
FILE_STUDENT = "net_student_strength___student_details__2026-03-12T18_08_21.998002959+05_30.xlsx"
FILE_ENQUIRY = "Enquiry-Details-3-27-2026-31121.csv"

ENROL_COL_STUDENT = "edulearn_no"       # enrolment number column in student sheet
ENROL_COL_ENQUIRY = "Enrolment Number"  # enrolment number column in enquiry sheet
# ────────────────────────────────────────────────────────────────────────────


def load_enrolments(filepath, column):
    if filepath.endswith(".csv"):
        df = pd.read_csv(filepath, dtype=str, encoding="utf-8-sig")
    else:
        df = pd.read_excel(filepath, dtype=str, engine="openpyxl")  # fix for old pandas

    if column not in df.columns:
        raise ValueError(
            f"Column '{column}' not found in {filepath}.\n"
            f"Available columns: {df.columns.tolist()}"
        )

    series = (
        df[column]
        .astype(str)
        .str.strip()
        .replace({"nan": None, "NA": None, "": None})
        .dropna()
    )
    return set(series), df


def main():
    print("Loading files...")
    student_enrols, df_student = load_enrolments(FILE_STUDENT, ENROL_COL_STUDENT)
    enquiry_enrols, df_enquiry = load_enrolments(FILE_ENQUIRY, ENROL_COL_ENQUIRY)

    print(f"\nStudent sheet  — valid enrolment numbers : {len(student_enrols)}")
    print(f"Enquiry sheet  — valid enrolment numbers : {len(enquiry_enrols)}")

    in_student_not_enquiry = sorted(student_enrols - enquiry_enrols)
    in_enquiry_not_student = sorted(enquiry_enrols - student_enrols)

    print(f"\n[1] In STUDENT but MISSING in ENQUIRY : {len(in_student_not_enquiry)}")
    for enr in in_student_not_enquiry:
        print(f"    {enr}")

    print(f"\n[2] In ENQUIRY but MISSING in STUDENT : {len(in_enquiry_not_student)}")
    for enr in in_enquiry_not_student:
        print(f"    {enr}")

    # ── Export to Excel ──────────────────────────────────────────────────────
    output_file = "missing_enrolments_report.xlsx"
    with pd.ExcelWriter(output_file, engine="openpyxl") as writer:

        # Sheet 1 – in student, missing in enquiry
        rows1 = []
        for enr in in_student_not_enquiry:
            match = df_student[df_student[ENROL_COL_STUDENT].astype(str).str.strip() == enr]
            if not match.empty:
                row = match.iloc[0]
                rows1.append({
                    "Enrolment Number": enr,
                    "Student Name": row.get("student_full_name", ""),
                    "Enquiry No": row.get("enquiry_no", ""),
                    "School": row.get("home_school", ""),
                    "Grade": row.get("grade", ""),
                })
            else:
                rows1.append({"Enrolment Number": enr})
        pd.DataFrame(rows1).to_excel(writer, sheet_name="In Student Not In Enquiry", index=False)

        # Sheet 2 – in enquiry, missing in student
        rows2 = []
        for enr in in_enquiry_not_student:
            match = df_enquiry[df_enquiry[ENROL_COL_ENQUIRY].astype(str).str.strip() == enr]
            if not match.empty:
                row = match.iloc[0]
                rows2.append({
                    "Enrolment Number": enr,
                    "Student First Name": row.get("Student First Name", ""),
                    "Student Last Name": row.get("Student Last Name", ""),
                    "Enquiry No": row.get("Enquiry No", ""),
                    "School": row.get("Business Sub Sub Vertical", ""),
                    "Grade": row.get("Grade", ""),
                    "Enquiry Status": row.get("Enquiry Status", ""),
                })
            else:
                rows2.append({"Enrolment Number": enr})
        pd.DataFrame(rows2).to_excel(writer, sheet_name="In Enquiry Not In Student", index=False)

        # Sheet 3 – summary
        pd.DataFrame([
            {"Description": "Total enrolments in Student sheet",            "Count": len(student_enrols)},
            {"Description": "Total enrolments in Enquiry sheet",            "Count": len(enquiry_enrols)},
            {"Description": "Missing in Enquiry (present in Student only)", "Count": len(in_student_not_enquiry)},
            {"Description": "Missing in Student (present in Enquiry only)", "Count": len(in_enquiry_not_student)},
        ]).to_excel(writer, sheet_name="Summary", index=False)

    print(f"\n✅ Report saved to: {output_file}")


if __name__ == "__main__":
    main()