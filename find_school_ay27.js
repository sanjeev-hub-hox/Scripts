const axios = require("axios");

const ENQUIRIES = [{
  "_id": {
    "$oid": "69e195c3d16057e0b065db68"
  },
  "enquiry_number": "IN260000114999"
},
{
  "_id": {
    "$oid": "69dcb209a272ea48e56efc2c"
  },
  "enquiry_number": "IN260000113597"
},
{
  "_id": {
    "$oid": "69dc36db6a325dcac03472ec"
  },
  "enquiry_number": "IN260000113335"
},
{
  "_id": {
    "$oid": "69db57440f18623875e59925"
  },
  "enquiry_number": "IN260000113238"
},
{
  "_id": {
    "$oid": "69d860f842ded63653b38c9b"
  },
  "enquiry_number": "IN260000112483"
},
{
  "_id": {
    "$oid": "69d676797b81ca2ebdd39875"
  },
  "enquiry_number": "IN260000112040"
},
{
  "_id": {
    "$oid": "69d676327b81ca2ebdd39845"
  },
  "enquiry_number": "IN260000112039"
},
{
  "_id": {
    "$oid": "69d5c19264e60f385c6b2c45"
  },
  "enquiry_number": "IN260000111670"
},
{
  "_id": {
    "$oid": "69d38e793b34d13d434946c3"
  },
  "enquiry_number": "IN260000111077"
},
{
  "_id": {
    "$oid": "69d341fc61a64cb4748e6bea"
  },
  "enquiry_number": "IN260000110822"
},
{
  "_id": {
    "$oid": "69d0cce438edbb97213ff655"
  },
  "enquiry_number": "IN260000110195"
},
{
  "_id": {
    "$oid": "69ca362d848fddd42257c4ab"
  },
  "enquiry_number": "IN260000107492"
},
{
  "_id": {
    "$oid": "69c9e54176d96c7cda969ff3"
  },
  "enquiry_number": "IN260000107242"
},
{
  "_id": {
    "$oid": "69c22b9679545f6a87470aee"
  },
  "enquiry_number": "IN260000104849"
},
{
  "_id": {
    "$oid": "698177dcbeda87e2c2e77dcd"
  },
  "enquiry_number": "IN260000085761"
},
{
  "_id": {
    "$oid": "6954ef17eba58369e63ab2ed"
  },
  "enquiry_number": "IN250000077256"
},
{
  "_id": {
    "$oid": "692a9084d056d8ddbe9d89dc"
  },
  "enquiry_number": "IN250000064630"
},
{
  "_id": {
    "$oid": "6929409de80dc1e539fa6083"
  },
  "enquiry_number": "IN250000064237"
},
{
  "_id": {
    "$oid": "691aa2e544890bb652fda3eb"
  },
  "enquiry_number": "IN250000060040"
},
{
  "_id": {
    "$oid": "68e7829d8d3ec7c8037c6e52"
  },
  "enquiry_number": "IN250000047772"
},
{
  "_id": {
    "$oid": "68dd16e3044dca3d4c1f5b40"
  },
  "enquiry_number": "IN250000045928"
},
{
  "_id": {
    "$oid": "68da0a61831ef062e161ec1b"
  },
  "enquiry_number": "IN250000045344"
},
{
  "_id": {
    "$oid": "68c1461040f1d9c2dc14efa4"
  },
  "enquiry_number": "IN250000040527"
},
{
  "_id": {
    "$oid": "68c106bec1ae6ffd89cadc3e"
  },
  "enquiry_number": "IN250000040380"
},
{
  "_id": {
    "$oid": "68abfef0c89eb7842691558a"
  },
  "enquiry_number": "IN250000037166"
},
{
  "_id": {
    "$oid": "68a1d4e781b7db82502e8dae"
  },
  "enquiry_number": "IN250000036104"
},
{
  "_id": {
    "$oid": "688f941493d8b8d8880e54c7"
  },
  "enquiry_number": "IN250000034110"
},
{
  "_id": {
    "$oid": "688484636515d31436fc70eb"
  },
  "enquiry_number": "IN250000033110"
},
{
  "_id": {
    "$oid": "686b7a513ccf9b76cf85011a"
  },
  "enquiry_number": "IN250000030598"
},
{
  "_id": {
    "$oid": "686b74e778e3d1a77c128af4"
  },
  "enquiry_number": "IN250000030590"
},
{
  "_id": {
    "$oid": "685e89cb6adf1c821da6a4ee"
  },
  "enquiry_number": "IN250000029142"
},
{
  "_id": {
    "$oid": "684bc2a28bee33a8145bee81"
  },
  "enquiry_number": "IN250000025744"
},
{
  "_id": {
    "$oid": "68491bdc6fa86cbdab0da85c"
  },
  "enquiry_number": "IN250000025250"
},
{
  "_id": {
    "$oid": "683f0b1e904b4bcdaa8e6fdd"
  },
  "enquiry_number": "IN250000023705"
},
{
  "_id": {
    "$oid": "683a2ab022fe067d4aaf2d9b"
  },
  "enquiry_number": "IN250000022828"
},
{
  "_id": {
    "$oid": "68381f1d7875830fb2ccad88"
  },
  "enquiry_number": "IN250000022515"
},
{
  "_id": {
    "$oid": "68306650540a7cf7028e313f"
  },
  "enquiry_number": "IN250000021252"
},
{
  "_id": {
    "$oid": "68246d57ead7b769e79324c1"
  },
  "enquiry_number": "IN250000018641"
},
{
  "_id": {
    "$oid": "6810c4a999269eb17e5a470e"
  },
  "enquiry_number": "IN250000015636"
},
{
  "_id": {
    "$oid": "67daae049a81af170818981d"
  },
  "enquiry_number": "IN250000004014"
},
{
  "_id": {
    "$oid": "67bc84284895eff05e07c3e4"
  },
  "enquiry_number": "VK48-INQNO5668"
},
{
  "_id": {
    "$oid": "67bc9a314895eff05e08390b"
  },
  "enquiry_number": "VH48-INQNO6937"
},
{
  "_id": {
    "$oid": "67bc988c4895eff05e082f52"
  },
  "enquiry_number": "VK41-INQNO15427"
},
{
  "_id": {
    "$oid": "67bc7e284895eff05e07a853"
  },
  "enquiry_number": "VO15138-INQNO4581"
},
{
  "_id": {
    "$oid": "67bc92724895eff05e080d26"
  },
  "enquiry_number": "VK41-INQNO15065"
}]

