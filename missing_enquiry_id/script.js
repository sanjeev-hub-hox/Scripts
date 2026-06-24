/**
 * find_orphaned_enquiry_ids.js
 *
 * Finds all enquiry_ids in the `admission` collection
 * that NO LONGER exist in the `enquiry` collection.
 *
 * Run: node find_orphaned_enquiry_ids.js
 */

const { MongoClient, ObjectId } = require('mongodb');
const fs                        = require('fs');

// ─── Connection ───────────────────────────────────────────────────────────────
const MONGO_URI      = 'mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm';
const MONGO_DATABASE = 'mdm';

// ─── Main ─────────────────────────────────────────────────────────────────────
async function main() {
  console.log('\n🔗 Connecting to: mdm @ 10.38.20.3:27017');

  const client = new MongoClient(MONGO_URI, {
    directConnection:         true,
    serverSelectionTimeoutMS: 10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected to MongoDB\n');

    const db = client.db(MONGO_DATABASE);

    // ── Step 1: Get all unique enquiry_ids from admission collection ──────────
    console.log('📥 Fetching all enquiry_ids from `admission` collection...');
    const admissionDocs = await db.collection('admission').find(
      { enquiry_id: { $exists: true, $ne: null } },
      { projection: { _id: 1, enquiry_id: 1 } }
    ).toArray();

    console.log(`   → Found ${admissionDocs.length} admission records with an enquiry_id\n`);

    if (admissionDocs.length === 0) {
      console.log('⚠️  No admission records found with enquiry_id. Exiting.');
      return;
    }

    // ── Step 2: Extract unique enquiry_ids (handle both ObjectId & string) ────
    const uniqueEnquiryIdMap = new Map(); // enquiry_id (string) → original value
    for (const doc of admissionDocs) {
      const raw = doc.enquiry_id;
      uniqueEnquiryIdMap.set(String(raw), raw);
    }

    const uniqueEnquiryIds = [...uniqueEnquiryIdMap.values()];
    console.log(`🔎 Unique enquiry_ids in admission: ${uniqueEnquiryIds.length}`);

    // ── Step 3: Convert to ObjectIds where possible for $in query ─────────────
    const objectIdList = [];
    const stringList   = [];

    for (const id of uniqueEnquiryIds) {
      try {
        objectIdList.push(new ObjectId(String(id)));
      } catch {
        stringList.push(String(id)); // not a valid ObjectId format
      }
    }

    // ── Step 4: Find which of those IDs actually exist in enquiry ─────────────
    console.log('🔍 Checking which enquiry_ids still exist in `enquiry` collection...');

    const existingEnquiries = await db.collection('enquiry').find(
      { _id: { $in: [...objectIdList, ...stringList] } },
      { projection: { _id: 1 } }
    ).toArray();

    const existingIdSet = new Set(existingEnquiries.map(e => String(e._id)));
    console.log(`   → ${existingIdSet.size} enquiry_ids still exist in enquiry collection`);

    // ── Step 5: Identify orphaned admission docs ───────────────────────────────
    const orphanedAdmissions = admissionDocs.filter(
      doc => !existingIdSet.has(String(doc.enquiry_id))
    );

    const orphanedEnquiryIds = [...new Set(
      orphanedAdmissions.map(doc => String(doc.enquiry_id))
    )];

    console.log(`\n🚨 Orphaned enquiry_ids (missing from enquiry): ${orphanedEnquiryIds.length}`);
    console.log(`   Admission records affected:                   ${orphanedAdmissions.length}\n`);

    if (orphanedEnquiryIds.length === 0) {
      console.log('✅ All enquiry_ids in admission have a matching enquiry record. Nothing is missing!');
      return;
    }

    // ── Step 6: Print results ─────────────────────────────────────────────────
    console.log('─'.repeat(60));
    console.log('Missing enquiry_ids:');
    console.log('─'.repeat(60));
    orphanedEnquiryIds.forEach((id, i) => console.log(`  ${i + 1}. ${id}`));
    console.log('─'.repeat(60));

    // ── Step 7: Save results to JSON file ─────────────────────────────────────
    const output = {
      summary: {
        total_admission_records:     admissionDocs.length,
        unique_enquiry_ids_in_admission: uniqueEnquiryIds.length,
        existing_in_enquiry:         existingIdSet.size,
        missing_from_enquiry:        orphanedEnquiryIds.length,
        affected_admission_records:  orphanedAdmissions.length,
        generated_at:                new Date().toISOString(),
      },
      missing_enquiry_ids: orphanedEnquiryIds,
      affected_admissions: orphanedAdmissions.map(doc => ({
        admission_id: String(doc._id),
        enquiry_id:   String(doc.enquiry_id),
      })),
    };

    const outputFile = 'orphaned_enquiry_ids.json';
    fs.writeFileSync(outputFile, JSON.stringify(output, null, 2));
    console.log(`\n💾 Full results saved to: ${outputFile}`);
    console.log('\n🎉 Done!');

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 Connection closed.');
  }
}

main();