-- Demo data for the web portal, 2026. Optional.
-- Run after 01-database.sql, 02-web-app-procedures.sql and 03-portal-fixes.sql,
-- on a database that has no users yet.
--
-- All names are invented. Every account below has the password
--     Postgrad#2026
-- The column holds its PBKDF2 hash, as the portal would store it.
--
-- Where a stored procedure exists, the data goes through it. The course
-- database has no procedure that creates an admin, a thesis, a thesis
-- registration or a course payment, and none that sets a GPA. Those rows are
-- inserted directly and marked "direct".
use PostGradOffice;
go
set nocount on;
if exists (select * from PostGradUser)
begin
    print 'PostGradUser is not empty. Demo data was not loaded.';
    set noexec on;
end
go

declare @pw varchar(200) = 'PBKDF2-SHA256$100000$4cof5T07zFlDUYfxCuq8Rw==$9JkRj8Ld2chKBeLdrSmgdTfmb2XIr4VN/DpQf0TNIDU=';

-- Users ---------------------------------------------------------------

-- direct: no procedure creates an admin
insert into PostGradUser(email, password) values ('admin@example.com', @pw);
insert into Admin(id) values (SCOPE_IDENTITY());

exec supervisorRegister 'Nadia', 'Farouk', @pw, 'Media Engineering', 'nadia.farouk@example.com';
exec supervisorRegister 'Karim', 'Soliman', @pw, 'Management', 'karim.soliman@example.com';

exec studentRegister 'Laila', 'Mansour', @pw, 'Media Engineering', 1, 'laila.mansour@example.com', '12 Nile Street, Cairo';
exec studentRegister 'Youssef', 'Adel', @pw, 'Media Engineering', 1, 'youssef.adel@example.com', '4 Palm Road, Giza';
exec studentRegister 'Mariam', 'Tawfik', @pw, 'Management', 0, 'mariam.tawfik@example.com', '27 Garden Square, Cairo';
exec studentRegister 'Tarek', 'Zaki', @pw, 'Media Engineering', 0, 'tarek.zaki@example.com', '9 Harbour Lane, Alexandria';

exec examinerRegister 1, 'Hala', 'Sabry', @pw, 'Machine learning', 'hala.sabry@example.com';

declare @nadia int = (select id from PostGradUser where email = 'nadia.farouk@example.com');
declare @karim int = (select id from PostGradUser where email = 'karim.soliman@example.com');
declare @laila int = (select id from PostGradUser where email = 'laila.mansour@example.com');
declare @youssef int = (select id from PostGradUser where email = 'youssef.adel@example.com');
declare @mariam int = (select id from PostGradUser where email = 'mariam.tawfik@example.com');
declare @tarek int = (select id from PostGradUser where email = 'tarek.zaki@example.com');

-- direct: no procedure sets the degree without also rewriting the password, and none sets the GPA
update GucianStudent set type = 'MSc', GPA = 1.45 where id = @laila;
update GucianStudent set type = 'PhD', GPA = 1.90 where id = @youssef;
update NonGucianStudent set type = 'MSc', GPA = 2.10 where id = @mariam;
update NonGucianStudent set type = 'MSc', GPA = 1.70 where id = @tarek;

exec addUndergradID @laila, '281045';
exec addUndergradID @youssef, '254872';
exec addMobile @laila, '1005550142';
exec addMobile @mariam, '1115550178';

-- Theses --------------------------------------------------------------

-- direct: no procedure creates a thesis or registers a student and supervisor for it
insert into Thesis(field, type, title, startDate, endDate, defenseDate, grade, payment_id, noOfExtensions) values
('Computer Science', 'MSc', 'Graph Neural Networks for Traffic Forecasting', '2025-09-01', '2027-08-31', null, null, null, 0),
('Electronics', 'PhD', 'Low-Power Sensor Networks for Greenhouses', '2024-02-01', '2028-01-31', '2027-03-18', null, null, 1),
('Economics', 'MSc', 'Pricing Models for Ride Sharing', '2025-02-01', '2027-01-31', null, null, null, 0),
('Computer Science', 'MSc', 'Arabic Text Summarisation with Small Models', '2023-09-01', '2025-08-31', '2025-06-15', null, null, 0),
('Computer Science', 'PhD', 'Voting Protocols on Public Ledgers', '2025-10-01', '2029-09-30', null, null, null, 0);

declare @t1 int = (select serialNumber from Thesis where title like 'Graph Neural%');
declare @t2 int = (select serialNumber from Thesis where title like 'Low-Power%');
declare @t3 int = (select serialNumber from Thesis where title like 'Pricing Models%');
declare @t4 int = (select serialNumber from Thesis where title like 'Arabic Text%');
declare @t5 int = (select serialNumber from Thesis where title like 'Voting Protocols%');

insert into GUCianStudentRegisterThesis(sid, supid, serial_no) values (@laila, @nadia, @t1), (@youssef, @karim, @t2), (@youssef, @karim, @t5);
insert into NonGUCianStudentRegisterThesis(sid, supid, serial_no) values (@mariam, @nadia, @t3), (@tarek, @karim, @t4);

