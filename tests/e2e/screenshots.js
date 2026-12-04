// Takes the README screenshots from the demo data.
// Usage: PORTAL_URL=http://localhost:8080 node screenshots.js [output directory]
const path = require('path');
const { chromium, open, signIn, signOut, fill, submit } = require('./lib');

const out = path.resolve(process.argv[2] || path.join(__dirname, '..', '..', 'docs', 'screenshots'));

(async () => {
  const browser = await chromium.launch();
  const context = await browser.newContext({ viewport: { width: 1280, height: 800 }, deviceScaleFactor: 2 });
  const page = await context.newPage();
  const shot = async (name) => {
    await page.screenshot({ path: path.join(out, name + '.png'), fullPage: true });
    console.log('saved', name);
  };

  await open(page, 'Login.aspx');
  await shot('01-sign-in');

  await open(page, 'StudentRegister.aspx');
  await shot('02-register-student');

  await signIn(page, 'laila.mansour@example.com');
  await shot('03-student-dashboard');
  await open(page, 'ProgressReport.aspx');
  await shot('04-student-progress-reports');
  await open(page, 'StudentPayments.aspx');
  await shot('05-student-payments');
  await signOut(page);

  await signIn(page, 'karim.soliman@example.com');
  await open(page, 'evaluateReport.aspx');
  await shot('06-supervisor-progress-reports');
  await open(page, 'addExandDefense.aspx');
  await shot('07-supervisor-defenses');
  await signOut(page);

  await signIn(page, 'hala.sabry@example.com');
  await open(page, 'ViewAllThesisIattended.aspx');
  await shot('08-examiner-defenses');
  await signOut(page);

  await signIn(page, 'admin@example.com');
  await open(page, 'viewThesis.aspx');
  await shot('09-admin-theses');
  await open(page, 'IssuePayment.aspx');
  await fill(page, { Amount: '0' });
  await submit(page, 'IssueButton');
  await shot('10-admin-payment-validation');
  await signOut(page);

  // A phone-sized window.
  await page.setViewportSize({ width: 390, height: 780 });
  await signIn(page, 'mariam.tawfik@example.com');
  await open(page, 'ViewCoursesGrades.aspx');
  await shot('11-student-courses-phone');

  await browser.close();
})().catch((err) => {
  console.error(err);
  process.exit(1);
});
