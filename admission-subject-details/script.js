/**
 * fetch_students_by_ids.js
 *
 * Fetches admission details for a specific list of student_ids
 * and exports the result to a JSON file for further use.
 *
 * Usage:
 *   npm install mongodb
 *   node fetch_students_by_ids.js
 */

const { MongoClient } = require('mongodb');
const fs              = require('fs');
const path            = require('path');

// ─── Connection Config ────────────────────────────────────────────────────────
const MONGO_HOST= process.env.MONGO_HOST
const MONGO_USERNAME= process.env.MONGO_USERNAME
const MONGO_PASSWORD= process.env.MONGO_PASSWORD
const MONGO_PORT= process.env.MONGO_PORT
const MONGO_DATABASE= process.env.MONGO_DATABASE
const MONGO_URI = `mongodb://${MONGO_USERNAME}:${MONGO_PASSWORD}@${MONGO_HOST}:${MONGO_PORT}/${MONGO_DATABASE}`;

// ─── Target Student IDs (from data-1779366281638) ────────────────────────────
const STUDENT_IDS = [
  341959, 342253, 342310, 341633, 341968,
  342300, 342317, 342297, 342165, 341956,
  342123, 342298, 342288, 342290, 342318,
  342304, 341972, 341960, 342069, 342323,
  341993, 341994, 342302, 342173, 342204,
  342289, 341666, 342055, 342047, 341971,
  342292, 342311, 342305, 342091, 342234,
  342306,
];

// ─── Output file path ─────────────────────────────────────────────────────────
const OUTPUT_FILE = path.join(__dirname, 'admission_results.json');

// ─── Helpers ──────────────────────────────────────────────────────────────────
function printTable(records) {
  console.log('\n   #    | Student ID | Enrolment Number     | Admitted | Fees Paid | Approval Status       | Grade       | Stream');
  console.log('  ------|------------|----------------------|----------|-----------|-----------------------|-------------|----------');

  records.forEach((r, i) => {
    const num        = String(i + 1).padEnd(5);
    const studentId  = String(r.student_id   || 'N/A').padEnd(11);
    const enrolment  = (r.enrolment_number   || 'N/A').padEnd(21);
    const admitted   = (r.is_admitted        ? 'Yes' : 'No').padEnd(9);
    const feesPaid   = (r.admission_fees_paid? 'Yes' : 'No').padEnd(10);
    const approval   = (r.admission_approval_status || 'N/A').padEnd(22);

    // Pull grade & stream from first subject entry
    const firstSubject = (r.subject_details || [])[0] || {};
    const grade  = (firstSubject.grade_name  || 'N/A').padEnd(12);
    const stream = (firstSubject.stream_name || 'N/A');

    console.log(`   ${num}| ${studentId}| ${enrolment}| ${admitted}| ${feesPaid}| ${approval}| ${grade}| ${stream}`);
  });
  console.log('');
}

function printSubjects(subjects = []) {
  if (!subjects.length) {
    console.log('      No subjects found.\n');
    return;
  }
  subjects.forEach((s, i) => {
    console.log(`      ${i + 1}. ${s.subject_name} | ${s.grade_name} | ${s.term_name} | BOM: ${s.new_student_bom_type || 'N/A'}`);
  });
}

function printDetailedRecord(r, index) {
  const firstSubject = (r.subject_details || [])[0] || {};
  console.log(`\n  [${ index }] ─────────────────────────────────────────────────────────`);
  console.log(`   Student ID          : ${r.student_id          || 'N/A'}`);
  console.log(`   Enrolment Number    : ${r.enrolment_number    || 'N/A'}`);
  console.log(`   GR Number           : ${r.gr_number           || 'N/A'}`);
  console.log(`   School              : ${firstSubject.school_name  || 'N/A'}`);
  console.log(`   Academic Year       : ${firstSubject.academic_year|| 'N/A'}`);
  console.log(`   Grade               : ${firstSubject.grade_name   || 'N/A'}`);
  console.log(`   Stream              : ${firstSubject.stream_name  || 'N/A'}`);
  console.log(`   Board               : ${firstSubject.board_name   || 'N/A'}`);
  console.log(`   Approval Status     : ${r.admission_approval_status || 'N/A'}`);
  console.log(`   Is Admitted         : ${r.is_admitted         ? '✅ Yes' : '❌ No'}`);
  console.log(`   Admission Fees Paid : ${r.admission_fees_paid ? '✅ Yes' : '❌ No'}`);
  console.log(`   Total Amount        : ${r.total_amount        ?? 'N/A'}`);
  console.log(`   Admitted At         : ${r.admitted_at   ? new Date(r.admitted_at).toLocaleString()  : 'N/A'}`);
  console.log(`   Last Updated        : ${r.updated_at    ? new Date(r.updated_at).toLocaleString()   : 'N/A'}`);
  console.log(`   Subjects (${(r.subject_details || []).length}):`);
  printSubjects(r.subject_details);
}

