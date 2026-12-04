# Stored procedures (milestone 3)

All 56 stored procedures of the `PostGradOffice` database, grouped by the role that uses them.

They come from three scripts in `sql/milestone-3/`, run in this order:

- `01-database.sql` holds 45 procedures. This is the milestone 3 database script with the repairs listed in the [changelog](../CHANGELOG.md).
- `02-web-app-procedures.sql` holds 5 procedures that the 2021 pages call. They were re-created in 2026 from the parameters and result columns the pages use.
- `03-portal-fixes.sql` was written in 2026 to finish the web portal. It widens the password column, adds a unique index on the email, adds 6 procedures and replaces 15 of the procedures from the first two scripts. The first two scripts are not edited, so the coursework version of each procedure can still be read there.

The tables below describe the procedures as they are after all three scripts. The Origin column says where the current version comes from:

- **2021**: coursework, unchanged
- **2021, changed**: coursework procedure replaced by `03-portal-fixes.sql`
- **2026**: re-created in `02-web-app-procedures.sql`
- **2026, changed**: re-created in `02`, then replaced by `03`
- **2026, new**: added by `03-portal-fixes.sql`

What changed and why is listed under [Changes in 03-portal-fixes.sql](#changes-in-03-portal-fixessql). `out` marks an output parameter.

## Registration and sign-in (5)

| Procedure | Parameters | Purpose | Origin |
| --- | --- | --- | --- |
| `studentRegister` | `@first_name varchar(20)`, `@last_name varchar(20)`, `@password varchar(200)`, `@faculty varchar(20)`, `@Gucian bit`, `@email varchar(50)`, `@address varchar(50)` | Creates a user and a GUC or non-GUC student row, depending on `@Gucian`. | 2021, changed |
| `supervisorRegister` | `@first_name varchar(20)`, `@last_name varchar(20)`, `@password varchar(200)`, `@faculty varchar(20)`, `@email varchar(50)` | Creates a user and a supervisor row. | 2021, changed |
| `examinerRegister` | `@isNational bit`, `@first_name varchar(20)`, `@last_name varchar(20)`, `@password varchar(200)`, `@fieldOfWork varchar(100)`, `@email varchar(50)` | Creates a user and an examiner row. | 2026, changed |
| `userCredentials` | `@email varchar(50) = null`, `@id int = null` | Returns id, email, password hash, user type, GUC flag and display name of the user with this email or id. The portal uses it to sign in. | 2026, new |
| `userLogin` | `@id int`, `@password varchar(20)`, `@success bit out`, `@type int out` | Compares id and plain password. Not used by the portal, and it cannot match a hashed password. | 2021 |

User types: 0 student, 1 admin, 2 supervisor, 3 examiner.

## Admin (14)

| Procedure | Parameters | Purpose | Origin |
| --- | --- | --- | --- |
| `AdminListSup` | none | Lists all supervisors: id, email, name, faculty. | 2021, changed |
| `AdminViewSupervisorProfile` | `@supId int` | Shows one supervisor. | 2021, changed |
| `AdminViewAllTheses` | none | Lists all theses. | 2021 |
| `AdminViewOnGoingTheses` | `@thesesCount int out` | Returns the number of theses whose end date is in the future. | 2021 |
| `AdminViewStudentThesisBySupervisor` | none | Lists supervisor name, thesis title and student first name for ongoing theses. | 2021 |
| `AdminListNonGucianCourse` | `@courseID int` | Lists the non-GUC students in a course with their grades. | 2021 |
| `AdminUpdateExtension` | `@ThesisSerialNo int` | Adds one to the number of extensions of a thesis. | 2021, changed |
| `AdminIssueThesisPayment` | `@ThesisSerialNo int`, `@amount decimal`, `@noOfInstallments int`, `@fundPercentage decimal`, `@Success bit out` | Creates a payment and attaches it to a thesis. `@Success` is 0 if the thesis does not exist. | 2021 |
| `AdminIssueInstallPayment` | `@paymentID int`, `@InstallStartDate date` | Splits a payment into equal installments, six months apart, starting at the given date. | 2021 |
| `AdminListAcceptPublication` | none | Lists accepted publications with the serial number of their thesis. | 2021 |
| `AddCourse` | `@courseCode varchar(10)`, `@creditHrs int`, `@fees decimal` | Adds a course. | 2021 |
| `linkCourseStudent` | `@courseID int`, `@studentID int` | Enrols a non-GUC student in a course, with no grade yet. | 2021 |
| `addStudentCourseGrade` | `@courseID int`, `@studentID int`, `@grade decimal` | Sets the grade of a non-GUC student in a course. | 2021 |
| `ViewExamSupDefense` | `@defenseDate datetime` | Lists thesis, defense date, examiner and supervisor for GUC theses. `@defenseDate` is not used in the query. | 2021 |

## Supervisor (13)

| Procedure | Parameters | Purpose | Origin |
| --- | --- | --- | --- |
| `SupViewProfile` | `@supervisorID int` | Shows the supervisor's id, email, name and faculty. | 2021, changed |
| `UpdateSupProfile` | `@supervisorID int`, `@name varchar(20)`, `@faculty varchar(20)` | Updates a supervisor's name and faculty. | 2021 |
| `ViewSupStudentsYears` | `@supervisorID int` | Lists the supervisor's students with their theses: student id and name, GUC flag, thesis serial number, title, type, end date and years. | 2021, changed |
| `ViewAStudentPublications` | `@StudentID int` | Lists the publications linked to a student's theses. Also used by the student pages. | 2021 |
| `SupViewProgressReports` | `@supervisorID int` | Lists the progress reports of the theses the supervisor supervises. | 2026, new |
| `EvaluateProgressReport` | `@supervisorID int`, `@thesisSerialNo int`, `@progressReportNo int`, `@evaluation int` | Sets the evaluation (0 to 3) of a progress report, if the supervisor supervises that thesis. | 2021 |
| `SupViewDefenses` | `@supervisorID int` | Lists the defenses of the supervisor's theses with date, location, grade and number of examiners. | 2026, new |
| `AddDefenseGucian` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@DefenseLocation varchar(15)` | Adds a defense for a GUC student's thesis. | 2021 |
| `AddDefenseNonGucian` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@DefenseLocation varchar(15)` | Adds a defense for a non-GUC student's thesis, only if the student has no course grade below 50. | 2021 |
| `AddExaminer` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@ExaminerName varchar(20)`, `@Password varchar(200)`, `@National bit`, `@fieldOfWork varchar(100)`, `@email varchar(50)` | Assigns the examiner with this email to a defense. Creates the examiner first if there is none. | 2021, changed |
| `AddGrade` | `@ThesisSerialNo int` | Copies the defense grade to the thesis. | 2021 |
| `CancelThesis` | `@ThesisSerialNo int` | Deletes a thesis if its latest progress report has evaluation 0. | 2021 |
| `AddDefense` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@DefenseLocation varchar(15)` | Adds a defense for any thesis. Not used by the portal any more: the defense page calls the two coursework procedures above. | 2026 |

## Examiner (6)

| Procedure | Parameters | Purpose | Origin |
| --- | --- | --- | --- |
| `ViewExaminerProfile` | `@examID int` | Shows one examiner: id, email, name, field of work, national flag. | 2026, new |
| `editExaminerProfile` | `@examID int`, `@isNational bit`, `@firstName varchar(20)`, `@lastName varchar(20)`, `@password varchar(200)`, `@fieldOfWork varchar(100)`, `@email varchar(50)` | Updates an examiner's name, field of work, email and password hash. | 2026, changed |
| `listThesisAttendedExaminer` | `@examId int` | Lists the defenses an examiner attended: thesis serial number and title, defense date, location, grade, comment, student and supervisor. | 2026, changed |
| `AddDefenseGrade` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@grade decimal(4,2)` | Sets the grade of a defense. | 2021 |
| `AddCommentsGrade` | `@ThesisSerialNo int`, `@DefenseDate datetime`, `@comments varchar(300)` | Sets the comment on a defense, for all its examiners. | 2021 |
| `searchThesis` | `@input varchar(100)` | Lists theses whose title contains the search text. | 2021 |

## Student (18)

| Procedure | Parameters | Purpose | Origin |
| --- | --- | --- | --- |
| `viewMyProfile` | `@studentId int` | Shows a student's profile and email. | 2021 |
| `editMyProfile` | `@studentID int`, `@firstName varchar(20)`, `@lastName varchar(20)`, `@password varchar(200)`, `@email varchar(50)`, `@address varchar(50)`, `@type varchar(3)` | Updates a student's name, address, type, email and password hash. | 2021, changed |
| `addUndergradID` | `@studentID int`, `@undergradID varchar(10)` | Sets the undergraduate id of a GUC student. | 2021 |
| `addMobile` | `@ID varchar(20)`, `@mobile_number varchar(20)` | Adds a phone number for a GUC or non-GUC student. | 2021 |
| `ViewStudentMobiles` | `@studentID int` | Lists a student's phone numbers. | 2026, new |
| `StudentViewAllTheses` | `@studentID int` | Lists a student's theses. | 2021 |
| `ViewCoursesGrades` | `@studentID int` | Lists a non-GUC student's courses: code, credit hours, grade. | 2021, changed |
| `availableCourses` | none | Lists all courses: id, code, credit hours, fees. Also used by the admin course page. | 2026, changed |
| `ViewCoursePaymentsInstall` | `@studentID int` | Lists a non-GUC student's course payments with their installments. | 2021 |
| `ViewThesisPaymentsInstall` | `@studentID int` | Lists a student's thesis payments with their installments. | 2021 |
| `ViewUpcomingInstallments` | `@studentID int` | Lists a student's installments that are due in the future. | 2021 |
| `ViewMissedInstallments` | `@studentID int` | Lists a student's unpaid installments whose date has passed. | 2021 |
| `StudentViewProgressReports` | `@studentID int` | Lists a student's progress reports with state, description and evaluation. | 2026, new |
| `AddProgressReport` | `@thesisSerialNo int`, `@progressReportDate date`, `@studentID int`, `@progressReportNo int` | Creates an empty progress report for a thesis. | 2021 |
| `FillProgressReport` | `@thesisSerialNo int`, `@progressReportNo int`, `@state int`, `@description varchar(200)`, `@studentID int` | Fills in the state and description of a progress report. | 2021 |
| `ViewEvalProgressReport` | `@thesisSerialNo int`, `@progressReportNo int`, `@studentID int` | Shows the evaluation of one progress report. Not used by the portal: the report list shows the evaluation. | 2021 |
| `addPublication` | `@title varchar(100)`, `@pubDate datetime`, `@host varchar(100)`, `@place varchar(100)`, `@accepted bit` | Adds a publication and returns its id. | 2021, changed |
| `linkPubThesis` | `@PubID int`, `@thesisSerialNo int` | Links a publication to a thesis. | 2021 |

## Trigger

`deleteSupervisor` on `Supervisor`, instead of delete: removes the supervisor's progress reports and thesis registrations, then the supervisor row and the user row.

## Changes in 03-portal-fixes.sql

Schema:

- `PostGradUser.password` is widened from `varchar(30)` to `varchar(200)`. It now holds a PBKDF2 hash string of 90 characters, not the password. See [Passwords](#passwords).
- A unique index on `PostGradUser.email`. Sign-in is by email, so two users cannot share one.

Added procedures. Each one reads data that a coursework procedure writes or needs but that nothing returned:

| Procedure | Why it was needed |
| --- | --- |
| `userCredentials` | Sign-in by email, and a hash cannot be compared inside SQL. |
| `ViewStudentMobiles` | `addMobile` stores phone numbers. Nothing listed them. |
| `StudentViewProgressReports` | A student could add and fill reports but not see which exist. |
| `SupViewProgressReports` | A supervisor could evaluate a report but not read it. |
| `SupViewDefenses` | `AddExaminer` and `AddGrade` work on an existing defense. Nothing listed a supervisor's defenses. |
| `ViewExaminerProfile` | The edit page needs the current values. |

Changed procedures:

| Procedure | Change |
| --- | --- |
| `studentRegister`, `examinerRegister`, `editMyProfile`, `editExaminerProfile` | `@password` is `varchar(200)`, so the hash is not cut off. Bodies unchanged. |
| `supervisorRegister` | `@password` is `varchar(200)`. The name is stored as "first last". The original joined the two without a space. |
| `AddExaminer` | Takes `@email`. The original stored the examiner's name in the email column and always created a new user, so an examiner who had registered could never be given a defense. It now assigns the examiner with that email, and creates one only if there is none. `@Password` and `@fieldOfWork` are wider. |
| `AdminListSup`, `AdminViewSupervisorProfile` | No longer return the password column. |
| `SupViewProfile` | No longer returns the password column. Filters by `@supervisorID`. The original returned every supervisor. |
| `ViewSupStudentsYears` | Filters by `@supervisorID`. The original returned every student. Also returns student id, GUC flag and thesis serial number, title, type and end date. |
| `AdminUpdateExtension` | Treats a null number of extensions as 0. The original left it null. |
| `ViewCoursesGrades` | Also returns course code and credit hours. The original returned the grade alone. |
| `availableCourses` | Also returns id, credit hours and fees. |
| `addPublication` | Returns the id of the new publication, which `linkPubThesis` needs. Title, host and place are as wide as their columns (100). |
| `listThesisAttendedExaminer` | Also returns thesis serial number and defense date, location, grade and comment. |

## Passwords

The portal hashes passwords in the application, in `web/GUCera1/Code/PasswordHasher.cs`: PBKDF2 with HMAC-SHA256, 100,000 iterations and a random 16 byte salt per password.
The stored string is `PBKDF2-SHA256$100000$<salt>$<hash>`, both parts in base64.

The procedures only store and return that string. Registration and profile pages hash before calling them. The sign-in page reads the hash with `userCredentials` and checks the typed password against it.
A row that still holds a plain-text password cannot sign in through the portal.

## Notes on the procedures

How the coursework procedures behave. The portal works with them as they are.

- No procedure checks who is calling it. Access control is done by the web pages. In the Docker setup the application's database login may only execute procedures.
- No procedure creates an admin, a thesis, a thesis registration or a course payment, and none sets a GPA or marks an installment as paid. Such rows have to be inserted with SQL. The demo data script does that.
- `AddCommentsGrade` has no examiner parameter. It sets the comment for every examiner of the defense.
- `AddDefenseGrade` does not check that the caller is an examiner of that defense. The page only offers the examiner's own defenses.
- Publications have no owner. `linkPubThesis` links any publication to any thesis. The page only offers the student's own theses.
- `ViewExamSupDefense` takes a date but does not use it, and only covers GUC students' theses.
- `FillProgressReport` sets the report date to the current time. The date given to `AddProgressReport` is lost as soon as the report is filled in, so the demo reports all show the day the database was loaded.
- `AdminIssueThesisPayment` replaces the payment of a thesis without removing the old one.
- `AdminIssueInstallPayment` fails on its primary key if it is run twice for one payment and date. The page reports that.
- `linkCourseStudent` checks that any course exists, not the given one. A wrong course id is then stopped by the foreign key.
- Phone numbers are stored as `int`, so leading zeros are lost and numbers above 2147483647 do not fit.
- Grades are `decimal(4,2)`, so 100 does not fit. `addStudentCourseGrade` takes a `decimal` with no scale, so course grades are whole numbers.
- `userLogin` compares plain text. It is kept but unused.
