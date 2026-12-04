-- Portal fixes, 2026.
-- Run after 01-database.sql and 02-web-app-procedures.sql.
-- The first two scripts are left as they were. Everything the finished web
-- portal needs on top of them is in this file: one schema change, procedures
-- that were changed, and procedures that were added. Each block says why.
-- The script can be run more than once.
use PostGradOffice;
go

------------------------------------------------------------------------
-- 1. Schema
------------------------------------------------------------------------

-- The portal stores a PBKDF2 hash string (about 90 characters) in this
-- column instead of the plain password. varchar(30) is too short for it.
alter table PostGradUser alter column password varchar(200) not null;
go

-- Sign-in is by email, so an email may belong to one user only.
if not exists (select * from sys.indexes where name = 'UQ_PostGradUser_email')
    create unique index UQ_PostGradUser_email on PostGradUser(email);
go

------------------------------------------------------------------------
-- 2. Added procedures
------------------------------------------------------------------------

-- Looks a user up by email (sign-in) or by id, and returns the stored
-- password hash, the user type (0 student, 1 admin, 2 supervisor,
-- 3 examiner, same rule as userLogin), whether a student is a GUC student,
-- and a display name. The portal checks the password itself, because the
-- hash cannot be compared in SQL. Replaces userLogin for the portal.
create or alter proc userCredentials
@email varchar(50) = null,
@id int = null
as
select u.id, u.email, u.password,
    case
        when exists(select 1 from Examiner e where e.id = u.id) then 3
        when exists(select 1 from Supervisor s where s.id = u.id) then 2
        when exists(select 1 from Admin a where a.id = u.id) then 1
        when exists(select 1 from GucianStudent g where g.id = u.id) then 0
        when exists(select 1 from NonGucianStudent n where n.id = u.id) then 0
    end as type,
    cast(case when exists(select 1 from GucianStudent g where g.id = u.id) then 1 else 0 end as bit) as gucian,
    coalesce(
        (select e.name from Examiner e where e.id = u.id),
        (select s.name from Supervisor s where s.id = u.id),
        (select g.firstName + ' ' + g.lastName from GucianStudent g where g.id = u.id),
        (select n.firstName + ' ' + n.lastName from NonGucianStudent n where n.id = u.id),
        u.email) as name
from PostGradUser u
where (@email is not null and u.email = @email)
   or (@id is not null and u.id = @id)
go

-- Lists a student's phone numbers. addMobile stores them, but nothing
-- read them back.
create or alter proc ViewStudentMobiles
@studentID int
as
select phone from GUCStudentPhoneNumber where id = @studentID
union
select phone from NonGUCStudentPhoneNumber where id = @studentID
go

-- Lists a student's progress reports. Without it a student cannot see
-- which report numbers exist or what was filled in.
create or alter proc StudentViewProgressReports
@studentID int
as
select r.thesisSerialNumber, t.title, r.no, r.date, r.state, r.description, r.eval
from GUCianProgressReport r inner join Thesis t on t.serialNumber = r.thesisSerialNumber
where r.sid = @studentID
union all
select r.thesisSerialNumber, t.title, r.no, r.date, r.state, r.description, r.eval
from NonGUCianProgressReport r inner join Thesis t on t.serialNumber = r.thesisSerialNumber
where r.sid = @studentID
order by thesisSerialNumber, no
go

-- Lists the progress reports of the theses a supervisor supervises.
-- EvaluateProgressReport sets an evaluation, but nothing let the
-- supervisor read the report first.
create or alter proc SupViewProgressReports
@supervisorID int
as
select r.thesisSerialNumber, t.title, s.firstName, s.lastName, r.no, r.date, r.state, r.description, r.eval
from GUCianProgressReport r
inner join GUCianStudentRegisterThesis reg on reg.serial_no = r.thesisSerialNumber and reg.sid = r.sid
inner join GucianStudent s on s.id = r.sid
inner join Thesis t on t.serialNumber = r.thesisSerialNumber
where reg.supid = @supervisorID
union all
select r.thesisSerialNumber, t.title, s.firstName, s.lastName, r.no, r.date, r.state, r.description, r.eval
from NonGUCianProgressReport r
inner join NonGUCianStudentRegisterThesis reg on reg.serial_no = r.thesisSerialNumber and reg.sid = r.sid
inner join NonGucianStudent s on s.id = r.sid
inner join Thesis t on t.serialNumber = r.thesisSerialNumber
where reg.supid = @supervisorID
order by thesisSerialNumber, no
go