// ─── Main ─────────────────────────────────────────────────────────────────────
async function main() {
  console.log(`\n🔗 Connecting to MongoDB at ${MONGO_HOST}:${MONGO_PORT}...`);

  const client = new MongoClient(MONGO_URI, {
    directConnection:         true,
    serverSelectionTimeoutMS: 10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected\n');

    const db       = client.db(MONGO_DATABASE);
    const allNames = (await db.listCollections().toArray()).map(c => c.name);

    // ── Resolve admission collection ───────────────────────────────────────
    const admissionCol = allNames.find(n => n === 'admissions')
                      || allNames.find(n => n.toLowerCase().includes('admission'))
                      || 'admissions';

    console.log(`📂 Admission collection : "${admissionCol}"`);
    console.log(`🎯 Querying for ${STUDENT_IDS.length} student IDs...\n`);

    console.log('┌──────────────────────────────────────────────────────┐');
    console.log('│  Fetching Student Admission Details                  │');
    console.log('└──────────────────────────────────────────────────────┘');

    // ── Fetch all matching records in one query ────────────────────────────
    const records = await db.collection(admissionCol)
      .find(
        { student_id: { $in: STUDENT_IDS } },
        {
          projection: {
            _id                      : 1,
            enquiry_id               : 1,
            enrolment_number         : 1,
            gr_number                : 1,
            student_id               : 1,
            subject_details          : 1,
            total_amount             : 1,
            admission_approval_status: 1,
            is_admitted              : 1,
            admission_fees_paid      : 1,
            admitted_at              : 1,
            updated_at               : 1,
            past_enquiry             : 1,
          },
        }
      )
      .sort({ student_id: 1 })
      .toArray();

    // ── Cross-check: which student IDs were NOT found ─────────────────────
    const foundIds   = new Set(records.map(r => r.student_id));
    const missingIds = STUDENT_IDS.filter(id => !foundIds.has(id));

    console.log(`\n   ✅ Records found    : ${records.length} / ${STUDENT_IDS.length}`);
    if (missingIds.length > 0) {
      console.log(`   ⚠️  Not found (${missingIds.length}) : ${missingIds.join(', ')}`);
    } else {
      console.log(`   ✅ All ${STUDENT_IDS.length} student IDs matched!`);
    }

    if (records.length === 0) {
      console.log('\n   ℹ️  No records found. Exiting.');
      return;
    }

    // ── Table summary ──────────────────────────────────────────────────────
    console.log('\n── Table Summary ────────────────────────────────────────────');
    printTable(records);

    // ── Detailed per-student output ────────────────────────────────────────
    console.log('── Detailed Records ─────────────────────────────────────────');
    records.forEach((r, i) => printDetailedRecord(r, i + 1));

    // ── Stats summary ──────────────────────────────────────────────────────
    const admitted    = records.filter(r => r.is_admitted).length;
    const feesPaid    = records.filter(r => r.admission_fees_paid).length;
    const approved    = records.filter(r => r.admission_approval_status === 'Approved').length;

    const streamCount = {};
    const gradeCount  = {};
    for (const r of records) {
      const s = (r.subject_details || [])[0] || {};
      if (s.stream_name) streamCount[s.stream_name] = (streamCount[s.stream_name] || 0) + 1;
      if (s.grade_name)  gradeCount[s.grade_name]   = (gradeCount[s.grade_name]  || 0) + 1;
    }

    console.log('\n── Aggregate Stats ──────────────────────────────────────────');
    console.log(`   Total fetched     : ${records.length}`);
    console.log(`   Admitted          : ${admitted}`);
    console.log(`   Fees Paid         : ${feesPaid}`);
    console.log(`   Approval=Approved : ${approved}`);
    console.log(`   By Stream         : ${JSON.stringify(streamCount)}`);
    console.log(`   By Grade          : ${JSON.stringify(gradeCount)}`);

    // ── Export to JSON ─────────────────────────────────────────────────────
    const output = {
      exported_at   : new Date().toISOString(),
      total_queried : STUDENT_IDS.length,
      total_found   : records.length,
      missing_ids   : missingIds,
      records,
    };

    fs.writeFileSync(OUTPUT_FILE, JSON.stringify(output, null, 2), 'utf8');
    console.log(`\n💾 Results exported to : ${OUTPUT_FILE}`);
    console.log('\n🎉 Done.\n');

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 MongoDB connection closed.');
  }
}

main();