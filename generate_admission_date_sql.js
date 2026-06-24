/**
 * generate_admission_date_sql.js  [v5 — fixed Windows path escaping]
 */

require('dotenv').config();
const { MongoClient } = require('mongodb');
const { execSync }    = require('child_process');
const fs              = require('fs');
const path            = require('path');
const os              = require('os');

// ─── Config ───────────────────────────────────────────────────────────────────
const MONGO_URI      = 'mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm';
const MONGO_DATABASE = 'mdm';
const EXCEL_PATH     = path.join(__dirname, 'admission_date_missing_prod.xlsx');
const OUTPUT_SQL     = path.join(__dirname, 'update_admission_dates.sql');
const CHUNK_SIZE     = 500;

// ─── Step 1: Read Excel via a temp .py file ────────────────────────────────────
function readExcel(filePath) {
  const tmpJson = path.join(os.tmpdir(), 'excel_rows.json');
  const tmpPy   = path.join(os.tmpdir(), 'read_excel.py');

  // Use forward slashes — Python on Windows accepts them fine, no escaping needed
  const excelPathFwd = filePath.replace(/\\/g, '/');
  const jsonPathFwd  = tmpJson.replace(/\\/g, '/');

  const pyCode = [
    'import json',
    'from openpyxl import load_workbook',
    '',
    `wb = load_workbook("${excelPathFwd}", read_only=True)`,
    'ws = wb.active',
    'rows = list(ws.iter_rows(values_only=True))',
    '',
    'header  = [str(c).strip() for c in rows[0]]',
    "id_idx  = header.index('id')",
    "enr_idx = header.index('enr_on')",
    '',
    'data = []',
    'for row in rows[1:]:',
    '    id_val  = row[id_idx]',
    '    enr_val = row[enr_idx]',
    '    if id_val is not None and enr_val is not None:',
    '        data.append({"id": int(id_val), "enr_on": str(enr_val).strip()})',
    '',
    `with open("${jsonPathFwd}", "w") as f:`,
    '    json.dump(data, f)',
    '',
    'print("Rows read: " + str(len(data)))',
  ].join('\n');

  fs.writeFileSync(tmpPy, pyCode, 'utf8');

  // Try python3 first, fall back to python
  try {
    execSync(`python3 "${tmpPy}"`, { stdio: 'inherit' });
  } catch {
    execSync(`python "${tmpPy}"`, { stdio: 'inherit' });
  }

  return JSON.parse(fs.readFileSync(tmpJson, 'utf8'));
}

// ─── Helpers ──────────────────────────────────────────────────────────────────
function toSqlDate(v) {
  if (!v) return null;
  const d = v instanceof Date ? v : new Date(v);
  if (isNaN(d.getTime())) return null;
  return d.toISOString().split('T')[0];
}

function chunk(arr, size) {
  const out = [];
  for (let i = 0; i < arr.length; i += size) out.push(arr.slice(i, i + size));
  return out;
}

