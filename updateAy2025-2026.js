/**
 * enquiry_log_audit.js
 *
 * STEP 1 (always runs) : DRY RUN — classifies & prints all anomalous enquiries
 * STEP 2 (uncomment)   : EXECUTE — inserts "Admission for AY Closed" log + updates status
 *
 * Base Filters (applied to all 3 cases):
 *   - academic_year.id          = 3  (2025-26)
 *   - enquiry_stages[2].status  = "Closed"
 *   - enquiry_stages[7].status  = "Open" | "In Progress"
 *
 * Anomaly Cases:
 *   Case 1 → enquiry status = "Closed"  but NO "Enquiry closed" log exists
 *   Case 2 → "Enquiry closed" log exists but enquiry status is Open / In Progress
 *   Case 3 → "Enquiry closed" + "Enquiry reopened" logs both exist but status = "Closed"
 *
 * Usage:
 *   npm install mongodb
 *   node enquiry_log_audit.js
 */

const { MongoClient } = require('mongodb');

// ─── Connection Config ────────────────────────────────────────────────────────
const MONGO_HOST     = '10.40.0.15';
const MONGO_PORT     = 27017;
const MONGO_USERNAME = 'application-dev-user';
const MONGO_PASSWORD = 'ncKONqHpjryJ';
const MONGO_DATABASE = 'mdm';

const MONGO_URI = `mongodb://${MONGO_USERNAME}:${MONGO_PASSWORD}@${MONGO_HOST}:${MONGO_PORT}/${MONGO_DATABASE}`;

// ─── Constants ────────────────────────────────────────────────────────────────
const ENQUIRIES_COLLECTION = 'enquiries';
const LOGS_COLLECTION      = 'enquiry_logs';
const ACADEMIC_YEAR_ID     = 3;          // 2025-26
const CHUNK_SIZE           = 100;
const DONE_BY              = 'System';
const DONE_BY_ID           = -1;

// ─── Base filter for enquiries collection ─────────────────────────────────────
const BASE_FILTER = {
  'academic_year.id'        : ACADEMIC_YEAR_ID,
  'enquiry_stages.2.status' : 'Closed',
  'enquiry_stages.7.status' : { $in: ['Open', 'In Progress'] },
};

// ─── Helpers ──────────────────────────────────────────────────────────────────
function chunk(arr, size) {
  const out = [];
  for (let i = 0; i < arr.length; i += size) out.push(arr.slice(i, i + size));
  return out;
}

function printTable(label, enquiries) {
  console.log(`\n  ┌─ ${label} (${enquiries.length} record/s) ${'─'.repeat(Math.max(0, 44 - label.length))}┐`);
  if (enquiries.length === 0) {
    console.log('  │  (none)');
  } else {
    console.log('   #     | Enquiry Number        | Current Status');
    console.log('  -------|----------------------|-------------------------------');
    enquiries.slice(0, 20).forEach((e, i) => {
      const num    = String(i + 1).padEnd(6);
      const enqNo  = (e.enquiry_number || 'N/A').padEnd(21);
      const status = e.current_status || 'N/A';
      console.log(`   ${num} | ${enqNo}| ${status}`);
    });
    if (enquiries.length > 20) {
      console.log(`\n  ... and ${enquiries.length - 20} more (preview capped at 20 rows)`);
    }
  }
  console.log('');
}

// ─────────────────────────────────────────────────────────────────────────────
//  Fetch all base enquiries + their log events in bulk (single aggregation)
// ─────────────────────────────────────────────────────────────────────────────
async function fetchEnquiriesWithLogs(db) {
  // 1. Get all matching enquiries
  const enquiries = await db.collection(ENQUIRIES_COLLECTION)
    .find(BASE_FILTER, { projection: { _id: 1, enquiry_number: 1, status: 1 } })
    .toArray();

  if (enquiries.length === 0) return [];

  // 2. Bulk fetch relevant log events for all enquiry _ids in one aggregation
  const enquiryIds = enquiries.map(e => e._id);

  const logGroups = await db.collection(LOGS_COLLECTION).aggregate([
    {
      $match: {
        enquiry_id : { $in: enquiryIds },
        event      : { $in: ['Enquiry created', 'Enquiry closed', 'Enquiry reopened'] },
      },
    },
    {
      $group: {
        _id    : '$enquiry_id',
        events : { $addToSet: '$event' },
      },
    },
  ]).toArray();

  // 3. Map to { enquiry_id_string → Set of events }
  const logMap = {};
  for (const g of logGroups) {
    logMap[g._id.toString()] = new Set(g.events);
  }

  // 4. Attach log events to each enquiry
  return enquiries.map(enq => ({
    ...enq,
    log_events: logMap[enq._id.toString()] || new Set(),
  }));
}

