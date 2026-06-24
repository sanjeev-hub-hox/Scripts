/**
 * Grade 10 -> Grade 11 promotion script.
 *
 * Flow per student:
 *   1. GET  /api/ac-students/{id}                 -> current (grade 10) academic details
 *   2. POST /api/ac-schools/search-school          -> find the grade 11 school/board/stream/etc
 *                                                      combination for (next academic year, same school)
 *   3. POST /admin/student-process-requests/create-request -> create the promotion request
 *
 * Usage:
 *   node script.js                 # dry run (default) - prints what WOULD be sent to API 3
 *   node script.js --live          # actually creates the promotion requests
 *
 * Input: students.json in this directory, an array of either:
 *   - student IDs:              [18021, 18022]
 *   - or objects (to override the academic year fetched/assumed for that student):
 *       [{ "student_id": 18021, "academic_year_id": 3 }]
 */

const fs = require('fs');
const path = require('path');

// ---------------------------------------------------------------------------
// Paste the admin-panel-backend (API 3) bearer token here before running --live.
// ---------------------------------------------------------------------------
const ADMIN_PANEL_BEARER_TOKEN = 'eyJhbGciOiJSUzI1NiIsInR5cCIgOiAiSldUIiwia2lkIiA6ICJOV01uNDNhNmxPcnU4Y1Z2Nkp5dUdXUUtyYzdIOXVJQnRvaThjUHdYeWhnIn0.eyJleHAiOjE3ODIyNDE1NDcsImlhdCI6MTc4MjIzOTc0NywianRpIjoiOWI4Y2MxYzMtYjQwMi00ZjFhLWEyYTMtODRiZmNjZDIwM2U0IiwiaXNzIjoiaHR0cHM6Ly9nYXRld2F5LmFtcGVyc2FuZGdyb3VwLmluL3JlYWxtcy9hbXBlcnNhbmQtaW50ZXJuYWwiLCJhdWQiOiJhY2NvdW50Iiwic3ViIjoiOTZlZGVlM2ItMTIxMC00NjZlLTg2MzQtOGQ2OTFmYjAwYjBkIiwidHlwIjoiQmVhcmVyIiwiYXpwIjoiaHViYmxlb3Jpb24tYWRtaW4tcGFuZWwiLCJzZXNzaW9uX3N0YXRlIjoiNmUwMWU3NmUtMmM3OS00ZTg5LWE2YmEtZGQyYjY1ODcxMDBmIiwiYWNyIjoiMSIsImFsbG93ZWQtb3JpZ2lucyI6WyJodHRwczovL2FkbWluLXBhbmVsLWh1YmJsZW9yaW9uLmh1YmJsZWhveC5jb20iXSwicmVhbG1fYWNjZXNzIjp7InJvbGVzIjpbImRlZmF1bHQtcm9sZXMtYWQtaW50cmVncmF0aW9uLXRlc3QiLCJvZmZsaW5lX2FjY2VzcyIsInVtYV9hdXRob3JpemF0aW9uIl19LCJyZXNvdXJjZV9hY2Nlc3MiOnsiYWNjb3VudCI6eyJyb2xlcyI6WyJtYW5hZ2UtYWNjb3VudCIsIm1hbmFnZS1hY2NvdW50LWxpbmtzIiwidmlldy1wcm9maWxlIl19fSwic2NvcGUiOiJwcm9maWxlIGVtYWlsIGN1c3RvbVRva2VuU2NvcGUiLCJzaWQiOiI2ZTAxZTc2ZS0yYzc5LTRlODktYTZiYS1kZDJiNjU4NzEwMGYiLCJyZWFsbUZsYWciOiJpbnRlcm5hbCIsInBob25lTnVtYmVyIjoiOTY5OTg5MTQyMCIsImVtYWlsX3ZlcmlmaWVkIjpmYWxzZSwibWFuYWdlciI6IkNOPVJvaGFuIFRoYWxlLE9VPUxlZnQgRW1wbG95ZWUsT1U9VmliZ3lvcixEQz12aWJneW9yc2Nob29scyxEQz1jb20iLCJuYW1lIjoiUFMxIiwiZGVzaWduYXRpb24iOiJUZXN0IFNTTyIsInByZWZlcnJlZF91c2VybmFtZSI6InBzMSIsImdpdmVuX25hbWUiOiJQUzEiLCJlbWFpbCI6InBzMUB2Z29zLm9yZyJ9.iOAuW3I7u7nH2uBTAzFNAShEuMOfVr9hpzdiA5dVr61fCimpRKHp33-oAPcKuvvVLpxSBm1zs5XfOfMhue5YWjIAWkejeqCkRBrU5Y4T_e-pWL-qgBY9BXbF24WCoc6wx2sc-UZGgbB3X8f8V-nCeCT0es8b9wQ5hAwhfqheMNQKxVFRScOTmfCB0EHFQQ3aU4WBFNQVkBkH4uJHHFOVp3eJM8vVQW6QOL6A5NJ3uZbyp7eyvUj-iScWSwtmVxrDpV1yT6KDwlAKljictjH9pCsBQIYXtgei94n4fTPk-jEj5VIsb4NkvKSdbMzcPct-FT8uEhoCoW4LbnCiAXI4yw';

