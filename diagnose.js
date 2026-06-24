// diagnose.js
require('dotenv').config();
const { MongoClient } = require('mongodb');

const MONGO_URI      = 'mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm';
const MONGO_DATABASE = 'mdm';

async function main() {
  const client = new MongoClient(MONGO_URI, { directConnection: true, serverSelectionTimeoutMS: 10000 });
  try {
    await client.connect();
    console.log('✅ Connected\n');
    const db = client.db(MONGO_DATABASE);

    // 1. All distinct stage_name values
    console.log('── All stage_name values ──');
    const stageNames = await db.collection('enquiry').distinct('enquiry_stages.stage_name');
    console.log(stageNames);

    // 2. All distinct status values
    console.log('\n── All status values ──');
    const statusValues = await db.collection('enquiry').distinct('enquiry_stages.status');
    console.log(statusValues);

    // 3. Count per status for "Admitted or Provisional Approval" stage
    console.log('\n── Status breakdown for "Admitted or Provisional Approval" ──');
    const breakdown = await db.collection('Enquiry').aggregate([
      { $unwind: '$enquiry_stages' },
      { $match: { 'enquiry_stages.stage_name': 'Admitted or Provisional Approval' } },
      { $group: { _id: '$enquiry_stages.status', count: { $sum: 1 } } },
    ]).toArray();
    console.log(breakdown);

    // 4. Total docs in Enquiry collection
    console.log('\n── Total docs in Enquiry collection ──');
    const total = await db.collection('Enquiry').countDocuments();
    console.log(total);

    // 5. List all collection names (verify correct collection name)
    console.log('\n── Collections in DB ──');
    const collections = await db.listCollections().toArray();
    console.log(collections.map(c => c.name));

  } finally {
    await client.close();
    console.log('\n🔌 Closed');
  }
}

main();