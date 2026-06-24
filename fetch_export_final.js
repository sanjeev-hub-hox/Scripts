/**
 * fetch_export_final.js
 *
 * Fetches Enquiry records where stage "Admitted or Provisional Approval" = "In Progress"
 * joined with Admission collection, exported to Excel.
 */

require('dotenv').config();
const { MongoClient } = require('mongodb');
const { execSync }    = require('child_process');
const fs              = require('fs');
const path            = require('path');
const os              = require('os');

// ─── Connection ───────────────────────────────────────────────────────────────
const MONGO_URI      = 'mongodb://application-prod-user:bClJrfvvrseN@10.38.20.3:27017/mdm';
const MONGO_DATABASE = 'mdm';

// ─── Helpers ──────────────────────────────────────────────────────────────────
const safeStr  = (v) => (v == null ? '' : String(v));
const safeDate = (v) => (v ? new Date(v).toISOString().split('T')[0] : '');
const safeBool = (v) => (v == null ? '' : v ? 'Yes' : 'No');

function flattenRecord(record) {
  const student   = record.student_details                      || {};
  const father    = record.parent_details?.father_details       || {};
  const mother    = record.parent_details?.mother_details       || {};
  const guardian  = record.parent_details?.guardian_details     || {};
  const address   = record.residential_details?.current_address || {};
  const medical   = record.medical_details                      || {};
  const existing  = record.existing_school_details              || {};
  const admission = record.admission_details                    || {};

  const stages   = (record.enquiry_stages || [])
    .map(s => `${s.stage_name}: ${s.status}`).join(' | ');
  const subjects = (admission.subject_details || [])
    .map(s => s.subject_name).filter(Boolean).join(', ');

  return {
    // ── Enquiry ───────────────────────────────────────────────────────────────
    enquiry_id:                safeStr(record._id),
    enquiry_number:            safeStr(record.enquiry_number),
    enquiry_date:              safeDate(record.enquiry_date),
    academic_year:             safeStr(record.academic_year?.value),
    status:                    safeStr(record.status),
    school_location:           safeStr(record.school_location?.value),
    assigned_to:               safeStr(record.assigned_to),
    enquiry_type:              safeStr(record.other_details?.enquiry_type),
    enquiry_mode:              safeStr(record.enquiry_mode?.value),
    enquiry_source_type:       safeStr(record.enquiry_source_type?.value),
    enquiry_source:            safeStr(record.enquiry_source?.value),
    enquiry_sub_source:        safeStr(record.enquiry_sub_source?.value),
    board:                     safeStr(record.board?.value),
    brand:                     safeStr(record.brand?.value),
    course:                    safeStr(record.course?.value),
    stream:                    safeStr(record.stream?.value),
    shift:                     safeStr(record.shift?.value),
    is_registered:             safeBool(record.is_registered),
    registration_fees_paid:    safeBool(record.registration_fees_paid),
    enquiry_stages:            stages,
    parent_enquiry_number:     safeStr(record.parent_enquiry_number),
    created_by:                safeStr(record.created_by?.user_name),
    created_at:                safeDate(record.created_at),
    updated_at:                safeDate(record.updated_at),
    next_follow_up_at:         safeDate(record.next_follow_up_at),
    // ── Student ───────────────────────────────────────────────────────────────
    student_first_name:        safeStr(student.first_name),
    student_last_name:         safeStr(student.last_name),
    student_grade:             safeStr(student.grade?.value),
    student_gender:            safeStr(student.gender?.value),
    student_dob:               safeStr(student.dob),
    student_enrolment_number:  safeStr(student.enrolment_number),
    student_global_id:         safeStr(student.global_id),
    student_aadhar:            safeStr(student.aadhar),
    student_religion:          safeStr(student.religion),
    student_nationality:       safeStr(student.nationality),
    student_mother_tongue:     safeStr(student.mother_tongue),
    student_blood_group:       safeStr(medical.blood_group),
    // ── Previous School ───────────────────────────────────────────────────────
    prev_school_name:          safeStr(existing.name),
    prev_school_board:         safeStr(existing.board?.value),
    prev_school_grade:         safeStr(existing.grade?.value),
    prev_school_year:          safeStr(existing.academic_year?.value),
    // ── Father ────────────────────────────────────────────────────────────────
    father_first_name:         safeStr(father.first_name),
    father_last_name:          safeStr(father.last_name),
    father_mobile:             safeStr(father.mobile),
    father_email:              safeStr(father.email),
    father_global_id:          safeStr(father.global_id),
    father_occupation:         safeStr(father.occupation),
    father_qualification:      safeStr(father.qualification),
    // ── Mother ────────────────────────────────────────────────────────────────
    mother_first_name:         safeStr(mother.first_name),
    mother_last_name:          safeStr(mother.last_name),
    mother_mobile:             safeStr(mother.mobile),
    mother_email:              safeStr(mother.email),
    mother_global_id:          safeStr(mother.global_id),
    mother_occupation:         safeStr(mother.occupation),
    // ── Guardian ──────────────────────────────────────────────────────────────
    guardian_first_name:       safeStr(guardian.first_name),
    guardian_last_name:        safeStr(guardian.last_name),
    guardian_mobile:           safeStr(guardian.mobile),
    guardian_relationship:     safeStr(guardian.relationship_with_child),
    // ── Address ───────────────────────────────────────────────────────────────
    address_house:             safeStr(address.house),
    address_street:            safeStr(address.street),
    address_city:              safeStr(address.city),
    address_state:             safeStr(address.state),
    address_pin:               safeStr(address.pin_code),
    address_country:           safeStr(address.country),
    // ── Medical ───────────────────────────────────────────────────────────────
    was_hospitalised:          safeBool(medical.was_hopitalised === 'true'),
    has_disability:            safeBool(medical.has_physical_disability === 'true'),
    has_allergy:               safeBool(medical.has_allergy === 'true'),
    has_medical_history:       safeBool(medical.has_medical_history === 'true'),
    has_learning_needs:        safeBool(medical.has_learning_needs === 'true'),
    // ── Admission ─────────────────────────────────────────────────────────────
    admission_id:              safeStr(admission._id),
    enrolment_number:          safeStr(admission.enrolment_number),
    gr_number:                 safeStr(admission.gr_number),
    student_id:                safeStr(admission.student_id),
    admission_approval_status: safeStr(admission.admission_approval_status),
    is_admitted:               safeBool(admission.is_admitted),
    admission_fees_paid:       safeBool(admission.admission_fees_paid),
    admitted_at:               safeDate(admission.admitted_at),
    total_amount:              admission.total_amount ?? 0,
    opted_for_transport:       safeBool(admission.opted_for_transport),
    opted_for_cafeteria:       safeBool(admission.opted_for_cafeteria),
    opted_for_hostel:          safeBool(admission.opted_for_hostel),
    opted_for_kids_club:       safeBool(admission.opted_for_kids_club),
    opted_for_psa:             safeBool(admission.opted_for_psa),
    opted_for_summer_camp:     safeBool(admission.opted_for_summer_camp),
    subjects:                  subjects,
  };
}