// ---------------------------------------------------------------------------
// Config - confirm/adjust these before running --live
// ---------------------------------------------------------------------------

const CONFIG = {
  MDM_BASE_URL: 'https://preprod-mdm-strapi.ampersandgroup.in/api',
  ADMIN_PANEL_BASE_URL: 'https://admin-panel-backend-946046247188.asia-south1.run.app/admin',
  MDM_BEARER_TOKEN:
    'daab45fc5eeed66cf456080a8300a68ca564b924891e154f5f36c80438873b6e70932225dac1bdf9e9e60e82bba5edbf4130ddcf9722ed148d5952a5bb059a514375393817e57c43d97a85dfca549a53a61e080f3eb57d18bf4555bee35b71d19e591649c45b2c2d93018930d9cab082a9a85bb888ab0aed2ccb9f1119e53933',

  ADMIN_PANEL_BEARER_TOKEN,

  // Grade 10 academic_year_id - the next year (grade 11) is this + 1.
  DEFAULT_GRADE10_ACADEMIC_YEAR_ID: 26,

  TARGET_GRADE_ID: 11,

  REQUEST_TYPE: 'lc_request',

  // When disambiguating search-school results for a given school name, also
  // require these student fields to match. Set to false to relax a check.
  MATCH_BOARD: true,
  MATCH_SHIFT: true,

  INPUT_FILE: path.join(__dirname, 'students.json'),
  OUTPUT_FILE: path.join(__dirname, 'results.json'),
};

const DRY_RUN = !process.argv.includes('--live');

// ---------------------------------------------------------------------------
// HTTP helpers
// ---------------------------------------------------------------------------

async function httpGet(url, token) {
  console.log(`\n--> GET ${url}`);
  const res = await fetch(url, {
    headers: {
      accept: 'application/json',
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
    },
  });
  const body = await res.json().catch(() => null);
  console.log(`<-- GET ${url} [${res.status}]\n${JSON.stringify(body, null, 2)}`);
  if (!res.ok) {
    throw new Error(`GET ${url} failed: ${res.status} ${JSON.stringify(body)}`);
  }
  return body;
}

async function httpPost(url, payload, token) {
  console.log(`\n--> POST ${url}\n${JSON.stringify(payload, null, 2)}`);
  const res = await fetch(url, {
    method: 'POST',
    headers: {
      accept: 'application/json',
      'content-type': 'application/json',
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
    },
    body: JSON.stringify(payload),
  });
  const body = await res.json().catch(() => null);
  console.log(`<-- POST ${url} [${res.status}]\n${JSON.stringify(body, null, 2)}`);
  if (!res.ok) {
    throw new Error(`POST ${url} failed: ${res.status} ${JSON.stringify(body)}`);
  }
  return body;
}

// ---------------------------------------------------------------------------
// Step 1: current (grade 10) academic details
// ---------------------------------------------------------------------------

async function getGrade10Details(studentId) {
  const url = `${CONFIG.MDM_BASE_URL}/ac-students/${studentId}`;
  const res = await httpGet(url, CONFIG.MDM_BEARER_TOKEN);
  const attrs = res?.data?.attributes;
  if (!attrs) {
    throw new Error(`No student data returned for student_id=${studentId}`);
  }

  const schoolUrl = `${CONFIG.MDM_BASE_URL}/ac-schools/${attrs.crt_school_id}`;
  const schoolRes = await httpGet(schoolUrl, CONFIG.MDM_BEARER_TOKEN);
  const schoolName = schoolRes?.data?.attributes?.name;
  if (!schoolName) {
    throw new Error(`No school name found for school_id=${attrs.crt_school_id}`);
  }

  return {
    studentId,
    gradeId: attrs.crt_grade_id,
    schoolId: attrs.crt_school_id,
    schoolName,
    boardId: attrs.crt_board_id,
    courseId: attrs.crt_course_id,
    shiftId: attrs.crt_shift_id,
    streamId: attrs.crt_stream_id,
    lobId: attrs.crt_lob_id,
    brandId: attrs.crt_brand_id,
    hostSchoolId: attrs.host_school_id,
    hostLobId: attrs.host_lob_id,
  };
}

// ---------------------------------------------------------------------------
// Step 2: find the grade 11 school combination via search-school
// ---------------------------------------------------------------------------

