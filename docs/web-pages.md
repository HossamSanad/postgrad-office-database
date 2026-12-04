# Web pages

The 41 `.aspx` pages under `web/GUCera1/`, with the role each belongs to and the stored procedures its code-behind (`.aspx.cs`) calls.
Procedure details are in [procedures.md](procedures.md).
The project keeps its 2021 name, `GUCera1`, for the folder, the solution and the C# namespace. The database and the portal itself are called Postgraduate Office.

The pages were reworked in 2026. What changed is under [History](#history).

## How the pages are built

| File | Purpose |
| --- | --- |
| `Site.Master` | The layout of every page: header, the menu of the signed-in role, page heading, one message area, footer. |
| `Content/site.css` | The only stylesheet. No external files. |
| `Code/Db.cs` | The only code that talks to SQL Server. Reads the one connection string (`PostGradOffice` in `Web.config`) and runs stored procedures with typed parameters. |
| `Code/PortalPage.cs` | Base class of every page. Checks sign-in and role before the page runs, holds the session keys, shows messages. |
| `Code/PasswordHasher.cs` | PBKDF2 password hashing. See [procedures.md](procedures.md#passwords). |
| `Code/Navigation.cs` | The menu entries of each role. |
| `Code/ExaminerDefenses.cs` | The defense list shared by the three examiner defense pages. |

Rules every page follows:

- **Access.** A page names the role it needs. A visitor who is not signed in is sent to `Login.aspx`. A user with another role is sent to their own home page. Only the sign-in and registration pages are open.
- **Session.** Four keys, set at sign-in and read through `PortalPage`: `userId`, `role`, `name`, `gucian`.
- **Own data only.** Lists that choose a thesis, report or defense are filled from the signed-in user's own rows. The server only accepts a value that was in the list.
- **Database calls.** Stored procedures only, through `Db`, with parameters.
- **Output.** Data is shown through encoded controls (`BoundField`, `Literal Mode="Encode"`).
- **Input.** Validation controls on every form, checked again on the server (`Page.IsValid`). Database errors are caught and shown as a message.

## Entry and registration

| Page | What it does | Procedures |
| --- | --- | --- |
| `Default.aspx` | Sends the visitor to sign-in or to the home page of their role | none |
| `Login.aspx` | Sign in by email and password. Redirects by role | `userCredentials` |
| `Registration.aspx` | Menu: register as student, supervisor or examiner | none |
| `StudentRegister.aspx` | Register a GUC or non-GUC student | `studentRegister` |
| `SupervisorRegister.aspx` | Register a supervisor | `supervisorRegister` |
| `Examiner.aspx` | Register an examiner | `examinerRegister` |

## Student

| Page | What it does | Procedures |
| --- | --- | --- |
| `Student.aspx` | Dashboard: counts and links | `StudentViewAllTheses`, `StudentViewProgressReports`, `ViewUpcomingInstallments`, `ViewMissedInstallments` |
| `ViewStudentProfile.aspx` | Profile, phone numbers, add a phone number | `viewMyProfile`, `ViewStudentMobiles`, `addMobile` |
| `EditStudentProfile.aspx` | Edit name, email, address, degree and password. GUC students: undergraduate ID | `viewMyProfile`, `userCredentials`, `editMyProfile`, `addUndergradID` |
| `Mythesis.aspx` | List the student's theses | `StudentViewAllTheses` |
| `ProgressReport.aspx` | List the student's progress reports with their evaluation | `StudentViewProgressReports` |
| `AddProgressReport.aspx` | Add a progress report to a thesis | `StudentViewAllTheses`, `AddProgressReport` |
| `FillProgressReport.aspx` | Fill in state and description of a report | `StudentViewProgressReports`, `FillProgressReport` |
| `addlinkpublication.aspx` | List the publications linked to the student's theses | `ViewAStudentPublications` |
| `Addpublication.aspx` | Add a publication | `addPublication` |
| `Linkpublication.aspx` | Link a publication to a thesis | `StudentViewAllTheses`, `linkPubThesis` |
| `StudentPayments.aspx` | Thesis payments, course payments (non-GUC), upcoming and missed installments | `ViewThesisPaymentsInstall`, `ViewCoursePaymentsInstall`, `ViewUpcomingInstallments`, `ViewMissedInstallments` |
| `ViewCoursesGrades.aspx` | Non-GUC students: courses and grades, and the courses on offer | `ViewCoursesGrades`, `availableCourses` |

## Supervisor

| Page | What it does | Procedures |
| --- | --- | --- |
| `supervisor.aspx` | Dashboard: counts and links | `ViewSupStudentsYears`, `SupViewProgressReports`, `SupViewDefenses` |
| `SupervisorProfile.aspx` | Profile, edit name and faculty | `SupViewProfile`, `UpdateSupProfile` |
| `allNames.aspx` | List the supervisor's students, their theses and years spent | `ViewSupStudentsYears` |
| `publications.aspx` | List the publications of one of the supervisor's students | `ViewSupStudentsYears`, `ViewAStudentPublications` |
| `evaluateReport.aspx` | Read the students' progress reports and evaluate one | `SupViewProgressReports`, `EvaluateProgressReport` |
| `addExandDefense.aspx` | List defenses, add a defense, add an examiner to a defense, copy the defense grade to the thesis | `ViewSupStudentsYears`, `SupViewDefenses`, `AddDefenseGucian`, `AddDefenseNonGucian`, `userCredentials`, `AddExaminer`, `AddGrade` |
| `cancelThesis.aspx` | Cancel a thesis whose latest report is evaluated 0 | `ViewSupStudentsYears`, `CancelThesis` |

## Examiner

| Page | What it does | Procedures |
| --- | --- | --- |
| `ExaminerHome.aspx` | Dashboard: counts and links | `listThesisAttendedExaminer` |
| `ExaminerUpdateData.aspx` | Edit name, email, field of work and password | `ViewExaminerProfile`, `userCredentials`, `editExaminerProfile` |
| `ViewAllThesisIattended.aspx` | List the theses whose defense the examiner attended | `listThesisAttendedExaminer` |
| `AddGrade.aspx` | Grade a defense | `listThesisAttendedExaminer`, `AddDefenseGrade` |
| `AddComment.aspx` | Comment on a defense | `listThesisAttendedExaminer`, `AddCommentsGrade` |
| `SearchThesis.aspx` | Search theses by a word in the title | `searchThesis` |

## Admin

| Page | What it does | Procedures |
| --- | --- | --- |
| `Admin.aspx` | Dashboard: counts and links | `AdminViewOnGoingTheses`, `AdminViewAllTheses`, `AdminListSup`, `availableCourses` |
| `viewSupervisors.aspx` | List all supervisors | `AdminListSup` |
| `AdminSupervisorProfile.aspx` | Show one supervisor | `AdminViewSupervisorProfile` |
| `viewThesis.aspx` | List all theses, with the number that are ongoing | `AdminViewAllTheses`, `AdminViewOnGoingTheses` |
| `AdminStudents.aspx` | List students with an ongoing thesis, by supervisor | `AdminViewStudentThesisBySupervisor` |
| `IssuePayment.aspx` | Issue the payment of a thesis | `AdminViewAllTheses`, `AdminIssueThesisPayment` |
| `IssueInstallments.aspx` | Split a payment into installments | `AdminViewAllTheses`, `AdminIssueInstallPayment` |
| `UpdateExt.aspx` | Add an extension to a thesis | `AdminViewAllTheses`, `AdminUpdateExtension` |
| `AdminCourses.aspx` | List courses, add a course, enrol a non-GUC student, record a grade, list the students of a course | `availableCourses`, `AddCourse`, `linkCourseStudent`, `addStudentCourseGrade`, `AdminListNonGucianCourse` |
| `AdminReports.aspx` | Accepted publications. Defenses with examiner and supervisor | `AdminListAcceptPublication`, `ViewExamSupDefense` |

The pages use 53 of the 56 stored procedures. Not used: `userLogin` (replaced by `userCredentials`), `AddDefense` (the page calls the two coursework procedures) and `ViewEvalProgressReport` (the report list shows the evaluation).

## Done with SQL, outside the portal

The course database has no procedure for these, so they have no page:

- create an admin
- create a thesis or register a student and a supervisor for it
- create a course payment, or mark an installment as paid
- set a student's GPA

The demo data script inserts such rows directly. A user who registers through the portal therefore starts with no thesis.

## History

### 2021

The original portal had 37 pages. It ran on Windows with Visual Studio and SQL Server, and it was hosted online for the course submission (since taken down).

### 2026

The pages and the database script in this repository come from different points in the team's work. The rework lined them up and rebuilt every page on the shared master page and base class described above:

- Sign-in is by email through `userCredentials`. The 2021 page called `userLogin` with an email and an `@id1` output, which the procedure in the script does not take.
- `cancelThesis.aspx` uses the number of rows `CancelThesis` changed, in place of a `@success` output.
- One connection string in `Web.config` replaces the strings written into 13 code-behind files and the two other connection names (`Website`, `GUCera1`).
- One set of session keys replaces `Session["id"]` and `Session["user"]`.
- Every page checks sign-in and role, validates its input and shows results through encoded controls in place of `Response.Write`.
- Every page is linked from the menu or from another page of its role, and all pages share one layout and stylesheet.

Page file names were kept, so a 2021 page and its 2026 version can be compared.

Removed (4):

| Page | Why |
| --- | --- |
| `courses.aspx` | Legacy page, replaced by `ViewCoursesGrades.aspx`. |
| `GStudentRegister.aspx`, `NGStudentRegister.aspx` | Unlinked copies of the student registration. `StudentRegister.aspx` covers both student types. |
| `OnGoingThesis.aspx` | Showed one number. It is now on `viewThesis.aspx` and the admin dashboard. |

Added (8): `Default.aspx`, `EditStudentProfile.aspx`, `StudentPayments.aspx`, `SupervisorProfile.aspx`, `AdminSupervisorProfile.aspx`, `AdminStudents.aspx`, `AdminCourses.aspx`, `AdminReports.aspx`. Each covers procedures from [procedures.md](procedures.md) that had no page.

Also removed: the `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` NuGet package and its `system.codedom` section in `Web.config`. The pages contain no inline C#, so the compiler package is not needed, and the project builds without a package restore.

The `.aspx.designer.cs` files were written by a script in 2026, not by Visual Studio. Visual Studio rewrites them when a page is saved in the designer.