-- Progress reports ----------------------------------------------------

exec AddProgressReport @t1, '2026-03-01', @laila, 1;
exec FillProgressReport @t1, 1, 30, 'Literature review finished. Data set of loop detector counts collected and cleaned.', @laila;
exec EvaluateProgressReport @nadia, @t1, 1, 3;
exec AddProgressReport @t1, '2026-09-01', @laila, 2;
exec FillProgressReport @t1, 2, 55, 'Baseline models trained. First graph model beats the baseline on two of three corridors.', @laila;

exec AddProgressReport @t2, '2026-06-01', @youssef, 1;
exec FillProgressReport @t2, 1, 60, 'Second prototype board built. Field test in one greenhouse ran for eight weeks.', @youssef;
exec EvaluateProgressReport @karim, @t2, 1, 2;

-- The latest report of this thesis is evaluated 0, so the supervisor can cancel it.
exec AddProgressReport @t5, '2026-10-01', @youssef, 2;
exec FillProgressReport @t5, 2, 5, 'No measurable progress this term.', @youssef;
exec EvaluateProgressReport @karim, @t5, 2, 0;

exec AddProgressReport @t3, '2026-05-01', @mariam, 1;
exec FillProgressReport @t3, 1, 40, 'Survey of 400 riders completed. Demand model estimated for weekdays.', @mariam;

-- Publications --------------------------------------------------------

declare @pub table (id int);
insert into @pub exec addPublication 'Short-Term Traffic Forecasting on Urban Corridors', '2026-05-20', 'Workshop on Mobility Data', 'Cairo', 1;
declare @p1 int = (select max(id) from @pub);
exec linkPubThesis @p1, @t1;
insert into @pub exec addPublication 'Duty Cycling for Greenhouse Sensor Nodes', '2025-11-03', 'Journal of Embedded Sensing', 'Online', 1;
declare @p2 int = (select max(id) from @pub);
exec linkPubThesis @p2, @t2;
insert into @pub exec addPublication 'Summarising Arabic News with Distilled Models', '2025-03-12', 'Regional Language Technology Meeting', 'Alexandria', 0;
declare @p3 int = (select max(id) from @pub);
exec linkPubThesis @p3, @t4;

-- Courses (non-GUC students) --------------------------------------------

exec AddCourse 'CSEN901', 4, 6000;
exec AddCourse 'MNGT802', 3, 4500;
exec AddCourse 'MATH803', 4, 5000;
declare @c1 int = (select id from Course where code = 'CSEN901');
declare @c2 int = (select id from Course where code = 'MNGT802');
declare @c3 int = (select id from Course where code = 'MATH803');

exec linkCourseStudent @c2, @mariam;
exec addStudentCourseGrade @c2, @mariam, 84;
exec linkCourseStudent @c3, @mariam;
exec linkCourseStudent @c1, @tarek;
exec addStudentCourseGrade @c1, @tarek, 91;
exec linkCourseStudent @c3, @tarek;
exec addStudentCourseGrade @c3, @tarek, 77;

-- Payments and installments ---------------------------------------------

declare @ok bit;
exec AdminIssueThesisPayment @t1, 24000, 4, 50, @ok output;
declare @pay1 int = (select payment_id from Thesis where serialNumber = @t1);
exec AdminIssueInstallPayment @pay1, '2026-03-01';

exec AdminIssueThesisPayment @t3, 18000, 3, 0, @ok output;
declare @pay3 int = (select payment_id from Thesis where serialNumber = @t3);
exec AdminIssueInstallPayment @pay3, '2026-06-01';

-- direct: no procedure creates a course payment
insert into Payment(amount, noOfInstallments, fundPercentage) values (4500, 2, 0);
declare @pay4 int = SCOPE_IDENTITY();
insert into NonGucianStudentPayForCourse(sid, paymentNo, cid) values (@mariam, @pay4, @c2);
exec AdminIssueInstallPayment @pay4, '2026-10-01';

-- direct: no procedure marks an installment as paid
update Installment set done = 1 where paymentId = @pay1 and date = '2026-03-01';

-- Defenses --------------------------------------------------------------

-- A finished thesis: defended, graded and commented.
exec AddDefenseNonGucian @t4, '2025-06-15 10:00', 'C7.201';
exec AddExaminer @t4, '2025-06-15 10:00', '', '', 1, '', 'hala.sabry@example.com';
exec AddExaminer @t4, '2025-06-15 10:00', 'Peter Lindqvist', @pw, 0, 'Natural language processing', 'peter.lindqvist@example.com';
exec AddDefenseGrade @t4, '2025-06-15 10:00', 88.5;
exec AddCommentsGrade @t4, '2025-06-15 10:00', 'Clear presentation. The evaluation on news text is convincing.';
exec AddGrade @t4;

-- A defense that is still to be graded.
exec AddDefenseGucian @t2, '2027-03-18 11:30', 'D4.105';
exec AddExaminer @t2, '2027-03-18 11:30', '', '', 1, '', 'hala.sabry@example.com';

print 'Demo data loaded.';
go
set noexec off;
go