// ─────────────────────────────────────────────────────────────────────────────
//  Classify into 3 anomaly buckets
// ─────────────────────────────────────────────────────────────────────────────
function classifyAnomalies(enquiries) {
  const result = {
    case1_no_closed_log:             [],
    case2_closed_log_but_open:       [],
    case3_reopened_but_still_closed: [],
  };

  for (const enq of enquiries) {
    const hasClosed   = enq.log_events.has('Enquiry closed');
    const hasReopened = enq.log_events.has('Enquiry reopened');
    const isClosedStatus = enq.status === 'Closed';
    const isOpenStatus   = ['Open', 'In Progress'].includes(enq.status);

    const record = {
      _id            : enq._id,
      enquiry_number : enq.enquiry_number,
      current_status : enq.status,
    };

    // Case 1: status=Closed but no "Enquiry closed" log
    if (isClosedStatus && !hasClosed) {
      result.case1_no_closed_log.push(record);
    }

    // Case 2: "Enquiry closed" log exists but status is Open/In Progress
    if (hasClosed && isOpenStatus) {
      result.case2_closed_log_but_open.push(record);
    }

    // Case 3: Both closed+reopened logs exist but status is still Closed
    if (hasClosed && hasReopened && isClosedStatus) {
      result.case3_reopened_but_still_closed.push(record);
    }
  }

  return result;
}

// ─────────────────────────────────────────────────────────────────────────────
//  STEP 1 — DRY RUN
//  Fetches, classifies, and prints all anomalous enquiries. No DB writes.
// ─────────────────────────────────────────────────────────────────────────────
async function dryRun(db) {
  console.log('\n┌──────────────────────────────────────────────────────────┐');
  console.log('│  STEP 1 — DRY RUN  (no changes will be made)            │');
  console.log('└──────────────────────────────────────────────────────────┘');
  console.log(`\n  Base Filters:`);
  console.log(`    • academic_year.id         = ${ACADEMIC_YEAR_ID}  (2025-26)`);
  console.log(`    • enquiry_stages[2].status = "Closed"`);
  console.log(`    • enquiry_stages[7].status = "Open" | "In Progress"\n`);

  const enquiries = await fetchEnquiriesWithLogs(db);
  console.log(`  ✅ Total enquiries matching base filters : ${enquiries.length}`);

  if (enquiries.length === 0) {
    console.log('\n  ℹ️  No eligible records found. Nothing to update.');
    return;
  }

  const anomalies = classifyAnomalies(enquiries);

  const totalAnomalies =
    anomalies.case1_no_closed_log.length +
    anomalies.case2_closed_log_but_open.length +
    anomalies.case3_reopened_but_still_closed.length;

  // ── Print per-case tables ─────────────────────────────────────────────────
  console.log('\n' + '─'.repeat(62));
  console.log('  ANOMALY REPORT');
  console.log('─'.repeat(62));

  printTable(
    'CASE 1 — status=Closed but NO "Enquiry closed" log',
    anomalies.case1_no_closed_log
  );

  printTable(
    'CASE 2 — "Enquiry closed" log exists but status is Open/In Progress',
    anomalies.case2_closed_log_but_open
  );

  printTable(
    'CASE 3 — "Enquiry closed"+"Enquiry reopened" logs exist but status=Closed',
    anomalies.case3_reopened_but_still_closed
  );

  console.log('─'.repeat(62));
  console.log(`  TOTAL ANOMALIES FOUND : ${totalAnomalies}`);
  console.log('─'.repeat(62));
  console.log('\n  👉 If the above records look correct, uncomment the');
  console.log('     execute() call at the bottom and re-run the script.\n');
}

