/**
 * generate_student_id_excel.js
 *
 * Reads enrolment numbers from the CSV, queries MongoDB Admission collection
 * for the correct student_id per enrolment_number, and writes an Excel file
 * with two columns: enrolment_no | student_id
 *
 * Usage:
 *   npm install mongodb xlsx
 *   node generate_student_id_excel.js
 */

require('dotenv').config();
const { MongoClient } = require('mongodb');
const XLSX            = require('xlsx');
const path            = require('path');

// ─── Config ───────────────────────────────────────────────────────────────────
const MONGO_URI      = 'mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm';
const MONGO_DATABASE = 'mdm';
const OUTPUT_XLSX    = path.join(__dirname, 'student_id_by_enrolment.xlsx');
const CHUNK_SIZE     = 100;

// ─── Enrolment numbers from your CSV ─────────────────────────────────────────
const ENROLMENT_NUMBERS = [
  "EN10132549597","EN10132549605","EN10132549606","EN10132549607","EN10132550272",
  "EN10142549631","EN10142550121","EN10142550126","EN10142551123","EN10142551656",
  "EN10172551371","EN10192548565","EN10192548705","EN10192548795","EN10192549056",
  "EN10212549078","EN10212550820","EN10212757373","EN10262757792","EN10272548578",
  "EN10272549122","EN10272550276","EN10272550785","EN10272551329","EN10272555913",
  "EN10312760934","EN10332548681","EN10332551087","EN10332556274","EN10362549183",
  "EN10362549190","EN10362549723","EN10392554728","EN10442757406","EN10472551890",
  "EN10522548700","EN10522551097","EN10532548695","EN10532548717","EN10532548758",
  "EN10532549279","EN10532551164","EN10532551171","EN10532551806","EN10532551863",
  "EN10532556837","EN10542548408","EN10552548368","EN10552549739","EN10562548611",
  "EN10572551414","EN10582548637","EN10602549319","EN10612551052","EN10622551630",
  "EN10622551632","EN10632551625","EN10652554174","EN10662548887","EN10672548628",
  "EN10672551227","EN10672761326","EN10722549010","EN10722549683","EN10722551652",
  "EN10732548631","EN10782548787","EN10782554918","EN10792548609","EN10802549549",
  "EN10822548740","EN10932555908","EN10942548849","EN10942549675","EN11032548831",
  "EN11032549061","EN11032549254","EN11032552645"
];

// ─── Helpers ──────────────────────────────────────────────────────────────────
function chunk(arr, size) {
  const out = [];
  for (let i = 0; i < arr.length; i += size) out.push(arr.slice(i, i + size));
  return out;
}

// ─── Main ─────────────────────────────────────────────────────────────────────
async function main() {
  console.log(`\n🔗 Connecting to MongoDB...`);
  const client = new MongoClient(MONGO_URI, {
    directConnection:         true,
    serverSelectionTimeoutMS: 10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected\n');

    const db = client.db(MONGO_DATABASE);

    // Resolve collection name (handles case differences)
    const allNames = (await db.listCollections().toArray()).map(c => c.name);
    const collName = allNames.find(n => n === 'Admission')
                  || allNames.find(n => n.toLowerCase() === 'admission')
                  || 'Admission';
    console.log(`📂 Using collection: "${collName}"`);

    // ── Batch fetch from MongoDB ──────────────────────────────────────────────
    const chunks  = chunk(ENROLMENT_NUMBERS, CHUNK_SIZE);
    const results = []; // { enrolment_no, student_id }
    const notFound = [];

    console.log(`🔍 Querying ${ENROLMENT_NUMBERS.length} enrolment numbers...\n`);

    for (let i = 0; i < chunks.length; i++) {
      const docs = await db.collection(collName)
        .find(
          { enrolment_number: { $in: chunks[i] } },
          { projection: { _id: 0, enrolment_number: 1, student_id: 1 } }
        )
        .toArray();

      for (const doc of docs) {
        results.push({
          enrolment_no: doc.enrolment_number,
          student_id:   doc.student_id ?? null,
        });
      }

      console.log(`   Batch ${i + 1}/${chunks.length}: ${docs.length} found`);
    }

    // Track not found
    const foundEnrNos = new Set(results.map(r => r.enrolment_no));
    for (const enr of ENROLMENT_NUMBERS) {
      if (!foundEnrNos.has(enr)) {
        notFound.push(enr);
        results.push({ enrolment_no: enr, student_id: 'NOT FOUND IN MONGO' });
      }
    }

    // Sort by enrolment number for readability
    results.sort((a, b) => a.enrolment_no.localeCompare(b.enrolment_no));

    // ── Build Excel ───────────────────────────────────────────────────────────
    const wb = XLSX.utils.book_new();

    // Sheet 1: Main results
    const wsData = [
      ['enrolment_no', 'student_id'],
      ...results.map(r => [r.enrolment_no, r.student_id]),
    ];
    const ws = XLSX.utils.aoa_to_sheet(wsData);

    // Column widths
    ws['!cols'] = [{ wch: 22 }, { wch: 15 }];

    XLSX.utils.book_append_sheet(wb, ws, 'Student ID by Enrolment');

    // Sheet 2: Not found log (if any)
    if (notFound.length > 0) {
      const wsNF = XLSX.utils.aoa_to_sheet([
        ['enrolment_no', 'status'],
        ...notFound.map(e => [e, 'NOT FOUND IN MONGO']),
      ]);
      wsNF['!cols'] = [{ wch: 22 }, { wch: 22 }];
      XLSX.utils.book_append_sheet(wb, wsNF, 'Not Found');
    }

    XLSX.writeFile(wb, OUTPUT_XLSX);

    // ── Summary ───────────────────────────────────────────────────────────────
    console.log('\n── Summary ────────────────────────────────────────────────');
    console.log(`   Total enrolment numbers : ${ENROLMENT_NUMBERS.length}`);
    console.log(`   ✅ Found in MongoDB      : ${ENROLMENT_NUMBERS.length - notFound.length}`);
    if (notFound.length) {
      console.log(`   ❌ NOT found            : ${notFound.length}`);
      notFound.forEach(e => console.log(`      - ${e}`));
    }
    console.log(`\n🎉 Excel saved → ${OUTPUT_XLSX}`);

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 MongoDB connection closed.');
  }
}

main();