const TOKEN = "eyJhbGciOiJSUzI1NiIsInR5cCIgOiAiSldUIiwia2lkIiA6ICJOV01uNDNhNmxPcnU4Y1Z2Nkp5dUdXUUtyYzdIOXVJQnRvaThjUHdYeWhnIn0.eyJleHAiOjE3NzY0MjkxNzQsImlhdCI6MTc3NjQyNzM3NCwianRpIjoiYmM0NDA0YmYtY2NmNC00M2IzLWE2YjktODIzNWQxMTNlMGI4IiwiaXNzIjoiaHR0cHM6Ly9nYXRld2F5LmFtcGVyc2FuZGdyb3VwLmluL3JlYWxtcy9hbXBlcnNhbmQtaW50ZXJuYWwiLCJhdWQiOiJhY2NvdW50Iiwic3ViIjoiOTZlZGVlM2ItMTIxMC00NjZlLTg2MzQtOGQ2OTFmYjAwYjBkIiwidHlwIjoiQmVhcmVyIiwiYXpwIjoiaHViYmxlb3Jpb24tYWRtaW4tcGFuZWwiLCJzZXNzaW9uX3N0YXRlIjoiNzE5Nzc3MWQtYWYzYS00YjkxLTljNjUtMzBkOGY3ZGMwMWZhIiwiYWNyIjoiMSIsImFsbG93ZWQtb3JpZ2lucyI6WyJodHRwczovL2FkbWluLXBhbmVsLWh1YmJsZW9yaW9uLmh1YmJsZWhveC5jb20iXSwicmVhbG1fYWNjZXNzIjp7InJvbGVzIjpbImRlZmF1bHQtcm9sZXMtYWQtaW50cmVncmF0aW9uLXRlc3QiLCJvZmZsaW5lX2FjY2VzcyIsInVtYV9hdXRob3JpemF0aW9uIl19LCJyZXNvdXJjZV9hY2Nlc3MiOnsiYWNjb3VudCI6eyJyb2xlcyI6WyJtYW5hZ2UtYWNjb3VudCIsIm1hbmFnZS1hY2NvdW50LWxpbmtzIiwidmlldy1wcm9maWxlIl19fSwic2NvcGUiOiJwcm9maWxlIGVtYWlsIGN1c3RvbVRva2VuU2NvcGUiLCJzaWQiOiI3MTk3NzcxZC1hZjNhLTRiOTEtOWM2NS0zMGQ4ZjdkYzAxZmEiLCJyZWFsbUZsYWciOiJpbnRlcm5hbCIsInBob25lTnVtYmVyIjoiOTY5OTg5MTQyMCIsImVtYWlsX3ZlcmlmaWVkIjpmYWxzZSwibWFuYWdlciI6IkNOPVJvaGFuIFRoYWxlLE9VPVRlc3QgT1UsT1U9VXNlcnMsT1U9SVQsT1U9VkVSVEVYLERDPXZpYmd5b3JzY2hvb2xzLERDPWNvbSIsIm5hbWUiOiJQUzEiLCJkZXNpZ25hdGlvbiI6IlRlc3QgU1NPIiwicHJlZmVycmVkX3VzZXJuYW1lIjoicHMxIiwiZ2l2ZW5fbmFtZSI6IlBTMSIsImVtYWlsIjoicHMxQHZnb3Mub3JnIn0.SfeHli_PU74VB3kpWeS8K-1GoNtaN0HozBvCAdPVFie1_-GCdu3fxw-ir_3NorRhF6NCGb41bYZkw1akT16KILKdHZ10t3-5TWAqVvIBVYX1mmq_4JyxLX61OtqEHg749uQD208GmW2ZK0gorvyXQWreHU8uO7ZW4oXszVbdYuYLOEWWAyKmc8iVes1_bfVyjQkbLzaxNvYpRM5S1RnJhlRIlI3Uoy_Ok_fOnRpGTzPRfvUlCoc8u-DG7V3W6B4GP6xe-8FNhMmu-nPmskFNDAeFhdLzF3qbB4aqY1gaA2tkxcO_uFXUn0TGWqosv1mXlv-fqgDSMhQVhpkVYNfZtw";
const MDM_TOKEN = "daab45fc5eeed66cf456080a8300a68ca564b924891e154f5f36c80438873b6e70932225dac1bdf9e9e60e82bba5edbf4130ddcf9722ed148d5952a5bb059a514375393817e57c43d97a85dfca549a53a61e080f3eb57d18bf4555bee35b71d19e591649c45b2c2d93018930d9cab082a9a85bb888ab0aed2ccb9f1119e53933";
const MARKETING_URL = "https://marketing-backend-1032326496689.asia-south1.run.app/marketing";
const BASE_URL = "https://mdm-strapi.ampersandgroup.in/api";
const ACADEMIC_YEAR_ID = 27;

