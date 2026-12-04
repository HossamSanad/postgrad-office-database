# Changelog

## 2026-12 — portal rework

The 2021 portal was reworked so that every role can sign in and do its work against the milestone 3 database. Incomplete pages were completed.

### Web

- Sign-in is by email through `userCredentials`.
- `cancelThesis.aspx` uses the number of rows `CancelThesis` changed.
- One connection string, `PostGradOffice` in `Web.config`, read in one place (`Code/Db.cs`).
- One set of session keys, set at sign-in and read through the base page.
- Every page checks sign-in and role (`Code/PortalPage.cs`).
- Input is validated on every form. Database errors are shown as messages.
- Passwords are hashed with PBKDF2 in the application.
- `Site.Master` with header, role menu and footer, and `Content/site.css`.
- A sign-out button and a redirect to the role's home page after sign-in.
- 8 added pages: `Default`, `EditStudentProfile`, `StudentPayments`, `SupervisorProfile`, `AdminSupervisorProfile`, `AdminStudents`, `AdminCourses`, `AdminReports`.
- Lists on the existing pages, so users choose a thesis, report or defense from their own rows instead of typing numbers.
- 4 pages merged into others: `courses.aspx` (now `ViewCoursesGrades.aspx`), `GStudentRegister.aspx` and `NGStudentRegister.aspx` (now `StudentRegister.aspx`), `OnGoingThesis.aspx` (now part of `viewThesis.aspx`).
- The `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` package was removed, so the project builds without a package restore.

### SQL, milestone 3

- `01-database.sql`: `go` batch separators added so the script loads in one run, test statements removed from procedure bodies, one column name corrected, two duplicate procedure definitions dropped.
- `addMobile`: the insert now names its columns, (phone, id) as the tables declare them.
- `AdminViewStudentThesisBySupervisor`: `Supervisors on` is now `Supervisor s on`.
- `searchThesis`: the parameter is `varchar(100)`, the length of the title column, so the whole search text is used.
- `02-web-app-procedures.sql`: five procedures the web pages call (`examinerRegister`, `editExaminerProfile`, `listThesisAttendedExaminer`, `AddDefense`, `availableCourses`), re-created from the parameters and result columns the pages use.
- `03-portal-fixes.sql`: `PostGradUser.password` widened to `varchar(200)`, a unique index on the email, 6 added procedures and 15 changed ones. Each is listed with its reason in [docs/procedures.md](docs/procedures.md#changes-in-03-portal-fixessql). It runs on top of the first two scripts and leaves them as they are.
- `04-demo-data.sql`: optional demo data with invented names. It uses the procedures where one exists.

### SQL, milestone 2

- Sample data: names and email addresses are invented, and the addresses use `example.com`.
- Sample data: supervisor 9 was added, so the two progress report rows that reference it load.
- `02-procedures.sql`: one stray comment line was removed. No statement changed.

### Docker, checks and docs

- `docker-compose.yml`, `web/Dockerfile`, `docker/init-db.sh`, `.env.example`: SQL Server and the portal in containers. The portal runs on Mono with XSP.
- `tests/e2e/`: 53 scripted browser checks and the screenshot script.
- `docs/procedures.md`: all 56 milestone 3 procedures by role, with parameters, purpose and origin.
- `docs/web-pages.md`: all 41 pages with role and procedures.
- `docs/screenshots/`.

### Verified

- The portal builds and runs on Mono 6.12 with XSP4 in Docker against SQL Server 2022.
- The browser checks pass, 53 of 53: visitor 5, student 16, admin 12, supervisor 11, examiner 7, across roles 2.
- Both milestones load without errors on SQL Server 2022. `03-portal-fixes.sql` can be run twice.
- Every milestone 3 procedure and the `deleteSupervisor` trigger was called at least once with test data.
- The solution compiles with `msbuild` on Mono.

## 2021 — original coursework

- Milestone 1: EER diagram and relational schema.
- Milestone 2: tables, stored procedures and sample data on the team's own schema.
- Milestone 3: ASP.NET Web Forms application on the schema handed out by the course. It ran on Windows with Visual Studio and SQL Server and was hosted online for the course submission (since taken down).
