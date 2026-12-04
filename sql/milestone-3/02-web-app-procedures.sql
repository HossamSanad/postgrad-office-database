-- Procedures called by the web application, in addition to the main
-- database script. Written in 2026 from the parameters and result columns
-- the pages use (Examiner.aspx, ExaminerUpdateData.aspx,
-- ViewAllThesisIattended.aspx, addExandDefense.aspx, courses.aspx).
use PostGradOffice;
go
create proc examinerRegister
@isNational bit,
@first_name varchar(20),
@last_name varchar(20),
@password varchar(30),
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
create proc editExaminerProfile
@examID int,
@isNational bit,
@firstName varchar(20),
@lastName varchar(20),
@password varchar(30),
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
create proc listThesisAttendedExaminer
@examId int
as
select T.title, G.firstName as StudentFirstName, G.lastName as StudentLastName, S.name as Supervisorname
from ExaminerEvaluateDefense E
inner join Thesis T on T.serialNumber=E.serialNo
inner join GUCianStudentRegisterThesis R on R.serial_no=T.serialNumber
inner join GucianStudent G on G.id=R.sid
inner join Supervisor S on S.id=R.supid
where E.examinerId=@examId
union
select T.title, N.firstName, N.lastName, S.name
from ExaminerEvaluateDefense E
inner join Thesis T on T.serialNumber=E.serialNo
inner join NonGUCianStudentRegisterThesis R on R.serial_no=T.serialNumber
inner join NonGucianStudent N on N.id=R.sid
inner join Supervisor S on S.id=R.supid
where E.examinerId=@examId
go
create proc AddDefense
@ThesisSerialNo int,
@DefenseDate datetime,
@DefenseLocation varchar(15)
as
if not exists(select * from Defense where serialNumber=@ThesisSerialNo and date=@DefenseDate)
insert into Defense values(@ThesisSerialNo,@DefenseDate,@DefenseLocation,null)
go
create proc availableCourses
as
select code as name from Course
go