// ─── Main ─────────────────────────────────────────────────────────────────────
async function main() {
  console.log(`\n🔗 Connecting to: mdm @ 10.38.20.3:27017`);

  const client = new MongoClient(MONGO_URI, {
    directConnection:            true,
    serverSelectionTimeoutMS:    10000,
  });

  try {
    await client.connect();
    await client.db(MONGO_DATABASE).command({ ping: 1 });
    console.log('✅ Connected to MongoDB\n');

    const db = client.db(MONGO_DATABASE);

    console.log('🔍 Fetching enquiries where:');
    console.log('   enquiry_stages.stage_name = "Admitted or Provisional Approval"');
    console.log('   enquiry_stages.status     = "In Progress"\n');

    const results = await db.collection('enquiry').aggregate([

      // ── Step 1: Filter by stage name + status using $elemMatch ───────────
      // $elemMatch ensures BOTH conditions apply to the SAME array element
      // (prevents cross-element matching that dot-notation alone can cause)
      {
        $match: {
          enquiry_stages: {
            $elemMatch: {
              stage_name: 'Admitted or Provisional Approval',
              status:     'In Progress',
            },
          },
        },
      },

      // {
      //   $lookup: {
      //     from: 'Admission',
      //     let: { enquiryId: '$_id' },
      //     pipeline: [
      //       { $match: { $expr: { $eq: ['$enquiry_id', '$$enquiryId'] } } }
      //     ],
      //     as: 'admission_details',
      //   },
      // },
      // { $match: { 'admission_details.0': { $exists: true } } },

      // ── Step 4: Flatten (one row per admission) ───────────────────────────
      // { $unwind: '$admission_details' },

    ]).toArray();

    console.log(`✅ ${results.length} records matched\n`);

    if (results.length === 0) {
      console.log('⚠️  No records found with those stage conditions.');
      console.log('   → Check that "In Progress" is the exact status value in your DB');
      return;
    }

    const flat = results.map(flattenRecord);

    const tmpJson = path.join(os.tmpdir(), 'mongo_export_data.json');
    fs.writeFileSync(tmpJson, JSON.stringify(flat, null, 2));
    console.log(`📝 ${flat.length} records written to temp JSON`);

    console.log('📊 Generating Excel...');
    const pyScript = path.join(__dirname, 'generate_excel_final.py');
    execSync(`python3 "${pyScript}"`, { stdio: 'inherit' });

    console.log('\n🎉 Done! File saved: enquiry_admissions_export.xlsx');

  } catch (err) {
    console.error('❌ Error:', err.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 Connection closed.');
  }
}

main();