-- Lists the defenses of the theses a supervisor supervises, with the
-- number of examiners on each. AddExaminer and AddGrade work on an
-- existing defense, and nothing let the supervisor see which exist.
create or alter proc SupViewDefenses
@supervisorID int
as
select d.serialNumber, t.title, d.date, d.location, d.grade,
    (select count(*) from ExaminerEvaluateDefense e
     where e.serialNo = d.serialNumber and e.date = d.date) as examiners
from Defense d inner join Thesis t on t.serialNumber = d.serialNumber
where exists(select 1 from GUCianStudentRegisterThesis r
             where r.serial_no = d.serialNumber and r.supid = @supervisorID)
   or exists(select 1 from NonGUCianStudentRegisterThesis r
             where r.serial_no = d.serialNumber and r.supid = @supervisorID)
order by d.date
go

-- Shows one examiner, so the edit page can show the current values.
create or alter proc ViewExaminerProfile
@examID int
as
select e.id, u.email, e.name, e.fieldOfWork, e.isNational
from Examiner e inner join PostGradUser u on u.id = e.id
where e.id = @examID
go

------------------------------------------------------------------------
-- 3. Changed procedures: password width
-- The bodies are unchanged. Only @password is wider, so the hash is not
-- cut off.
------------------------------------------------------------------------

create or alter proc studentRegister
@first_name varchar(20),
@last_name varchar(20),
@password varchar(200),
@faculty varchar(20),
@Gucian bit,
@email varchar(50),
@address varchar(50)
as
begin
insert into PostGradUser(email,password)
values(@email,@password)
declare @id int
SELECT @id=SCOPE_IDENTITY()
if(@Gucian=1)
insert into GucianStudent(id,firstName,lastName,faculty,address)
values(@id,@first_name,@last_name,@faculty,@address)
else
insert into NonGucianStudent(id,firstName,lastName,faculty,address)
values(@id,@first_name,@last_name,@faculty,@address)
end
go

-- Also changed: the name is stored as "first last". The original joined
-- the two without a space.
create or alter proc supervisorRegister
@first_name varchar(20),
@last_name varchar(20),
@password varchar(200),
@faculty varchar(20),
@email varchar(50)
as
begin
insert into PostGradUser(email,password)
values(@email,@password)
declare @id int
SELECT @id=SCOPE_IDENTITY()
insert into Supervisor(id,name,faculty)
values(@id,left(@first_name+' '+@last_name,20),@faculty)
end
go

create or alter proc examinerRegister
@isNational bit,
@first_name varchar(20),
@last_name varchar(20),
@password varchar(200),
@fieldOfWork varchar(100),
@email varchar(50)
as
begin
insert into PostGradUser(email,password) values(@email,@password)
declare @id int
set @id = SCOPE_IDENTITY()
insert into Examiner(id,name,fieldOfWork,isNational)
values(@id,left(@first_name+' '+@last_name,20),@fieldOfWork,@isNational)
end
go

create or alter proc editMyProfile
@studentID int, @firstName varchar(20), @lastName varchar(20), @password
varchar(200), @email
varchar(50)
, @address varchar(50), @type varchar(3)
as
update GucianStudent
set firstName = @firstName, lastName = @lastName, address = @address, type
= @type
where id = @studentID
update NonGucianStudent
set firstName = @firstName, lastName = @lastName, address = @address, type
= @type
where id = @studentID
update PostGradUser
set email = @email, password = @password
where id = @studentID
go

create or alter proc editExaminerProfile
@examID int,
@isNational bit,
@firstName varchar(20),
@lastName varchar(20),
@password varchar(200),
@fieldOfWork varchar(100),
@email varchar(50)
as
begin
update PostGradUser set email=@email, password=@password where id=@examID
update Examiner
set name=left(@firstName+' '+@lastName,20), fieldOfWork=@fieldOfWork, isNational=@isNational
where id=@examID
end
go

------------------------------------------------------------------------
-- 4. Changed procedures: behaviour
------------------------------------------------------------------------

-- The original stored the examiner's name in the email column and always
-- created a new user, so an examiner who had registered could never be
-- given a defense. Now takes @email. If an examiner with that email
-- exists, that examiner is assigned to the defense. Otherwise the
-- examiner is created first. @Password is a hash, see section 3.
create or alter proc AddExaminer
@ThesisSerialNo int, @DefenseDate Datetime, @ExaminerName
varchar(20),@Password varchar(200),
@National bit, @fieldOfWork varchar(100), @email varchar(50)
as
declare @id int
select @id = e.id
from Examiner e inner join PostGradUser u on u.id = e.id
where u.email = @email
if(@id is null)
begin
insert into PostGradUser(email,password) values(@email,@Password)
set @id = SCOPE_IDENTITY()
insert into Examiner(id,name,fieldOfWork,isNational) values(@id,@ExaminerName,@fieldOfWork,@National)
end
if(not exists(select * from ExaminerEvaluateDefense
where date = @DefenseDate and serialNo = @ThesisSerialNo and examinerId = @id))
insert into ExaminerEvaluateDefense(date,serialNo,examinerId,comment)
values(@DefenseDate,@ThesisSerialNo,@id,null)
go