const schoolIdCache = {};

async function getEnquiryDetails(enquiryId) {
  try {
    const res = await axios.get(`${MARKETING_URL}/enquiry/${enquiryId}`, {
      headers: { Authorization: `Bearer ${TOKEN}` }
    });
    return res.data.data;
  } catch (err) {
    console.error(`❌ Error fetching enquiry ${enquiryId}:`, err.message);
    return null;
  }
}

async function getSchoolIdByName(schoolName) {
  if (!schoolName) return null;
  if (schoolIdCache[schoolName] !== undefined) return schoolIdCache[schoolName];

  try {
    const res = await axios.get(`${BASE_URL}/ac-schools`, {
      params: {
        "filters[name][$containsi]": schoolName,
        "filters[academic_year_id][$eq]": ACADEMIC_YEAR_ID
      },
      headers: { Authorization: `Bearer ${MDM_TOKEN}` }
    });

    const schools = res.data?.data;
    if (!schools || schools.length === 0) {
      console.warn(`⚠️  No school found for: "${schoolName}" in AY ${ACADEMIC_YEAR_ID}`);
      schoolIdCache[schoolName] = null;
      return null;
    }

    const schoolId = schools[0].id;
    schoolIdCache[schoolName] = schoolId;
    return schoolId;

  } catch (err) {
    console.error(`❌ Error fetching school ID for "${schoolName}":`, err.message);
    schoolIdCache[schoolName] = null;
    return null;
  }
}

