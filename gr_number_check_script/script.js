/**
 * searchGRNumbers.js
 *
 * Searches for GR numbers for a given list of students
 * in the GR Report Excel file.
 *
 * Usage (Node.js):
 *   npm install xlsx
 *   node searchGRNumbers.js
 */

const XLSX = require("xlsx");
const path = require("path");

// ── 1. Student list to search ────────────────────────────────────────────────
const students = [
  { srNo: 1,  name: "Vian Tandon",             grade: "5D",  board: "CBSE"  },
  { srNo: 2,  name: "Parth Mathur",             grade: "6E",  board: "CBSE"  },
  { srNo: 3,  name: "Vivaan Dudani",            grade: "6E",  board: "CBSE"  },
  { srNo: 4,  name: "Shayan Shahnawaz Mulla",   grade: "6C",  board: "CBSE"  },
  { srNo: 5,  name: "Agastya Upadhyay",         grade: "6D",  board: "CBSE"  },
  { srNo: 6,  name: "Hitesh Mundhra",           grade: "6C",  board: "CBSE"  },
  { srNo: 7,  name: "Ayaansh Dey",              grade: "6E",  board: "CBSE"  },
  { srNo: 8,  name: "Milan Madhav Manoj",       grade: "7B",  board: "CBSE"  },
  { srNo: 9,  name: "Shiva Randale",            grade: "7B",  board: "CBSE"  },
  { srNo: 10, name: "Aryaman Mohanty",          grade: "5D",  board: "CBSE"  },
  { srNo: 11, name: "Mritansh Daruwala",        grade: "5C",  board: "CBSE"  },
  { srNo: 12, name: "Vigat Choudhary",          grade: "5A",  board: "CBSE"  },
  { srNo: 13, name: "Prashasta Sharma",         grade: "6C",  board: "CBSE"  },
  { srNo: 14, name: "Kpish Mahajan",            grade: "7C",  board: "CISCE" },
  { srNo: 15, name: "Rajveer Sumeet Shinde",    grade: "7C",  board: "CISCE" },
  { srNo: 16, name: "Aryav Deoskar",            grade: "7C",  board: "CISCE" },
  { srNo: 17, name: "Ahvaan Thakkar",           grade: "7C",  board: "CISCE" },
  { srNo: 18, name: "Akshaansh Singh",          grade: "6E",  board: "CISCE" },
  { srNo: 19, name: "Vivan Shah",               grade: "6A",  board: "CISCE" },
  { srNo: 20, name: "Samar Sagare",             grade: "6B",  board: "CISCE" },
  { srNo: 21, name: "Swaraj Bharat Mhaske",     grade: "6A",  board: "CISCE" },
  { srNo: 22, name: "Viaan Budhbhatti",         grade: "5B",  board: "CISCE" },
  { srNo: 23, name: "Vishant Raina",            grade: "5E",  board: "CISCE" },
  { srNo: 24, name: "Shaurya Chauhan",          grade: "5E",  board: "CISCE" },
  { srNo: 25, name: "Reyansh Mathur",           grade: "5E",  board: "CISCE" },
];

// ── 2. Load the workbook ─────────────────────────────────────────────────────
const FILE_PATH = path.join(__dirname, "gr_report_2026-05-22T11_57_17.474446254+05_30.xlsx");

console.log(`\nLoading: ${FILE_PATH}\n`);
const workbook = XLSX.readFile(FILE_PATH);

const SHEET_NAME = workbook.SheetNames[0];
const sheet      = workbook.Sheets[SHEET_NAME];
const rows       = XLSX.utils.sheet_to_json(sheet, { defval: "" });

console.log(`Sheet: "${SHEET_NAME}" — ${rows.length} records loaded.\n`);

// ── 3. Build a lookup map (lowercase name → GR No) ───────────────────────────
const grMap = new Map();
for (const row of rows) {
  const name = String(row["Student Full Name"] ?? "").trim().toLowerCase();
  const grNo = String(row["GR No"] ?? "").trim();
  if (name) grMap.set(name, grNo);
}

// ── 4. Search and collect results (all students in one list) ─────────────────
const results = students.map((student) => {
  const key  = student.name.trim().toLowerCase();
  const grNo = grMap.get(key) ?? "";          // blank if not found
  return { ...student, grNumber: grNo };
});

// ── 5. Print unified table ───────────────────────────────────────────────────
const COL = { sr: 4, name: 30, grade: 7, board: 7, gr: 20 };
const LINE = "-".repeat(COL.sr + COL.name + COL.grade + COL.board + COL.gr + 4);

console.log("=".repeat(LINE.length));
console.log("  GR NUMBER SEARCH RESULTS");
console.log("=".repeat(LINE.length));
console.log();
console.log(
  "Sr".padEnd(COL.sr),
  "Name".padEnd(COL.name),
  "Grade".padEnd(COL.grade),
  "Board".padEnd(COL.board),
  "GR_Number"
);
console.log(LINE);

for (const s of results) {
  console.log(
    String(s.srNo).padEnd(COL.sr),
    s.name.padEnd(COL.name),
    s.grade.padEnd(COL.grade),
    s.board.padEnd(COL.board),
    s.grNumber          // blank string when not found — no label
  );
}

console.log(LINE);

const found    = results.filter((s) => s.grNumber !== "").length;
const notFound = results.length - found;
console.log(`\n  Total: ${results.length} | Found: ${found} | Not found: ${notFound}`);
console.log("=".repeat(LINE.length) + "\n");