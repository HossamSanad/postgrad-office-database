# Postgraduate Office Database

A database and web portal for a university postgraduate office: students, supervisors, theses, defenses, publications, courses and payments.

![Student dashboard](docs/screenshots/03-student-dashboard.png)

This started as a team project for the Databases I course at the German University in Cairo, Winter 2021, built in three milestones: data model, SQL implementation, and an ASP.NET web application on top of the stored procedures. I built the examiner component in 2021; Mohamed built the student component, Eslam the supervisor component and Omar the admin component.

The original 2021 portal ran on Windows with Visual Studio and SQL Server. The original version was hosted online for the course submission (since taken down). In 2026 I reworked it: I repaired the SQL scripts, rebuilt every page on one master page, added the remaining pages, a Docker setup (Mono and SQL Server) and 53 browser checks. See [Verification](#verification).

## Contents

| Path | Purpose |
| --- | --- |
| [`docs/eerd.pdf`](docs/eerd.pdf) | enhanced entity-relationship diagram (milestone 1) |
| [`docs/relational-schema.txt`](docs/relational-schema.txt) | relational schema mapped from the diagram, as submitted in 2021 (not edited) |
| [`docs/procedures.md`](docs/procedures.md) | every milestone 3 stored procedure, by role, with parameters, purpose and origin |
| [`docs/web-pages.md`](docs/web-pages.md) | every web page, its role and the procedures it calls |
| `sql/milestone-2/` | the team's own implementation: 22 tables, 44 stored procedures and sample data |
| `sql/milestone-3/01-database.sql` | the database for the web application: 22 tables, 45 stored procedures, 1 trigger |
| `sql/milestone-3/02-web-app-procedures.sql` | five procedures the 2021 pages call, re-created in 2026 |
| `sql/milestone-3/03-portal-fixes.sql` | 2026: what the finished portal needs on top (wider password column, 6 added and 15 changed procedures) |
| `sql/milestone-3/04-demo-data.sql` | 2026: optional demo data with invented names |
| `web/` | ASP.NET Web Forms application in C#, 41 pages, and a Dockerfile |
| `docker-compose.yml`, `docker/` | SQL Server and the portal in containers |
| `tests/e2e/` | scripted browser checks of every role |
| [`CHANGELOG.md`](CHANGELOG.md) | what was changed in 2026 |

Milestone 2 and milestone 3 use different schemas: milestone 2 is the team's own design, milestone 3 uses the schema the course handed out for the web application.

## Model highlights

- Users specialise into admins, supervisors, examiners and students; students into GUC and non-GUC students
- A thesis has supervisors, progress reports, a defense with examiners, and linked publications
- Payments are split into installments
- Non-GUC students take courses with grades and fees

![EER diagram](docs/eerd.png)

The diagram is wide. [`docs/eerd.pdf`](docs/eerd.pdf) is the full-size version.

## Web portal

Each role signs in with email and password and gets its own menu. Every page calls stored procedures through ADO.NET.

- **Students** register as a GUC or non-GUC student, view and edit their profile, add phone numbers, see their theses, add and fill in progress reports and see how they were evaluated, add publications and link them to a thesis, and see payments and installments. Non-GUC students also see their courses and grades.
- **Supervisors** register, edit their profile, list their students and theses, view a student's publications, read and evaluate progress reports, add a defense, add examiners to it, copy the defense grade to the thesis, and cancel a thesis whose latest report was evaluated 0.
- **Examiners** register or are created by a supervisor, edit their profile, list the defenses they attended, grade and comment on a defense, and search theses by title.
- **Admins** list supervisors and theses, see how many theses are ongoing, list students with ongoing theses, issue a thesis payment and its installments, extend a thesis, manage courses, enrolments and course grades, and list accepted publications and defenses.

| | |
| --- | --- |
| ![Sign in](docs/screenshots/01-sign-in.png) | ![Register as a student](docs/screenshots/02-register-student.png) |
| Sign in | Student registration |
| ![Student progress reports](docs/screenshots/04-student-progress-reports.png) | ![Student payments](docs/screenshots/05-student-payments.png) |
| Student: progress reports | Student: payments and installments |
| ![Supervisor progress reports](docs/screenshots/06-supervisor-progress-reports.png) | ![Supervisor defenses](docs/screenshots/07-supervisor-defenses.png) |
| Supervisor: evaluate a progress report | Supervisor: defenses and examiners |
| ![Examiner defenses](docs/screenshots/08-examiner-defenses.png) | ![Admin theses](docs/screenshots/09-admin-theses.png) |
| Examiner: defenses attended | Admin: all theses |
| ![Validation](docs/screenshots/10-admin-payment-validation.png) | ![Phone](docs/screenshots/11-student-courses-phone.png) |
| Form validation | Courses on a phone-sized screen |

How the pages are built, and the list of all pages, is in [docs/web-pages.md](docs/web-pages.md).

## Run with Docker

This starts SQL Server and the portal. It needs Docker and nothing else.

```bash
cp .env.example .env        # then open .env and set the two passwords
docker compose up --build
```

Open <http://localhost:8080>. The first start takes a minute or two.

The database is created from the four milestone 3 scripts, including the demo data. Demo accounts, all with the password `Postgrad#2026`:

| Role | Email |
| --- | --- |
| Admin | `admin@example.com` |
| Supervisor | `nadia.farouk@example.com`, `karim.soliman@example.com` |
| GUC student | `laila.mansour@example.com`, `youssef.adel@example.com` |
| Non-GUC student | `mariam.tawfik@example.com`, `tarek.zaki@example.com` |
| Examiner | `hala.sabry@example.com`, `peter.lindqvist@example.com` |

Notes:

- The passwords in `.env` are for the database, not for the portal. `.env` is not committed.
- The web container runs the project on [Mono](https://www.mono-project.com) with the XSP web server, not on .NET Framework and IIS. It is a way to try the portal, not a production setup.
- The portal connects as the login `portal_app`, which may only execute stored procedures.
- `docker compose down -v` removes the database. Set `LOAD_DEMO_DATA=0` in `.env` to start without demo data. There is then no admin, because no procedure creates one.
- The SQL Server image is built for Intel processors. On Apple Silicon, Docker Desktop runs it through emulation.

## Run with Visual Studio

The web project is a Visual Studio web application project that targets .NET Framework 4.7.2.

1. Create the database: run `01-database.sql`, `02-web-app-procedures.sql`, `03-portal-fixes.sql` and, if wanted, `04-demo-data.sql` from `sql/milestone-3/` in this order, for example in SQL Server Management Studio.
2. Open `web/GUCera1.sln` in Visual Studio on Windows (workload "ASP.NET and web development").
3. Check the connection string `PostGradOffice` in `web/GUCera1/Web.config`. It points at `(localdb)\MSSQLLocalDB` with Windows sign-in.
4. Start with IIS Express (F5).

## Run the SQL only

Any SQL Server works. With Docker:

```bash
docker run -d --name pgoffice -e ACCEPT_EULA=Y -e MSSQL_SA_PASSWORD='<password>' \
  -v "$PWD/sql:/sql:ro" mcr.microsoft.com/mssql/server:2022-latest

# milestone 3: creates the PostGradOffice database
for f in 01-database 02-web-app-procedures 03-portal-fixes 04-demo-data; do
  docker exec pgoffice /opt/mssql-tools18/bin/sqlcmd -C -U sa -P '<password>' -i /sql/milestone-3/$f.sql
done

# milestone 2: run the three files in order inside an empty database
docker exec pgoffice /opt/mssql-tools18/bin/sqlcmd -C -U sa -P '<password>' -Q "create database M2"
for f in 01-tables 02-procedures 03-sample-data; do
  docker exec pgoffice /opt/mssql-tools18/bin/sqlcmd -C -U sa -P '<password>' -d M2 -i /sql/milestone-2/$f.sql
done
```

The first two milestone 3 scripts alone give the coursework database as it was, with plain-text passwords.

## Limitations

- **The portal is coursework, not a hardened system.** Passwords are hashed (PBKDF2, see [docs/procedures.md](docs/procedures.md#passwords)) and pages check sign-in and role. There is no HTTPS setup, no lockout after wrong passwords, no password reset and no email check.
- **Access control is in the web pages.** The stored procedures do not check who calls them. Anyone with direct database access can call any procedure.
- **Some things have no procedure and so no page**: creating an admin, a thesis, a thesis registration or a course payment, setting a GPA, marking an installment as paid. The demo data inserts these rows with SQL. A user who registers through the portal starts with no thesis.
- **Limits of the course schema show in the portal.** Phone numbers are whole numbers up to 2147483647. Grades stop at 99.99. A supervisor or examiner name has 20 characters. A defense has one comment shared by all its examiners. These and other gaps are listed in [docs/procedures.md](docs/procedures.md#notes-on-the-procedures).
- **Milestone 2 still stores plain-text passwords.** It is kept as the team's 2021 design. Do not reuse it.
- The demo data and the milestone 2 sample data use invented names.

## Verification

- `docker compose up --build` starts SQL Server 2022 and the portal (Mono 6.12 with XSP4) and creates the database from the four milestone 3 scripts.
- 53 browser checks in `tests/e2e/` drive the portal in Chromium against that stack: 5 as a visitor, 16 as students, 12 as admin, 11 as supervisors, 7 as examiners and 2 across roles. All 53 pass. The screenshots are taken by the same setup.
- Both milestones load cleanly on SQL Server 2022.
- The web project is a Visual Studio web application project that targets .NET Framework 4.7.2.

What changed in 2026 is listed in [CHANGELOG.md](CHANGELOG.md) and under History in [docs/web-pages.md](docs/web-pages.md#history).