async function extractFields(data) {
  const schoolName = data?.school_location?.value;
  const oldSchoolId = data?.school_location?.id;         // ← old school_id from enquiry
  const newSchoolId = await getSchoolIdByName(schoolName); // ← new school_id from MDM AY 27

  // Log the mapping clearly
  console.log(`🔁 School ID Mapping:`);
  console.log(`   School Name : ${schoolName}`);
  console.log(`   Old ID (AY26): ${oldSchoolId}`);
  console.log(`   New ID (AY27): ${newSchoolId}`);

  return {
    school_id: newSchoolId,
    old_school_id: oldSchoolId,
    school_name: schoolName,
    grade_id: data?.student_details?.grade?.id,
    board_id: data?.board_id || 4,
    course_id: data?.course_id || 5,
    shift_id: 3
  };
}

function isValid(fields) {
  return (
    fields.school_id &&
    fields.grade_id &&
    fields.board_id &&
    fields.course_id &&
    fields.shift_id
  );
}

async function getFees(data) {
  try {
    const fields = await extractFields(data);

    if (!isValid(fields)) {
      console.log("❌ Skipping due to missing fields:", fields);
      return { fees: [], fields };
    }

    const operator = buildOperator(fields);
    console.log("📦 Operator:", operator);
    console.log("\n");

    const res = await axios.post(
      `${BASE_URL}/ac-schools/search-school-fees`,
      { operator },
      {
        headers: {
          Authorization: `Bearer ${MDM_TOKEN}`,
          "Content-Type": "application/json"
        }
      }
    );

    return { fees: res.data?.schoolFees || [], fields };

  } catch (err) {
    console.error("❌ Fees API Error:", err.response?.data || err.message);
    return { fees: [], fields: null };
  }
}

function buildOperator(f) {
  return `school_id = ${f.school_id} AND academic_year_id = ${ACADEMIC_YEAR_ID} AND grade_id = ${f.grade_id} AND board_id = ${f.board_id} AND shift_id = ${f.shift_id} AND course_id = ${f.course_id} AND fee_type_id IN (12,1,17,9) AND publish_start_date <= current_date AND publish_end_date >= current_date AND (admission_type_id = 1 OR admission_type_id IS NULL)`;
}

async function processEnquiries() {
  const noFeesList = [];
  const schoolIdMappingSummary = []; // ← collects all mappings for final summary table

  for (const enquiry of ENQUIRIES) {
    console.log(`\n🔄 Processing ${enquiry.enquiry_number} (${enquiry._id.$oid})`);

    const details = await getEnquiryDetails(enquiry._id.$oid);
    if (!details) continue;

    const { fees, fields } = await getFees(details);

    // Track the mapping for summary
    if (fields) {
      schoolIdMappingSummary.push({
        enquiry_number: enquiry.enquiry_number,
        school_name: fields.school_name || "Unknown",
        old_school_id: fields.old_school_id ?? "N/A",
        new_school_id: fields.school_id ?? "NOT FOUND"
      });
    }

    if (!fees || fees.length === 0) {
      noFeesList.push({
        enquiry_number: enquiry.enquiry_number,
        school_name: fields?.school_name || "Unknown",
        old_school_id: fields?.old_school_id ?? "N/A",
        new_school_id: fields?.school_id ?? "NOT FOUND"
      });
    }
  }

  // Print school ID mapping summary
  console.log("\n=== School ID Mapping (Old AY26 → New AY27) ===");
  console.table(schoolIdMappingSummary);

  return noFeesList;
}

// Run
(async () => {
  const result = await processEnquiries();

  console.log("\n=== Enquiries with NO FEES ===");
  console.table(result);
})();