// ─────────────────────────────────────────────────────────────────────────────
//  STEP 2 — EXECUTE
//  For each anomaly bucket:
//    a) Insert "Admission for AY Closed" log into enquiry_logs
//    b) Set status = "Closed" on the enquiry document
//  Runs in batches of CHUNK_SIZE.
// ─────────────────────────────────────────────────────────────────────────────
async function execute(db) {
  console.log('\n┌──────────────────────────────────────────────────────────┐');
  console.log('│  STEP 2 — EXECUTE  (changes will be committed)          │');
  console.log('└──────────────────────────────────────────────────────────┘');

  const enquiries = await fetchEnquiriesWithLogs(db);

  if (enquiries.length === 0) {
    console.log('\n  ℹ️  No eligible records found. Nothing to update.');
    return;
  }

  const anomalies = classifyAnomalies(enquiries);

  const jobs = [
    { list: anomalies.case1_no_closed_log,             label: 'Case1_NoClosedLog'        },
    { list: anomalies.case2_closed_log_but_open,       label: 'Case2_ClosedLogButOpen'    },
    { list: anomalies.case3_reopened_but_still_closed, label: 'Case3_ReopenedButClosed'   },
  ];

  let grandTotalUpdated = 0;
  let grandTotalLogs    = 0;
  let grandTotalFailed  = 0;
  const now = new Date();

  for (const job of jobs) {
    if (job.list.length === 0) {
      console.log(`\n  ↳ [${job.label}] — No records to fix. Skipping.`);
      continue;
    }

    console.log(`\n  ► [${job.label}] — Fixing ${job.list.length} enquiries...`);

    const batches = chunk(job.list, CHUNK_SIZE);

    for (let i = 0; i < batches.length; i++) {
      const batch = batches[i];
      const ids   = batch.map(e => e._id);

      // a) Update enquiry status → "Closed"
      const updateResult = await db.collection(ENQUIRIES_COLLECTION).updateMany(
        { _id: { $in: ids } },
        {
          $set: {
            status     : 'Closed',
            updated_at : now,
          },
        }
      );
      grandTotalUpdated += updateResult.modifiedCount;

      // b) Insert "Admission for AY Closed" log for each enquiry in the batch
      const logDocs = batch.map(enq => ({
        enquiry_id     : enq._id,
        event_type     : 'Enquiry',
        event_sub_type : 'Enquiry Action',
        event          : 'Admission for AY Closed',
        log_data       : {
          previous_status : enq.current_status,
          new_status      : 'Closed',
          reason          : 'Audit fix — anomaly detected by log audit script',
          anomaly_case    : job.label,
        },
        created_by     : DONE_BY,
        created_by_id  : DONE_BY_ID,
        created_at     : now,
        updatedAt      : now,
        __v            : 0,
      }));

      try {
        await db.collection(LOGS_COLLECTION).insertMany(logDocs, { ordered: false });
        grandTotalLogs += logDocs.length;
        console.log(`    Batch ${i + 1}/${batches.length} : ${updateResult.modifiedCount} updated, ${logDocs.length} logs inserted`);
      } catch (logErr) {
        grandTotalFailed += logDocs.length;
        console.warn(`    ⚠️  Batch ${i + 1} log insert partial failure: ${logErr.message}`);
      }
    }
  }

  // ── Final Summary ─────────────────────────────────────────────────────────
  console.log('\n' + '─'.repeat(62));
  console.log('  EXECUTION SUMMARY');
  console.log('─'.repeat(62));
  console.log(`  ✅ Enquiries updated        : ${grandTotalUpdated}`);
  console.log(`  ✅ Log entries inserted      : ${grandTotalLogs}`);
  if (grandTotalFailed > 0) {
    console.log(`  ⚠️  Log insert failures      : ${grandTotalFailed}`);
  }
  console.log('\n  🎉 Done. All anomalous enquiries have been closed.\n');
}

// ─────────────────────────────────────────────────────────────────────────────
//  Main
// ─────────────────────────────────────────────────────────────────────────────
async function main() {
  console.log(`\n🔗 Connecting to MongoDB at ${MONGO_HOST}:${MONGO_PORT}...`);

  const client = new MongoClient(MONGO_URI, {
    directConnection        : true,
    serverSelectionTimeoutMS: 10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected\n');

    const db = client.db(MONGO_DATABASE);

    // =========================================================
    // STEP 1 — Always runs first.
    //          Review the printed tables before proceeding.
    // =========================================================
    await dryRun(db);

    // =========================================================
    // STEP 2 — Uncomment ONLY after reviewing the dry run output
    //          above and confirming the records look correct.
    //          Then re-run the script to apply fixes.
    // =========================================================
    // await execute(db);

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 MongoDB connection closed.');
  }
}

main();