-- The three supervisor listings returned the password column. Removed.
create or alter proc AdminListSup
As
Select u.id,u.email,s.name, s.faculty
from PostGradUser u inner join Supervisor s on u.id = s.id
go

create or alter proc AdminViewSupervisorProfile
@supId int
As
Select u.id,u.email,s.name, s.faculty
from PostGradUser u inner join Supervisor s on u.id = s.id
WHERE @supId = s.id
go

-- Also changed: the original ignored @supervisorID and returned every
-- supervisor.
create or alter proc SupViewProfile
@supervisorID int
As
select u.id,u.email,s.name,s.faculty
from PostGradUser u inner join Supervisor s on u.id=s.id
where s.id=@supervisorID
go

-- The original ignored @supervisorID and returned every student. It now
-- filters by supervisor. It also returns the student id, whether the
-- student is a GUC student, and the thesis serial number, title, type and
-- end date. The other supervisor pages need those to offer a list of the
-- supervisor's own theses.
create or alter proc ViewSupStudentsYears
@supervisorID int
As
select s.id as studentId, s.firstName, s.lastName, cast(1 as bit) as gucian,
t.serialNumber, t.title, t.type, t.endDate, t.years
from GUCianStudentRegisterThesis sr inner join GucianStudent s on
sr.sid=s.id
inner join Thesis t on t.serialNumber=sr.serial_no
where sr.supid=@supervisorID
union
select s.id, s.firstName, s.lastName, cast(0 as bit),
t.serialNumber, t.title, t.type, t.endDate, t.years
from NonGUCianStudentRegisterThesis sr inner join NonGucianStudent s on
sr.sid=s.id
inner join Thesis t on t.serialNumber=sr.serial_no
where sr.supid=@supervisorID
go

-- The original added 1 to noOfExtensions without handling null, so a
-- thesis that never had an extension stayed at null.
create or alter proc AdminUpdateExtension
@ThesisSerialNo int
As
update Thesis
set noOfExtensions=isnull(noOfExtensions,0)+1
where serialNumber=@ThesisSerialNo
go

-- The original returned only the grade, without saying which course it
-- belongs to. Now returns the course code and credit hours as well.
create or alter proc ViewCoursesGrades
@studentID int
as
select c.code, c.creditHours, tc.grade
from NonGucianStudentTakeCourse tc inner join Course c on c.id = tc.cid
where tc.sid = @studentID
go

-- Re-created in 2026 with only the course code. Now returns the id,
-- credit hours and fees as well. The admin course page needs the id.
create or alter proc availableCourses
as
select id, code, creditHours, fees from Course
go

-- Now returns the id of the new publication. linkPubThesis needs that id
-- and nothing else reported it.
create or alter proc addPublication
@title varchar(100), @pubDate datetime, @host varchar(100), @place
varchar(100), @accepted bit
as
insert into Publication(title,dateOfPublication,place,accepted,host)
values(@title,@pubDate,@place,@accepted,@host)
select cast(SCOPE_IDENTITY() as int) as id
go

-- Re-created in 2026 with title, student and supervisor only. Now also
-- returns the thesis serial number and the defense date, location, grade
-- and the examiner's own comment. AddDefenseGrade and AddCommentsGrade
-- need the serial number and date.
create or alter proc listThesisAttendedExaminer
@examId int
as
select T.serialNumber, T.title, E.date as defenseDate, D.location, D.grade, E.comment,
G.firstName as StudentFirstName, G.lastName as StudentLastName, S.name as Supervisorname
from ExaminerEvaluateDefense E
inner join Defense D on D.serialNumber=E.serialNo and D.date=E.date
inner join Thesis T on T.serialNumber=E.serialNo
inner join GUCianStudentRegisterThesis R on R.serial_no=T.serialNumber
inner join GucianStudent G on G.id=R.sid
inner join Supervisor S on S.id=R.supid
where E.examinerId=@examId
union
select T.serialNumber, T.title, E.date, D.location, D.grade, E.comment,
N.firstName, N.lastName, S.name
from ExaminerEvaluateDefense E
inner join Defense D on D.serialNumber=E.serialNo and D.date=E.date
inner join Thesis T on T.serialNumber=E.serialNo
inner join NonGUCianStudentRegisterThesis R on R.serial_no=T.serialNumber
inner join NonGucianStudent N on N.id=R.sid
inner join Supervisor S on S.id=R.supid
where E.examinerId=@examId
go