// ─── Main ─────────────────────────────────────────────────────────────────────
async function main() {
  // ── 1. Read Excel ───────────────────────────────────────────────────────────
  console.log(`\n📂 Reading Excel: ${EXCEL_PATH}`);
  const records = readExcel(EXCEL_PATH);
  console.log(`✅ ${records.length} records loaded from Excel\n`);

  if (records.length === 0) {
    console.error('❌ No records found. Check that Excel has columns: id, enr_on');
    process.exit(1);
  }

  // ── 2. Connect to MongoDB ───────────────────────────────────────────────────
  console.log(`🔗 Connecting to MongoDB: mdm @ 10.38.20.3:27017`);
  const client = new MongoClient(MONGO_URI, {
    directConnection:         true,
    serverSelectionTimeoutMS: 10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected\n');

    const db = client.db(MONGO_DATABASE);

    // Resolve collection name
    const allNames = (await db.listCollections().toArray()).map(c => c.name);
    const admColl  = allNames.find(n => n === 'Admission')
                  || allNames.find(n => n.toLowerCase() === 'admission')
                  || 'Admission';
    console.log(`📂 Using collection : "${admColl}"`);

    // ── 3. Batch fetch from MongoDB ─────────────────────────────────────────
    const enrNumbers  = records.map(r => r.enr_on);
    const chunks      = chunk(enrNumbers, CHUNK_SIZE);
    const admittedMap = {};

    console.log(`🔍 Fetching ${records.length} enrolment numbers in ${chunks.length} batch(es)...\n`);

    for (let i = 0; i < chunks.length; i++) {
      const docs = await db.collection(admColl)
        .find(
          { enrolment_number: { $in: chunks[i] } },
          { projection: { _id: 0, enrolment_number: 1, admitted_at: 1 } }
        )
        .toArray();

      for (const doc of docs) {
        admittedMap[doc.enrolment_number] = doc.admitted_at ?? null;
      }
      console.log(`   Batch ${i + 1}/${chunks.length}: ${docs.length} found`);
    }

    const foundCount = Object.keys(admittedMap).length;
    console.log(`\n✅ Total matched in MongoDB: ${foundCount} / ${records.length}\n`);

    // ── 4. Build SQL ────────────────────────────────────────────────────────
    const lines    = [];
    const updated  = [];
    const notFound = [];
    const nullDate = [];

    lines.push('-- ================================================================');
    lines.push('-- UPDATE admission_date in mdm_ac_student_academic_details');
    lines.push(`-- Generated  : ${new Date().toISOString()}`);
    lines.push(`-- Source     : ${path.basename(EXCEL_PATH)}  (${records.length} rows)`);
    lines.push('-- MongoDB    : mdm.Admission  →  field: admitted_at (ISODate)');
    lines.push('-- PostgreSQL : mdm_ac_student_academic_details  →  col: admission_date');
    lines.push('-- ================================================================');
    lines.push('');
    lines.push('BEGIN;');
    lines.push('');

    for (const rec of records) {
      const raw = admittedMap[rec.enr_on];

      if (raw === undefined) {
        notFound.push(rec.enr_on);
        lines.push(`-- ❌ NOT FOUND in MongoDB  |  enr_on: ${rec.enr_on}  |  id: ${rec.id}`);
        lines.push('');
        continue;
      }

      const sqlDate = toSqlDate(raw);

      if (!sqlDate) {
        nullDate.push(rec.enr_on);
        lines.push(`-- ⚠️  admitted_at is NULL/invalid  |  enr_on: ${rec.enr_on}  |  id: ${rec.id}`);
        lines.push('');
        continue;
      }

      updated.push(rec.enr_on);
      lines.push(`-- enr_on: ${rec.enr_on}  |  admitted_at → admission_date: ${sqlDate}`);
      lines.push(`UPDATE mdm_ac_student_academic_details`);
      lines.push(`  SET admission_date = '${sqlDate}'`);
      lines.push(`WHERE id = ${rec.id};`);
      lines.push('');
    }

    lines.push('COMMIT;');
    lines.push('');
    lines.push('-- ── Run Summary ──────────────────────────────────────────────────');
    lines.push(`-- Total input records : ${records.length}`);
    lines.push(`-- UPDATEs generated   : ${updated.length}`);
    if (notFound.length) lines.push(`-- NOT found in Mongo  : ${notFound.length}`);
    if (nullDate.length) lines.push(`-- NULL / bad date     : ${nullDate.length}`);

    fs.writeFileSync(OUTPUT_SQL, lines.join('\n'), 'utf8');

    // ── 5. Summary ──────────────────────────────────────────────────────────
    console.log('── Final Summary ──────────────────────────────────────────────');
    console.log(`   Total input records : ${records.length}`);
    console.log(`   ✅ UPDATEs generated   : ${updated.length}`);
    if (notFound.length) console.log(`   ❌ NOT found in Mongo  : ${notFound.length}`);
    if (nullDate.length) console.log(`   ⚠️  NULL / bad date     : ${nullDate.length}`);
    console.log(`\n🎉 SQL saved → ${OUTPUT_SQL}`);

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 MongoDB connection closed.');
  }
}

main();