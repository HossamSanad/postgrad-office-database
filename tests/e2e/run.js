// Drives the portal in a headless browser, role by role.
// Needs a database freshly loaded with the four milestone 3 scripts (the
// Docker setup does that). Usage: PORTAL_URL=http://localhost:8080 node run.js
const {
  chromium, BASE, PASSWORD, ctl, open, submit, fill, signIn, signOut,
  successText, errorText, bodyText, pageName, expect, expectIncludes,
} = require('./lib');

const results = [];
let currentRole = '';

async function check(name, fn) {
  try {
    await fn();
    results.push({ role: currentRole, name, ok: true });
    console.log(`  ok    ${name}`);
  } catch (err) {
    results.push({ role: currentRole, name, ok: false, error: err.message });
    console.log(`  FAIL  ${name}\n        ${err.message.split('\n')[0]}`);
  }
}

function role(name) {
  currentRole = name;
  console.log(`\n${name}`);
}

(async () => {
  const browser = await chromium.launch();
  const context = await browser.newContext({ viewport: { width: 1280, height: 900 } });
  const page = await context.newPage();
  page.setDefaultTimeout(20000);

  // Unique values, so the run does not collide with rows from an earlier run.
  const stamp = Date.now().toString().slice(-7);
  const newPassword = 'Changed#' + stamp;
  const email = (who) => `e2e.${who}.${stamp}@example.com`;

  // ---------------------------------------------------------------- visitor
  role('Visitor');

  await check('a page that needs sign-in sends a visitor to the sign-in page', async () => {
    for (const path of ['Student.aspx', 'Admin.aspx', 'supervisor.aspx', 'ExaminerHome.aspx', 'IssuePayment.aspx']) {
      await open(page, path);
      expect(pageName(page) === 'Login.aspx', `${path} opened without sign-in (${page.url()})`);
    }
  });

  await check('the start page goes to sign-in', async () => {
    await open(page, '');
    expect(pageName(page) === 'Login.aspx', `landed on ${page.url()}`);
  });

  await check('a wrong password is refused with one message', async () => {
    await signIn(page, 'admin@example.com', 'not-the-password');
    expectIncludes(await errorText(page), 'not correct', 'error');
    await signIn(page, 'nobody@example.com', 'not-the-password');
    expectIncludes(await errorText(page), 'not correct', 'error');
    expect(pageName(page) === 'Login.aspx', 'left the sign-in page');
  });

  await check('an empty sign-in form shows validation messages', async () => {
    await open(page, 'Login.aspx');
    await submit(page, 'SignInButton');
    expectIncludes(await bodyText(page), 'Enter your email.', 'validation');
    expectIncludes(await bodyText(page), 'Enter your password.', 'validation');
  });

  await check('registration checks the email, the password length and the repeated password', async () => {
    await open(page, 'StudentRegister.aspx');
    await fill(page, { FirstName: 'Salma', LastName: 'Hegazy', Email: 'not-an-email', Faculty: 'Law', Address: '3 Hill Road', Password: 'short', ConfirmPassword: 'other' });
    await submit(page, 'RegisterButton');
    const body = await bodyText(page);
    expectIncludes(body, 'Enter a valid email address.', 'validation');
    expectIncludes(body, 'Use at least 8 characters.', 'validation');
    expectIncludes(body, 'The two passwords are not the same.', 'validation');
    expect(pageName(page) === 'StudentRegister.aspx', 'left the registration page');
  });

  // ---------------------------------------------------------------- student
  role('Student');

  await check('register a GUC student and sign in', async () => {
    await open(page, 'StudentRegister.aspx');
    await fill(page, { FirstName: 'Salma', LastName: 'Hegazy', Email: email('guc'), Faculty: 'Law', Address: '3 Hill Road', Password: PASSWORD, ConfirmPassword: PASSWORD });
    await submit(page, 'RegisterButton');
    expect(pageName(page) === 'Login.aspx', `not sent to sign-in: ${page.url()} ${await errorText(page)}`);
    expectIncludes(await successText(page), 'account was created', 'message');
    await signIn(page, email('guc'));
    expect(pageName(page) === 'Student.aspx', `landed on ${page.url()}`);
    expectIncludes(await page.innerText('.user'), 'Salma Hegazy', 'header');
    expectIncludes(await page.innerText('.user'), 'GUC student', 'header');
  });

  await check('registering the same email again is refused', async () => {
    await signOut(page);
    await open(page, 'SupervisorRegister.aspx');
    await fill(page, { FirstName: 'Salma', LastName: 'Hegazy', Email: email('guc'), Faculty: 'Law', Password: PASSWORD, ConfirmPassword: PASSWORD });
    await submit(page, 'RegisterButton');
    expectIncludes(await errorText(page), 'already exists', 'error');
    await signIn(page, email('guc'));
  });

  await check('a student cannot open pages of other roles', async () => {
    for (const path of ['Admin.aspx', 'IssuePayment.aspx', 'supervisor.aspx', 'cancelThesis.aspx', 'ExaminerHome.aspx', 'AddGrade.aspx']) {
      await open(page, path);
      expect(pageName(page) === 'Student.aspx', `${path} opened for a student (${page.url()})`);
    }
  });

  await check('a GUC student has no courses page', async () => {
    expect(!(await page.innerText('.sidenav')).includes('Courses'), 'courses link shown');
    await open(page, 'ViewCoursesGrades.aspx');
    expect(pageName(page) === 'Student.aspx', 'courses page opened for a GUC student');
  });

  await check('a new student sees empty states', async () => {
    await open(page, 'Mythesis.aspx');
    expectIncludes(await bodyText(page), 'not registered for a thesis yet', 'theses');
    await open(page, 'ProgressReport.aspx');
    expectIncludes(await bodyText(page), 'No progress reports yet', 'reports');
    await open(page, 'StudentPayments.aspx');
    expectIncludes(await bodyText(page), 'No upcoming installments', 'payments');
  });

  await check('view profile, add a phone number, refuse the same number twice', async () => {
    await open(page, 'ViewStudentProfile.aspx');
    expectIncludes(await bodyText(page), email('guc'), 'profile');
    expectIncludes(await bodyText(page), 'No phone numbers yet', 'profile');
    await fill(page, { Phone: '100' + stamp });
    await submit(page, 'AddPhoneButton');
    expectIncludes(await successText(page), 'phone number was added', 'message');
    expectIncludes(await bodyText(page), '100' + stamp, 'phone list');
    await fill(page, { Phone: '100' + stamp });
    await submit(page, 'AddPhoneButton');
    expectIncludes(await errorText(page), 'already have this phone number', 'error');
    await fill(page, { Phone: 'abc' });
    await submit(page, 'AddPhoneButton');
    expectIncludes(await bodyText(page), 'Use digits only', 'validation');
  });

  await check('edit profile: values are saved and shown as plain text', async () => {
    const address = '5 < 7 & "Nile" St';
    await open(page, 'EditStudentProfile.aspx');
    expect((await page.inputValue(ctl('FirstName'))) === 'Salma', 'form not filled with current values');
    await fill(page, { FirstName: 'Selma', Address: address, Degree: 'PhD' });
    await submit(page, 'SaveButton');
    expect(pageName(page) === 'ViewStudentProfile.aspx', `not back on the profile: ${await errorText(page)}`);
    const body = await bodyText(page);
    expectIncludes(body, 'Selma Hegazy', 'profile');
    expectIncludes(body, address, 'profile');
    expectIncludes(body, 'PhD', 'profile');
    expectIncludes(await page.innerText('.user'), 'Selma Hegazy', 'header');
  });

  await check('set the undergraduate ID', async () => {
    await open(page, 'EditStudentProfile.aspx');
    await fill(page, { UndergradId: '4' + stamp });
    await submit(page, 'SaveUndergradButton');
    expectIncludes(await successText(page), 'undergraduate ID was saved', 'message');
    await open(page, 'ViewStudentProfile.aspx');
    expectIncludes(await bodyText(page), '4' + stamp, 'profile');
  });

  await check('saving the profile without a new password keeps the old one; a new one replaces it', async () => {
    await signOut(page);
    await signIn(page, email('guc'));
    expect(pageName(page) === 'Student.aspx', 'old password stopped working after a profile save');
    await open(page, 'EditStudentProfile.aspx');
    await fill(page, { NewPassword: newPassword, ConfirmPassword: newPassword });
    await submit(page, 'SaveButton');
    expect(pageName(page) === 'ViewStudentProfile.aspx', `not saved: ${await errorText(page)}`);
    await signOut(page);
    await signIn(page, email('guc'));
    expectIncludes(await errorText(page), 'not correct', 'old password');
    await signIn(page, email('guc'), newPassword);
    expect(pageName(page) === 'Student.aspx', 'new password does not work');
  });

  await check('sign out ends the session', async () => {
    await signOut(page);
    expect(pageName(page) === 'Login.aspx', 'not on sign-in after sign out');
    await open(page, 'Student.aspx');
    expect(pageName(page) === 'Login.aspx', 'student page still opens after sign out');
  });

  await check('demo GUC student: dashboard and theses', async () => {
    await signIn(page, 'laila.mansour@example.com');
    expect(pageName(page) === 'Student.aspx', `landed on ${page.url()}`);
    await open(page, 'Mythesis.aspx');
    expectIncludes(await bodyText(page), 'Graph Neural Networks for Traffic Forecasting', 'theses');
  });

  await check('add a progress report, refuse a used number, fill the report in', async () => {
    await open(page, 'AddProgressReport.aspx');
    await fill(page, { Thesis: 'Graph Neural', ReportNo: '3', ReportDate: '2026-12-01' });
    await submit(page, 'AddButton');
    expect(pageName(page) === 'ProgressReport.aspx', `not added: ${await errorText(page)}`);
    expectIncludes(await successText(page), 'progress report was added', 'message');

    await open(page, 'AddProgressReport.aspx');
    await fill(page, { Thesis: 'Graph Neural', ReportNo: '3', ReportDate: '2026-12-02' });
    await submit(page, 'AddButton');
    expectIncludes(await errorText(page), 'already have a report with this number', 'error');

    await open(page, 'FillProgressReport.aspx');
    await fill(page, { Report: 'Report 3', State: '70', Description: 'Model comparison finished. Writing has started.' });
    await submit(page, 'FillButton');
    expect(pageName(page) === 'ProgressReport.aspx', `not filled: ${await errorText(page)}`);
    const body = await bodyText(page);
    expectIncludes(body, 'Model comparison finished. Writing has started.', 'report list');
    expectIncludes(body, 'Not evaluated', 'report list');
    expectIncludes(body, '3 of 3', 'report list (seeded evaluation)');
  });

  await check('add a publication and link it to a thesis', async () => {
    const title = 'Corridor Forecasting Notes ' + stamp;
    await open(page, 'Addpublication.aspx');
    await fill(page, { PubTitle: title, PubDate: '2026-11-10', Host: 'Transport Data Letters', Place: 'Online' });
    await page.check(ctl('Accepted'));
    await submit(page, 'AddButton');
    expect(pageName(page) === 'Linkpublication.aspx', `not added: ${await errorText(page)}`);
    expectIncludes(await successText(page), 'was added', 'message');
    await fill(page, { Thesis: 'Graph Neural' });
    await submit(page, 'LinkPubButton');
    expect(pageName(page) === 'addlinkpublication.aspx', `not linked: ${await errorText(page)}`);
    expectIncludes(await bodyText(page), title, 'publication list');

    await open(page, 'Linkpublication.aspx');
    await fill(page, { PublicationNo: '999999', Thesis: 'Graph Neural' });
    await submit(page, 'LinkPubButton');
    expectIncludes(await errorText(page), 'does not exist', 'error for an unknown publication');
  });

  await check('payments: thesis payment, upcoming and missed installments', async () => {
    await open(page, 'StudentPayments.aspx');
    const body = await bodyText(page);
    expectIncludes(body, '24,000.00', 'thesis payment');
    expectIncludes(body, '2026-09-01', 'missed installment');
    expectIncludes(body, '2027-03-01', 'upcoming installment');
    expect(!body.includes('Course payments'), 'course payments shown to a GUC student');
    await signOut(page);
  });

  await check('register a non-GUC student: courses page and course payments are there', async () => {
    await open(page, 'StudentRegister.aspx');
    await page.check(`${ctl('StudentType')} input[value="0"]`);
    await fill(page, { FirstName: 'Ziad', LastName: 'Nabil', Email: email('nonguc'), Faculty: 'Management', Address: '8 Lake View', Password: PASSWORD, ConfirmPassword: PASSWORD });
    await submit(page, 'RegisterButton');
    await signIn(page, email('nonguc'));
    expectIncludes(await page.innerText('.user'), 'Non-GUC student', 'header');
    await open(page, 'ViewCoursesGrades.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'not enrolled in a course yet', 'courses');
    expectIncludes(body, 'CSEN901', 'courses on offer');
    await open(page, 'StudentPayments.aspx');
    expectIncludes(await bodyText(page), 'Course payments', 'payments');
    await open(page, 'ViewStudentProfile.aspx');
    expect(!(await bodyText(page)).includes('Undergraduate ID'), 'undergraduate ID shown to a non-GUC student');
    await signOut(page);
  });

  await check('demo non-GUC student: grades and course payment installments', async () => {
    await signIn(page, 'mariam.tawfik@example.com');
    await open(page, 'ViewCoursesGrades.aspx');
    let body = await bodyText(page);
    expectIncludes(body, 'MNGT802', 'courses');
    expectIncludes(body, '84', 'grade');
    expectIncludes(body, 'Not graded', 'ungraded course');
    await open(page, 'StudentPayments.aspx');
    body = await bodyText(page);
    expectIncludes(body, '4,500.00', 'course payment');
    expectIncludes(body, '18,000.00', 'thesis payment');
    await signOut(page);
  });

  // ------------------------------------------------------------------ admin
  role('Admin');

  await check('sign in goes to the admin dashboard with counts', async () => {
    await signIn(page, 'admin@example.com');
    expect(pageName(page) === 'Admin.aspx', `landed on ${page.url()}`);
    const tiles = await page.$$eval('.tile-value', (els) => els.map((el) => el.innerText.trim()));
    expect(tiles.length === 4 && tiles.every((t) => /^\d+$/.test(t)), `tiles: ${tiles.join(',')}`);
    expect(Number(tiles[0]) >= 3, `ongoing theses: ${tiles[0]}`);
  });

  await check('an admin cannot open pages of other roles', async () => {
    for (const path of ['Student.aspx', 'supervisor.aspx', 'ExaminerHome.aspx']) {
      await open(page, path);
      expect(pageName(page) === 'Admin.aspx', `${path} opened for an admin`);
    }
  });

  await check('list supervisors and open one profile', async () => {
    await open(page, 'viewSupervisors.aspx');
    expectIncludes(await bodyText(page), 'Nadia Farouk', 'list');
    expect(!(await page.content()).includes('PBKDF2'), 'a password hash is in the page');
    await Promise.all([page.waitForNavigation(), page.click('table.data a:has-text("View profile")')]);
    expect(pageName(page) === 'AdminSupervisorProfile.aspx', 'profile not opened');
    expectIncludes(await bodyText(page), '@example.com', 'profile');
    await open(page, 'AdminSupervisorProfile.aspx?id=99999');
    expectIncludes(await errorText(page), 'no supervisor', 'unknown supervisor');
  });

  await check('list all theses with the ongoing count', async () => {
    await open(page, 'viewThesis.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'ongoing', 'count');
    expectIncludes(body, 'Low-Power Sensor Networks for Greenhouses', 'list');
    expectIncludes(body, 'Arabic Text Summarisation', 'list');
  });

  await check('list students with ongoing theses', async () => {
    await open(page, 'AdminStudents.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'Laila', 'list');
    expectIncludes(body, 'Karim Soliman', 'list');
    expect(!body.includes('Arabic Text Summarisation'), 'a finished thesis is listed as ongoing');
  });

  await check('issue a thesis payment, then its installments, once', async () => {
    await open(page, 'IssuePayment.aspx');
    await fill(page, { Thesis: 'Low-Power', Amount: '30000', Installments: '4', Fund: '25' });
    await submit(page, 'IssueButton');
    expect(pageName(page) === 'IssueInstallments.aspx', `not issued: ${await errorText(page)}`);
    expectIncludes(await successText(page), 'was issued', 'message');
    expect((await page.inputValue(ctl('Payment'))) !== '', 'new payment not preselected');
    await fill(page, { StartDate: '2027-01-15' });
    await submit(page, 'IssueButton');
    expectIncludes(await successText(page), 'split into 4 installments', 'message');
    await fill(page, { StartDate: '2027-01-15' });
    await submit(page, 'IssueButton');
    expectIncludes(await errorText(page), 'already has an installment', 'second issue');
  });

  await check('payment form refuses values the schema cannot hold', async () => {
    await open(page, 'IssuePayment.aspx');
    await fill(page, { Thesis: 'Low-Power', Amount: '0', Installments: '99', Fund: 'x' });
    await submit(page, 'IssueButton');
    expect(pageName(page) === 'IssuePayment.aspx', 'form was accepted');
    expectIncludes(await bodyText(page), 'from 1 to 99999', 'validation');
    expectIncludes(await bodyText(page), 'from 1 to 24', 'validation');
  });

  await check('add an extension to a thesis', async () => {
    await open(page, 'viewThesis.aspx');
    await Promise.all([page.waitForNavigation(), page.click('table.data tr:has-text("Graph Neural") a:has-text("Extend")')]);
    expect(pageName(page) === 'UpdateExt.aspx', 'extension page not opened');
    expectIncludes(await page.$eval(`${ctl('Thesis')} option:checked`, (o) => o.text), 'Graph Neural', 'preselected thesis');
    expectIncludes(await page.$eval(`${ctl('Thesis')} option:checked`, (o) => o.text), '(0 extensions)', 'before');
    await submit(page, 'ExtendButton');
    expectIncludes(await successText(page), 'one more extension', 'message');
    expectIncludes(await page.$eval(`${ctl('Thesis')} option:checked`, (o) => o.text), '(1 extension)', 'after');
  });

  await check('courses: add a course, enrol a student, record a grade, list the course', async () => {
    const code = 'E' + stamp;
    await open(page, 'AdminCourses.aspx');
    await fill(page, { Code: code, CreditHours: '3', Fees: '3500' });
    await submit(page, 'AddCourseButton');
    expectIncludes(await successText(page), `Course ${code} was added`, 'message');
    expectIncludes(await page.innerText(ctl('Courses')), code, 'course list');

    const mariam = '6';
    await fill(page, { EnrolCourse: code, EnrolStudent: mariam });
    await submit(page, 'EnrolButton');
    expectIncludes(await successText(page), 'was enrolled', 'message');
    await fill(page, { EnrolCourse: code, EnrolStudent: mariam });
    await submit(page, 'EnrolButton');
    expectIncludes(await errorText(page), 'already enrolled', 'second enrolment');
    await fill(page, { EnrolCourse: code, EnrolStudent: '4' });
    await submit(page, 'EnrolButton');
    expectIncludes(await errorText(page), 'no non-GUC student', 'GUC student');

    await fill(page, { GradeCourse: code, GradeStudent: mariam, Grade: '73' });
    await submit(page, 'GradeButton');
    expectIncludes(await successText(page), 'was saved', 'message');
    await fill(page, { GradeCourse: code, GradeStudent: '7', Grade: '73' });
    await submit(page, 'GradeButton');
    expectIncludes(await errorText(page), 'not enrolled', 'grade without enrolment');

    await fill(page, { ListCourse: code });
    await submit(page, 'ListButton');
    const list = await page.innerText(ctl('Students'));
    expectIncludes(list, 'Mariam', 'students of the course');
    expectIncludes(list, '73', 'students of the course');
  });

  await check('record a failing grade (used by the supervisor checks)', async () => {
    await open(page, 'AdminCourses.aspx');
    await fill(page, { GradeCourse: 'MATH803', GradeStudent: '6', Grade: '40' });
    await submit(page, 'GradeButton');
    expectIncludes(await successText(page), 'was saved', 'message');
  });

  await check('reports: accepted publications and defenses', async () => {
    await open(page, 'AdminReports.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'Short-Term Traffic Forecasting on Urban Corridors', 'accepted publications');
    expect(!body.includes('Summarising Arabic News'), 'a publication that is not accepted is listed');
    expectIncludes(body, 'Hala Sabry', 'defenses');
    await signOut(page);
  });

  await check('the student sees the payment the admin issued', async () => {
    await signIn(page, 'youssef.adel@example.com');
    await open(page, 'StudentPayments.aspx');
    const body = await bodyText(page);
    expectIncludes(body, '30,000.00', 'thesis payment');
    expectIncludes(body, '2027-01-15', 'installment');
    expectIncludes(body, '2028-07-15', 'last installment');
    await signOut(page);
  });

  // ------------------------------------------------------------- supervisor
  role('Supervisor');

  await check('register a supervisor, sign in, edit the profile', async () => {
    await open(page, 'SupervisorRegister.aspx');
    await fill(page, { FirstName: 'Mona', LastName: 'Rashad', Email: email('sup'), Faculty: 'Pharmacy', Password: PASSWORD, ConfirmPassword: PASSWORD });
    await submit(page, 'RegisterButton');
    await signIn(page, email('sup'));
    expect(pageName(page) === 'supervisor.aspx', `landed on ${page.url()}`);
    expectIncludes(await page.innerText('.user'), 'Mona Rashad', 'header');
    await open(page, 'SupervisorProfile.aspx');
    expectIncludes(await bodyText(page), email('sup'), 'profile');
    await fill(page, { FullName: 'Mona A. Rashad', Faculty: 'Biotechnology' });
    await submit(page, 'SaveButton');
    expectIncludes(await successText(page), 'profile was saved', 'message');
    expectIncludes(await page.innerText('dl.details'), 'Mona A. Rashad', 'profile');
    expectIncludes(await page.innerText('dl.details'), 'Biotechnology', 'profile');
    await open(page, 'allNames.aspx');
    expectIncludes(await bodyText(page), 'do not supervise a thesis yet', 'empty state');
  });

  await check('a supervisor cannot open pages of other roles', async () => {
    for (const path of ['Admin.aspx', 'Student.aspx', 'AddGrade.aspx', 'UpdateExt.aspx']) {
      await open(page, path);
      expect(pageName(page) === 'supervisor.aspx', `${path} opened for a supervisor`);
    }
    await signOut(page);
  });

  await check('demo supervisor: only her own students and theses are listed', async () => {
    await signIn(page, 'nadia.farouk@example.com');
    await open(page, 'allNames.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'Laila', 'students');
    expectIncludes(body, 'Mariam', 'students');
    expect(!body.includes('Youssef'), "another supervisor's student is listed");
  });

  await check('view the publications of a student', async () => {
    await open(page, 'publications.aspx');
    await fill(page, { StudentList: 'Laila Mansour' });
    await submit(page, 'ShowButton');
    const body = await bodyText(page);
    expectIncludes(body, 'Short-Term Traffic Forecasting on Urban Corridors', 'publications');
    expectIncludes(body, 'Corridor Forecasting Notes ' + stamp, 'publication the student added');
    await fill(page, { StudentList: 'Mariam Tawfik' });
    await submit(page, 'ShowButton');
    expectIncludes(await bodyText(page), 'No publications are linked', 'empty state');
  });

  await check("read and evaluate the student's new progress report", async () => {
    await open(page, 'evaluateReport.aspx');
    expectIncludes(await bodyText(page), 'Model comparison finished. Writing has started.', 'report text');
    await fill(page, { Report: 'Report 3 of thesis no. 1', Evaluation: '2' });
    await submit(page, 'EvaluateButton');
    expectIncludes(await successText(page), 'was evaluated 2', 'message');
    const row = await page.innerText('table.data tr:has-text("Model comparison finished")');
    expectIncludes(row, '2 of 3', 'evaluation in the list');
  });

  await check('add a defense for a GUC thesis; the same date and time is refused', async () => {
    await open(page, 'addExandDefense.aspx');
    await fill(page, { Thesis: 'Graph Neural', DefenseDate: '2027-06-10', DefenseTime: '09:30', Location: 'B2.110' });
    await submit(page, 'AddDefenseButton');
    expectIncludes(await successText(page), 'was added', 'message');
    expectIncludes(await page.innerText(ctl('Grid')), '2027-06-10 09:30', 'defense list');
    await fill(page, { Thesis: 'Graph Neural', DefenseDate: '2027-06-10', DefenseTime: '09:30', Location: 'B2.110' });
    await submit(page, 'AddDefenseButton');
    expectIncludes(await errorText(page), 'already has a defense', 'second defense');
  });

  await check('a defense for a non-GUC student with a failed course is refused', async () => {
    await open(page, 'addExandDefense.aspx');
    await fill(page, { Thesis: 'Pricing Models', DefenseDate: '2027-02-01', DefenseTime: '10:00', Location: 'B2.111' });
    await submit(page, 'AddDefenseButton');
    expectIncludes(await errorText(page), 'grade of 50 or more', 'error');
    expect(!(await page.innerText(ctl('Grid'))).includes('2027-02-01'), 'defense was added anyway');
  });

  await check('add a registered examiner and a new examiner to the defense', async () => {
    await open(page, 'addExandDefense.aspx');
    await fill(page, { Defense: '2027-06-10 09:30', ExaminerEmail: 'hala.sabry@example.com' });
    await submit(page, 'AddExaminerButton');
    expectIncludes(await successText(page), 'registered examiner Hala Sabry was added', 'message');

    await fill(page, { Defense: '2027-06-10 09:30', ExaminerEmail: email('newex') });
    await submit(page, 'AddExaminerButton');
    expectIncludes(await errorText(page), 'No examiner is registered with this email', 'missing details');

    await fill(page, { Defense: '2027-06-10 09:30', ExaminerEmail: email('newex'), ExaminerName: 'Ingrid Solberg', FieldOfWork: 'Transport modelling', ExaminerPassword: PASSWORD });
    await page.check(`${ctl('National')} input[value="0"]`);
    await submit(page, 'AddExaminerButton');
    expectIncludes(await successText(page), 'account was created for Ingrid Solberg', 'message');
    const row = await page.innerText('table.data tr:has-text("2027-06-10 09:30")');
    expect(/\b2\b/.test(row.replace('2027-06-10 09:30', '')), `examiner count not 2: ${row}`);

    await fill(page, { Defense: '2027-06-10 09:30', ExaminerEmail: 'laila.mansour@example.com' });
    await submit(page, 'AddExaminerButton');
    expectIncludes(await errorText(page), 'not an examiner', 'student email');
  });

  await check('a thesis whose latest report is not evaluated 0 cannot be cancelled', async () => {
    await open(page, 'cancelThesis.aspx');
    await fill(page, { Thesis: 'Graph Neural' });
    await submit(page, 'CancelButton');
    expectIncludes(await errorText(page), 'Tick the box', 'confirmation');
    await fill(page, { Thesis: 'Graph Neural' });
    await page.check(ctl('Confirm'));
    await submit(page, 'CancelButton');
    expectIncludes(await errorText(page), 'not cancelled', 'error');
    await open(page, 'allNames.aspx');
    expectIncludes(await bodyText(page), 'Graph Neural', 'thesis still listed');
    await signOut(page);
  });

  await check('a thesis whose latest report is evaluated 0 is cancelled', async () => {
    await signIn(page, 'karim.soliman@example.com');
    await open(page, 'cancelThesis.aspx');
    await fill(page, { Thesis: 'Voting Protocols' });
    await page.check(ctl('Confirm'));
    await submit(page, 'CancelButton');
    expectIncludes(await successText(page), 'was cancelled', 'message');
    await open(page, 'allNames.aspx');
    const body = await bodyText(page);
    expect(!body.includes('Voting Protocols'), 'cancelled thesis still listed');
    expectIncludes(body, 'Low-Power Sensor Networks', 'other thesis still listed');
  });

  await check('copy a defense grade to the thesis', async () => {
    await open(page, 'addExandDefense.aspx');
    await fill(page, { GradeThesis: 'Arabic Text' });
    await submit(page, 'CopyGradeButton');
    expectIncludes(await successText(page), 'was set from its defense', 'message');
    await signOut(page);
  });

  // --------------------------------------------------------------- examiner
  role('Examiner');

  await check('register an examiner, sign in, see the empty state, edit the profile', async () => {
    await open(page, 'Examiner.aspx');
    await fill(page, { FirstName: 'Dina', LastName: 'Fahmy', Email: email('ex'), FieldOfWork: 'Econometrics', Password: PASSWORD, ConfirmPassword: PASSWORD });
    await submit(page, 'RegisterButton');
    await signIn(page, email('ex'));
    expect(pageName(page) === 'ExaminerHome.aspx', `landed on ${page.url()}`);
    await open(page, 'ViewAllThesisIattended.aspx');
    expectIncludes(await bodyText(page), 'not been added to a defense yet', 'empty state');
    await open(page, 'ExaminerUpdateData.aspx');
    expect((await page.inputValue(ctl('FirstName'))) === 'Dina', 'form not filled with current values');
    expect((await page.inputValue(ctl('FieldOfWork'))) === 'Econometrics', 'form not filled with current values');
    await fill(page, { LastName: 'Fahmi', FieldOfWork: 'Applied econometrics' });
    await submit(page, 'SaveButton');
    expectIncludes(await successText(page), 'profile was saved', 'message');
    expectIncludes(await page.innerText('.user'), 'Dina Fahmi', 'header');
    await signOut(page);
    await signIn(page, email('ex'));
    expect(pageName(page) === 'ExaminerHome.aspx', 'password stopped working after a profile save');
  });

  await check('an examiner cannot open pages of other roles', async () => {
    for (const path of ['Admin.aspx', 'Student.aspx', 'supervisor.aspx', 'evaluateReport.aspx']) {
      await open(page, path);
      expect(pageName(page) === 'ExaminerHome.aspx', `${path} opened for an examiner`);
    }
    await signOut(page);
  });

  await check('the examiner a supervisor created can sign in and sees the defense', async () => {
    await signIn(page, email('newex'));
    expect(pageName(page) === 'ExaminerHome.aspx', `landed on ${page.url()} ${await errorText(page)}`);
    expectIncludes(await page.innerText('.user'), 'Ingrid Solberg', 'header');
    await open(page, 'ViewAllThesisIattended.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'Graph Neural Networks for Traffic Forecasting', 'defense list');
    expectIncludes(body, 'Laila Mansour', 'student');
    expectIncludes(body, 'Nadia Farouk', 'supervisor');
    expectIncludes(body, 'Not graded', 'grade');
  });

  await check('grade the defense', async () => {
    await Promise.all([page.waitForNavigation(), page.click('table.data a:has-text("Grade")')]);
    expect(pageName(page) === 'AddGrade.aspx', 'grade page not opened');
    expect((await page.inputValue(ctl('Defense'))) !== '', 'defense not preselected');
    await fill(page, { Grade: '123' });
    await submit(page, 'SaveButton');
    expectIncludes(await bodyText(page), 'from 0 to 99.99', 'validation');
    await fill(page, { Grade: '91.25' });
    await submit(page, 'SaveButton');
    expectIncludes(await successText(page), 'was graded 91.25', 'message');
    await open(page, 'ViewAllThesisIattended.aspx');
    expectIncludes(await bodyText(page), '91.25', 'defense list');
  });

  await check('comment on the defense', async () => {
    await Promise.all([page.waitForNavigation(), page.click('table.data a:has-text("Comment")')]);
    expect(pageName(page) === 'AddComment.aspx', 'comment page not opened');
    await fill(page, { Comment: 'Sound method. The corridor study should be extended.' });
    await submit(page, 'SaveButton');
    expectIncludes(await successText(page), 'comment on the defense', 'message');
    await open(page, 'ViewAllThesisIattended.aspx');
    expectIncludes(await bodyText(page), 'Sound method. The corridor study should be extended.', 'defense list');
  });

  await check('search theses by title', async () => {
    await open(page, 'SearchThesis.aspx');
    await fill(page, { Keyword: 'sensor' });
    await submit(page, 'SearchButton');
    let body = await bodyText(page);
    expectIncludes(body, '1 thesis with', 'result count');
    expectIncludes(body, 'Low-Power Sensor Networks for Greenhouses', 'result');
    await fill(page, { Keyword: '%' });
    await submit(page, 'SearchButton');
    body = await bodyText(page);
    expectIncludes(body, 'No thesis title contains this text', 'a wildcard is searched for as typed');
    await signOut(page);
  });

  await check('demo examiner sees both of her defenses and the dashboard counts', async () => {
    await signIn(page, 'hala.sabry@example.com');
    const tiles = await page.$$eval('.tile-value', (els) => els.map((el) => el.innerText.trim()));
    expect(tiles[0] === '3', `defenses attended: ${tiles[0]}`);
    await open(page, 'ViewAllThesisIattended.aspx');
    const body = await bodyText(page);
    expectIncludes(body, 'Arabic Text Summarisation', 'defense list');
    expectIncludes(body, 'Low-Power Sensor Networks', 'defense list');
    await signOut(page);
  });

  // ------------------------------------------------------------ across roles
  role('Across roles');

  await check('the supervisor copies the new grade and the student sees it on the thesis', async () => {
    await signIn(page, 'nadia.farouk@example.com');
    await open(page, 'addExandDefense.aspx');
    await fill(page, { GradeThesis: 'Graph Neural' });
    await submit(page, 'CopyGradeButton');
    expectIncludes(await successText(page), 'was set from its defense', 'message');
    await signOut(page);
    await signIn(page, 'laila.mansour@example.com');
    await open(page, 'Mythesis.aspx');
    expectIncludes(await page.innerText('table.data tr:has-text("Graph Neural")'), '91.25', 'thesis grade');
    await open(page, 'ProgressReport.aspx');
    expectIncludes(await page.innerText('table.data tr:has-text("Model comparison finished")'), '2 of 3', 'evaluation');
    await signOut(page);
  });

  await check('the student whose thesis was cancelled no longer has it', async () => {
    await signIn(page, 'youssef.adel@example.com');
    await open(page, 'Mythesis.aspx');
    const body = await bodyText(page);
    expect(!body.includes('Voting Protocols'), 'cancelled thesis still listed');
    expectIncludes(body, 'Low-Power Sensor Networks', 'other thesis');
    await signOut(page);
  });

  await browser.close();

  // ---------------------------------------------------------------- summary
  console.log('\nSummary');
  const roles = [...new Set(results.map((r) => r.role))];
  for (const r of roles) {
    const all = results.filter((x) => x.role === r);
    console.log(`  ${r}: ${all.filter((x) => x.ok).length} of ${all.length} passed`);
  }
  const failed = results.filter((r) => !r.ok);
  console.log(`  Total: ${results.length - failed.length} of ${results.length} passed (${BASE})`);
  process.exit(failed.length ? 1 : 0);
})().catch((err) => {
  console.error(err);
  process.exit(2);
});
