/**
 * close_admission_ay_by_payment_stage.js
 *
 * STEP 1 (always runs) : DRY RUN — shows count + preview of affected enquiries
 * STEP 2 (uncomment)   : EXECUTE — updates status + inserts logs
 *
 * Condition : enquiry_stages contains an entry where
 *               stage_name = 'Payment' AND status = 'Completed'
 *             AND current enquiry status != 'Admission for AY Closed'
 *
 * Usage:
 *   npm install mongodb
 *   node close_admission_ay_by_payment_stage.js
 */

const { MongoClient } = require('mongodb');

// ─── Dynamic Connection Config ────────────────────────────────────────────────
const MONGO_HOST     = '10.40.0.15';
const MONGO_PORT     = 27017;
const MONGO_USERNAME = 'application-dev-user';
const MONGO_PASSWORD = 'ncKONqHpjryJ';
const MONGO_DATABASE = 'mdm';

const MONGO_URI = `mongodb://${MONGO_USERNAME}:${MONGO_PASSWORD}@${MONGO_HOST}:${MONGO_PORT}/${MONGO_DATABASE}`;

// ─── Constants ────────────────────────────────────────────────────────────────
const NEW_STATUS  = 'Admission for AY Closed';
const CHUNK_SIZE  = 100;
const DONE_BY     = 'System Script';  // change to actual user name if needed
const DONE_BY_ID  = 0;               // change to actual user id if needed

// ─── Stage-based filter ───────────────────────────────────────────────────────
const STAGE_FILTER = {
  enquiry_stages: {
    $elemMatch: {
      stage_name : 'Payment',
      status     : 'Completed',
    },
  },
};

// ─── Helpers ──────────────────────────────────────────────────────────────────
function chunk(arr, size) {
  const out = [];
  for (let i = 0; i < arr.length; i += size) out.push(arr.slice(i, i + size));
  return out;
}

function printTable(enquiries) {
  console.log('\n   #    | Enquiry Number       | Current Status');
  console.log('  ------|----------------------|---------------------------');
  enquiries.slice(0, 20).forEach((e, i) => {
    const num    = String(i + 1).padEnd(5);
    const enqNo  = (e.enquiry_number || 'N/A').padEnd(21);
    const status = e.status || 'N/A';
    console.log(`   ${num}| ${enqNo} | ${status}`);
  });
  if (enquiries.length > 20) {
    console.log(`\n  ... and ${enquiries.length - 20} more (preview capped at 20 rows)`);
  }
  console.log('');
}

// ─── STEP 1: DRY RUN ─────────────────────────────────────────────────────────
async function dryRun(db, enquiryCol) {
  console.log('\n┌──────────────────────────────────────────────────────┐');
  console.log('│  STEP 1 — DRY RUN (no changes will be made)         │');
  console.log('└──────────────────────────────────────────────────────┘');

  console.log('\n   🔍 Condition : enquiry_stages has stage_name="Payment" & status="Completed"');
  console.log(`   🔍 Excluding : enquiries already set to "${NEW_STATUS}"\n`);

  const eligible = await db.collection(enquiryCol)
    .find(
      {
        ...STAGE_FILTER,
        status: { $ne: NEW_STATUS },
      },
      {
        projection: { _id: 1, enquiry_number: 1, status: 1, enquiry_stages: 1 },
      }
    )
    .toArray();

  console.log(`   ✅ Total enquiries that WILL be updated : ${eligible.length}`);
  console.log(`   📝 New status will be set to            : "${NEW_STATUS}"`);

  if (eligible.length === 0) {
    console.log('\n   ℹ️  No eligible records found. Nothing to update.');
    return;
  }

  printTable(eligible);

  // ── Stage breakdown summary ───────────────────────────────────────────────
  console.log('  ── Stage Breakdown of Matched Records ───────────────────');
  const stageSummary = {};
  for (const enq of eligible) {
    for (const stage of (enq.enquiry_stages || [])) {
      const key = `${stage.stage_name} → ${stage.status}`;
      stageSummary[key] = (stageSummary[key] || 0) + 1;
    }
  }
  Object.entries(stageSummary)
    .sort((a, b) => b[1] - a[1])
    .forEach(([label, count]) => {
      console.log(`     ${String(count).padStart(5)}x  ${label}`);
    });

  console.log('\n  ─────────────────────────────────────────────────────────');
  console.log('  👉 If this looks correct, uncomment STEP 2 below');
  console.log('     and re-run the script to apply the changes.');
  console.log('  ─────────────────────────────────────────────────────────\n');
}