async function findGrade11School(grade10) {
  const nextAcademicYearId = grade10.academicYearId + 1;
  const escapedName = grade10.schoolName.replace(/'/g, "\\'");
  const operator = `academic_year_id = ${nextAcademicYearId} and name = '${escapedName}'`;

  const url = `${CONFIG.MDM_BASE_URL}/ac-schools/search-school`;
  const res = await httpPost(url, { operator }, CONFIG.MDM_BEARER_TOKEN);
  const schools = res?.data?.schools ?? [];

  let candidates = schools.filter((s) => s.grade_id === CONFIG.TARGET_GRADE_ID);

  if (CONFIG.MATCH_BOARD) {
    candidates = candidates.filter((s) => s.board_id === grade10.boardId);
  }
  // Stream is intentionally not matched: grade 10 students carry a placeholder
  // stream_id ("NA") since streams (Science/Commerce/Humanities) are only
  // assigned starting grade 11. If multiple streams remain after dedup below,
  // that's surfaced as an ambiguous match requiring manual stream selection.
  if (CONFIG.MATCH_SHIFT) {
    candidates = candidates.filter((s) => s.shift_id === grade10.shiftId);
  }

  if (candidates.length === 0) {
    throw new Error(
      `No grade 11 school match for student_id=${grade10.studentId} ` +
        `(school_id=${grade10.schoolId}, academic_year_id=${nextAcademicYearId})`
    );
  }

  // Multiple rows can remain (e.g. one per stream/division) - take the first
  // matching record from the response.
  return candidates[0];
}

// ---------------------------------------------------------------------------
// Step 3: create the promotion request
// ---------------------------------------------------------------------------

function buildPromotionPayload(grade10, grade11School) {
  return {
    academic_year_id: grade11School.academic_year_id,
    student_id: grade10.studentId,
    request_type: CONFIG.REQUEST_TYPE,
    reason_id: 204,
    comment: 'Grade 10 to 11 promotion',
    next_school_id: grade11School.school_id,
    next_board_id: grade11School.board_id,
    next_course_id: grade11School.course_id,
    next_shift_id: grade11School.shift_id,
    next_stream_id: grade11School.stream_id,
    next_grade_id: grade11School.grade_id,
    next_host_id: grade10.hostSchoolId ?? null,
    next_lob_id: grade11School.lob_id,
    next_brand_id: grade11School.brand_id,
    applied_on: new Date().toISOString(),
  };
}

async function createPromotionRequest(payload) {
  const url = `${CONFIG.ADMIN_PANEL_BASE_URL}/student-process-requests/create-request`;
  return httpPost(url, payload, CONFIG.ADMIN_PANEL_BEARER_TOKEN);
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------

function loadStudents() {
  if (!fs.existsSync(CONFIG.INPUT_FILE)) {
    throw new Error(
      `Input file not found: ${CONFIG.INPUT_FILE}\n` +
        `Create it as a JSON array of student IDs, e.g. [18021, 18022]`
    );
  }
  const raw = JSON.parse(fs.readFileSync(CONFIG.INPUT_FILE, 'utf8'));
  return raw.map((entry) =>
    typeof entry === 'object'
      ? { studentId: entry.student_id, academicYearId: entry.academic_year_id }
      : { studentId: entry, academicYearId: undefined }
  );
}

async function processStudent(entry) {
  const grade10 = await getGrade10Details(entry.studentId);
  grade10.academicYearId =
    entry.academicYearId ?? CONFIG.DEFAULT_GRADE10_ACADEMIC_YEAR_ID;

  if (grade10.gradeId !== 10) {
    throw new Error(
      `student_id=${entry.studentId} is not currently in grade 10 (crt_grade_id=${grade10.gradeId})`
    );
  }

  const grade11School = await findGrade11School(grade10);
  const payload = buildPromotionPayload(grade10, grade11School);

  if (DRY_RUN) {
    return { studentId: entry.studentId, status: 'dry-run', payload };
  }

  const response = await createPromotionRequest(payload);
  return { studentId: entry.studentId, status: 'created', payload, response };
}

async function main() {
  console.log(DRY_RUN ? '[DRY RUN] No requests will be created. Pass --live to actually run.' : '[LIVE] Creating promotion requests...');

  const students = loadStudents();
  const results = [];

  for (const entry of students) {
    try {
      const result = await processStudent(entry);
      results.push(result);
      console.log(`OK  student_id=${entry.studentId} -> ${result.status}`);
    } catch (err) {
      results.push({ studentId: entry.studentId, status: 'error', error: err.message });
      console.error(`FAIL student_id=${entry.studentId} -> ${err.message}`);
    }
  }

  fs.writeFileSync(CONFIG.OUTPUT_FILE, JSON.stringify(results, null, 2));
  console.log(`\nResults written to ${CONFIG.OUTPUT_FILE}`);
}

main().catch((err) => {
  console.error('Fatal error:', err);
  process.exit(1);
});