// ─── STEP 2: EXECUTE ─────────────────────────────────────────────────────────
async function execute(db, enquiryCol, logsCol) {
  console.log('\n┌──────────────────────────────────────────────────────┐');
  console.log('│  STEP 2 — EXECUTE (changes will be committed)       │');
  console.log('└──────────────────────────────────────────────────────┘');

  const eligible = await db.collection(enquiryCol)
    .find(
      {
        ...STAGE_FILTER,
        status: { $ne: NEW_STATUS },
      },
      {
        projection: { _id: 1, enquiry_number: 1, status: 1 },
      }
    )
    .toArray();

  if (eligible.length === 0) {
    console.log('\n   ℹ️  No eligible records found. Nothing to update.');
    return;
  }

  console.log(`\n   🚀 Starting update for ${eligible.length} enquiries...\n`);

  const chunks          = chunk(eligible, CHUNK_SIZE);
  let   totalUpdated    = 0;
  let   totalLogsFailed = 0;
  const now             = new Date();

  for (let i = 0; i < chunks.length; i++) {
    const batch = chunks[i];
    const ids   = batch.map(e => e._id);

    // ── Update enquiry status ───────────────────────────────────────────────
    const updateResult = await db.collection(enquiryCol).updateMany(
      { _id: { $in: ids } },
      {
        $set: {
          status     : NEW_STATUS,
          updated_at : now,
        },
      }
    );

    totalUpdated += updateResult.modifiedCount;
    console.log(`   Batch ${i + 1}/${chunks.length} : ${updateResult.modifiedCount} enquiries updated`);

    // ── Insert log entries ──────────────────────────────────────────────────
    const logDocs = batch.map(enq => ({
      enquiry_id    : enq._id,
      event_type    : 'Enquiry',
      event_sub_type: 'Enquiry Action',
      event         : 'Enquiry closed',
      log_data      : {
        previous_status : enq.status,
        new_status      : NEW_STATUS,
        reason          : 'Payment stage completed — auto-closed by system',
      },
      created_by    : DONE_BY,
      created_by_id : DONE_BY_ID,
      created_at    : now,
      updatedAt     : now,
      __v           : 0,
    }));

    try {
      await db.collection(logsCol).insertMany(logDocs, { ordered: false });
      console.log(`                  ${logDocs.length} log entries inserted`);
    } catch (logErr) {
      totalLogsFailed += logDocs.length;
      console.warn(`   ⚠️  Log insert partial failure in batch ${i + 1}:`, logErr.message);
    }
  }

  // ── Summary ───────────────────────────────────────────────────────────────
  console.log('\n── Summary ──────────────────────────────────────────────────');
  console.log(`   Total eligible  : ${eligible.length}`);
  console.log(`   ✅ Updated       : ${totalUpdated}`);
  if (totalLogsFailed > 0) {
    console.log(`   ⚠️  Logs failed  : ${totalLogsFailed}`);
  } else {
    console.log(`   ✅ Logs inserted : ${totalUpdated}`);
  }
  console.log(`\n🎉 Done. All eligible enquiries are now "${NEW_STATUS}".`);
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

    const db = client.db(MONGO_DATABASE);

    // ── Resolve collection names ────────────────────────────────────────────
    const allNames   = (await db.listCollections().toArray()).map(c => c.name);

    const enquiryCol = allNames.find(n => n === 'enquiries')
                    || allNames.find(n => n.toLowerCase() === 'enquiries')
                    || 'enquiries';

    const logsCol    = allNames.find(n => n === 'enquiry_logs')
                    || allNames.find(n => n.toLowerCase() === 'enquiry_logs')
                    || 'enquiry_logs';

    console.log(`📂 Enquiry collection : "${enquiryCol}"`);
    console.log(`📂 Logs collection    : "${logsCol}"`);

    // =========================================================
    // STEP 1 — Always runs. Review the output before proceeding.
    // =========================================================
    await dryRun(db, enquiryCol);

    // =========================================================
    // STEP 2 — Uncomment the line below ONLY after reviewing
    //          the dry run output above and confirming it looks
    //          correct. Then re-run the script.
    // =========================================================
    // await execute(db, enquiryCol, logsCol);

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('\n🔌 MongoDB connection closed.');
  }
}

main();