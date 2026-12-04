CREATE PROC StudentRegister
@first_name varchar(20),
@last_name varchar(20),
@password varchar(20),
@faculty varchar(20),
@Gucian bit,
@email varchar(50),
@address varchar(50)
as
declare @x int=0
if @Gucian = '1'
begin
insert  into PostGradUser values(@email,@password)

select @x=max(P.id)
from PostGradUser P
insert into GucianStudent (id,firstName,lastName,type,faculty,address,GPA,undergradID)
		values (@x,@first_name,@last_name,null,@faculty,@address,null,null)
end
else 
begin
insert  into PostGradUser values(@email,@password)
select @x=max(P.id)
from PostGradUser P
insert into NonGucianStudent (id,firstName,lastName,type,faculty,address,GPA)
		values (@x,@first_name,@last_name,null,@faculty,@address,null)
end
go
CREATE PROC SupervisorRegister 
@first_name varchar(20),
@last_name varchar(20),
@password varchar(20),
@faculty varchar(20),
@email varchar(50)
As

insert into postGradUser(email,password) values(@email,@password)
declare @idout int 
select @idout=max(P.id)
from PostGradUser P
declare @Myname varchar(40)
set @Myname = @first_name+@last_name
insert into Supervisor (id, name , faculty) values (@idout,@Myname,@faculty)
go
CREATE PROC userLogin
@ID int,
@password varchar(20),
@Success bit Output
as 

if(exists(select *
	from PostGradUser P
	where @ID = P.ID and @password =P.password) )
	set @Success= '1'
else
	set @Success = '0'
go
---Adding mobile number for students
CREATE PROC addMobile
@ID int,
@mobile_number varchar(20)
as
if (exists (select *
			from GucianStudent GS
			where @ID = GS.id
			))
	update GUCStudentPhoneNumber
	set phone = @mobile_number
	where id=@ID
if (exists (select *
			from NonGucianStudent S
			where @ID = S.id
			))
	update NonGUCStudentPhoneNumber
	set phone = @mobile_number
	where id=@ID
go
CREATE PROC AdminListSup
as
select *
from Supervisor S
go
CREATE PROC AdminViewSupervisorProfile
@supId int
as
select *
from Supervisor S
where @supId = S.id
go

CREATE PROC AdminViewAllTheses
as 
select *
from thesis
go

CREATE PROC AdminViewOnGoingTheses
@thesesCount int output
AS
select @thesesCount = count (serialNumber)
from thesis
where   endDate > GETDATE()
go
create proc AdminViewStudentThesisBySupervisor
As
select *
from (select * from GUCianStudentRegisterThesis union select * from NonGUCianStudentRegisterThesis) x1 
	inner join Thesis T on T.serialNumber=x1.serialNo 
	inner join Supervisor S on S.id=X1.supid
go
create proc AdminListNonGucianCourse
@courseID int
As
select NCS.firstName, NCS.lastName , C.code , N.grade
from NonGucianStudent NCS inner join NonGucianStudentTakeCourse N on NCS.id = N.sid 
                          inner join Course C on C.id = N.cid 
where C.id=@courseID
go
create proc AdminUpdateExtension
@ThesisSerialNo int
As 
declare @result int
select @result=T.noExtension+1
from Thesis T 
where T.serialNumber=@ThesisSerialNo
update Thesis
SET noExtension = @result

-- Issue a thesis payment.
---Signature:
---Name: AdminIssueThesisPayment
---Input: ThesisSerialNo int, amount decimal, noOfInstallments int, fundPercentage decimal
---Output: Success bit
go
create proc AdminIssueThesisPayment
@ThesisSerialNo int,
@amount decimal,
@noOfInstallments int,
@fundPercentage decimal,
@Success bit OUTPUT
AS
DECLARE @Y INT =null
SELECT @Y=T.payment_id FROM Thesis T WHERE T.serialNumber=@ThesisSerialNo

if((@ThesisSerialNo in (select T.serialNumber from Thesis T ))AND (@Y IS  NULL))
BEGIN
set @Success ='1'
Insert into Payment values(@amount,@noOfInstallments,@fundPercentage)
declare @x int=0
select @x=max(P.id)
from Payment P
UPDATE Thesis
SET payment_id=@x
where serialNumber=@ThesisSerialNo
END
ELSE 
	set @Success ='0'
go
CREATE PROC AdminViewStudentProfile
@sid int
AS
if (exists (select *
	      from GucianStudent GS 
	      where @sid = GS.id
		  )
		  )
		  select *
	      from GucianStudent GS 
	      where @sid = GS.id
else
    (select *
	from  NonGucianStudent NS
	where @sid = NS.id)
go
create procedure AdminIssueInstallPayment
@paymentID int, 
@InstallStartDate date
AS
begin

    DECLARE @no_of_installment int
    DECLARE @amount decimal
    select @no_of_installment = p.no_Installments,@amount = (p.amount * p.fundPercentage / 100) from payment p where p.id = @paymentID
    set @amount= @amount / @no_of_installment
    declare @i int
    set @i = 0
    while(@no_of_installment > 0)
    BEGIN
        declare @dateTime date
        set @dateTime = DATEADD(month, @i, @InstallStartDate)
        INSERT INTO Installment values(@dateTime,@paymentID,@amount,0)
        set @i = @i + 6
        set @no_of_installment = @no_of_installment - 1
    END

END
go
create PROC AdminListAcceptPublication
AS
select TP.serialNo , P.title
	from Publication P , ThesisHasPublication TP
	where accepted = '1' and p.id=TP.pubid
	GROUP BY TP.serialNo , P.title
go
CREATE PROC AddCourse
@courseCode varchar(10),
@creditHrs int,
@fees decimal
AS
if (not exists(select C.code
	           from Course C
	           where @courseCode = C.code))
insert into Course (fees,creditHours,code)
	values (@fees,@creditHrs,@courseCode)
go
CREATE PROC linkCourseStudent
@courseID int,
@studentID int
AS
if ( exists(select S.id
					from NonGucianStudent S
					where @studentID = S.id)) 
 insert into NonGucianStudentTakeCourse (sid,cid) 
		values (@studentID,@courseID)
else
print('Student is not found')
go
CREATE PROC addStudentCourseGrade
@courseID int,
@studentID int,
@grade decimal
AS
if( exists(select *
	       from NonGucianStudentTakeCourse T
	       where @courseID=T.cid and @studentID = T.sid))
update NonGucianStudentTakeCourse
set grade=@grade
else
print('The student doesn not take this course')
go
create PROC ViewExamSupDefense
@defenseDate datetime
AS
select s.name , Ex.name
from 
(select * from GUCianStudentRegisterThesis union select * from NonGUCianStudentRegisterThesis) y inner join Supervisor s on s.id = y.sid
inner join 
(select  D.serial_no from Defense D where D.date = @defenseDate ) x on x.serial_no = y.serialNo  inner join ExaminerEvaluateDefense E on x.serial_no = E.serialNo  
inner join Examiner Ex on Ex.id = E.examinerId
go
---Evaluate a student’s progress report, and give evaluation value 0 to 3.
CREATE PROCEDURE EvaluateProgressReport
@supervisorID int,
@thesisSerialNo int,
@progressReportNo int,
@evaluation int
AS
BEGIN
   DECLARE @studentId int
   SELECT @studentId = x3.sid 
   FROM (SELECT g1.serialNo,g1.sid,g1.supid FROM GUCianStudentRegisterThesis g1 UNION SELECT g2.serialNo,g2.sid,g2.supid FROM NonGUCianStudentRegisterThesis g2) x3
   WHERE x3.serialNo = @thesisSerialNo
   if(@thesisSerialNo IN (SELECT serialNo FROM GUCianStudentRegisterThesis))
    BEGIN
    UPDATE GUCianProgressReport 
    set supid=@supervisorID,
      eval=@evaluation
where thesisSerialNumber=@thesisSerialNo and no=@progressReportNo       
    END  
   ELSE
   BEGIN
          UPDATE NonGUCianProgressReport 
    set supid=@supervisorID,
      eval=@evaluation
where thesisSerialNumber=@thesisSerialNo and no=@progressReportNo  
END
END

----View all my students’s names and years spent in the thesis.
go

CREATE PROCEDURE ViewSupStudentsYears
@supervisorID int
AS
BEGIN
      SELECT firstName, lastName,years
      FROM ((SELECT g1.id,g1.address,g1.faculty,g1.firstName,g1.type,g1.lastName,g1.GPA FROM GucianStudent g1 UNION SELECT *FROM NonGucianStudent g2)  x1 INNER JOIN (SELECT g1.serialNo,g1.sid,g1.supid FROM GUCianStudentRegisterThesis g1 UNION SELECT g2.serialNo,g2.sid,g2.supid FROM NonGUCianStudentRegisterThesis g2) x2  ON x1.id = x2.sid INNER JOIN Thesis ON x2.serialNo = Thesis.serialNumber)
      WHERE x2.supid = @supervisorID  
END

----View my profile.
go

CREATE PROCEDURE SupViewProfile
@supervisorID int
AS
BEGIN
      SELECT *
      FROM Supervisor
      WHERE id = @supervisorID
END

---- update my personal information
go
CREATE PROCEDURE UpdateSupProfile
@supervisorID int,
@name varchar(20),
@faculty varchar(20)
AS
BEGIN
     UPDATE Supervisor
     SET name = @name, faculty = @faculty WHERE id = @supervisorID
END

----View all publications of a student
go
CREATE PROCEDURE ViewAStudentPublications
@StudentID int
AS
BEGIN
  
   SELECT p.id, p.title, p.date, p.place, p.accepted, p.host
   FROM((SELECT g1.id,g1.address,g1.faculty,g1.firstName,g1.type,g1.lastName,g1.GPA FROM GucianStudent g1 UNION SELECT *FROM NonGucianStudent g2)  x1 INNER JOIN(SELECT g1.serialNo,g1.sid,g1.supid FROM GUCianStudentRegisterThesis g1 UNION SELECT g2.serialNo,g2.sid,g2.supid FROM NonGUCianStudentRegisterThesis g2) x2  ON x1.id = x2.sid 
                    INNER JOIN ThesisHasPublication t ON x2.serialNo = t.serialNo 
                    INNER JOIN Publication p ON  p.id = t.pubid)
   WHERE x1.id = @StudentID
END

----Add defense for a gucian thesis,
go
CREATE PROCEDURE AddDefenseGucian
@ThesisSerialNo int,
@DefenseDate Datetime,
@DefenseLocation varchar(15)
AS
BEGIN 
    INSERT INTO Defense VALUES(@ThesisSerialNo,@DefenseDate,@DefenseLocation,NULL)
END

---- Add defense for a nongucian thesis
go
CREATE PROCEDURE AddDefenseNonGucian
@ThesisSerialNo int,
@DefenseDate Datetime,
@DefenseLocation varchar(15)
AS
BEGIN 
     DECLARE @studentId int
     SELECT @studentId = sid FROM NonGUCianStudentRegisterThesis WHERE serialNo = @ThesisSerialNo
     
     if (not EXISTS(SELECT * 
                    FROM NonGucianStudentTakeCourse
                    WHERE sid = @studentId AND grade < 50))
         INSERT INTO Defense VALUES(@ThesisSerialNo,@DefenseDate,@DefenseLocation,NULL)
     ELSE
        print ('student has failed some courses')
END

---- Add examiner(s) for a defense
go
CREATE PROCEDURE AddExaminer
@ThesisSerialNo int,
@DefenseDate Datetime,
@ExaminerName varchar(20),
@National bit,
@fiel_dOfWork varchar(20)
AS
BEGIN
      DECLARE @examinerId int    
      SELECT @examinerId = id
      From Examiner
      WHERE name = @ExaminerName AND fieldOfWork = @fiel_dOfWork AND  isNational = @National
      
      INSERT INTO ExaminerEvaluateDefense(date,serialNo,examinerId) VALUES(@DefenseDate,@ThesisSerialNo,@examinerId)
END

----Cancel a Thesis if the evaluation of the last progress report is zero
go
CREATE PROCEDURE CancelThesis
@ThesisSerialNo int
AS 
BEGIN
     declare @lasteval numeric(3,2) 
     SELECT @lasteval = x1.eval
     FROM( SELECT * FROM GUCianProgressReport UNION SELECT * FROM NonGUCianProgressReport) x1
     WHERE thesisSerialNumber = @ThesisSerialNo AND date = (SELECT MAX(date)
     FROM( SELECT * FROM GUCianProgressReport UNION SELECT * FROM NonGUCianProgressReport) x2
     WHERE thesisSerialNumber = @ThesisSerialNo )
     if(@lasteval = 0)
        DELETE FROM Thesis WHERE serialNumber = @ThesisSerialNo  
END

----Add a grade for a thesis
go
CREATE PROCEDURE AddGrade
@ThesisSerialNo int 
AS 
BEGIN 
    DECLARE @studentGrade int
    SELECT @studentGrade = grade FROM Defense WHERE serial_no = @ThesisSerialNo 
    UPDATE Thesis
    SET grade = @studentGrade WHERE serialNumber =  @ThesisSerialNo
    
END


--Adding a grade to the defense
go
create proc AddDefenseGrade
@ThesisSerialNo int,
@DefenseDate Datetime,
@grade decimal
AS 
insert into Defense (serial_no,date,grade) values(@ThesisSerialNo,@DefenseDate,@grade)
go
create proc AddCommentsGrade
@ThesisSerialNo int,
@DefenseDate Datetime,
@comments varchar(300)
As
insert into ExaminerEvaluateDefense(date,serialNo,comment) values(@DefenseDate,@ThesisSerialNo,@comments)




-- display all info about student 

---Name: viewMyProfile
---Input: studentId int
---Output: table
go
create proc viewMyProfile
@studentId int
as
IF ((@studentId NOT IN (SELECT S.ID FROM GucianStudent S ))AND(@studentId NOT IN (SELECT S.ID FROM NonGucianStudent S)))
	raiserror('THIS STUDENT ID DOESNOT EXIST',16,1)
ELSE
BEGIN
IF (@studentId IN (SELECT S.ID FROM GucianStudent S ))
BEGIN
select GS.*,P.email,GP.phone
from GucianStudent GS LEFT OUTER JOIN  GUCStudentPhoneNumber GP ON GS.id=GP.id 
LEFT OUTER JOIN PostGradUser P ON GS.id=P.id
WHERE GS.id=@studentId
END
ELSE
BEGIN
select NGS.*,P.email,NGSP.phone
from NonGucianStudent NGS LEFT OUTER  JOIN  NonGUCStudentPhoneNumber NGSP ON NGS.id=NGSP.id
LEFT OUTER JOIN PostGradUser P ON NGS.id=P.id
WHERE NGS.id=@studentId
END
END
go
create proc editMyProfile 
@studentID int, 
@firstName varchar(10),
@lastName varchar(10),
@password varchar(10),
@email varchar(10),
@address varchar(10),
@type varchar(10)
AS
IF(@studentID IS NULL)
	PRINT('ID CAN NOT BE NULL')
ELSE
	IF ((@studentId NOT IN (SELECT S.ID FROM GucianStudent S ))AND(@studentId NOT IN (SELECT S.ID FROM NonGucianStudent S)))
	raiserror('THIS STUDENT ID DOESNOT EXIST',16,1)
	else
	begin
	IF (@studentId IN (SELECT S.ID FROM GucianStudent S )) 
		BEGIN 
			UPDATE GucianStudent 
			set firstName=@firstName,
			lastName=@lastName,
			type=@type,
			address=@address
			WHERE id=@studentID

			Update PostGradUser
			set email=@email,
			password=@password
			WHERE id=@studentID
			END
	ELSE 
			BEGIN 
			UPDATE NonGucianStudent 
			set firstName=@firstName,
			lastName=@lastName,
			address=@address,
			type=@type
			WHERE id=@studentID

			Update PostGradUser
			set email=@email,
			password=@password
			WHERE id=@studentID
			END

END
go
create proc addUndergradID
@studentID int,
@undergradID varchar(10)
AS
UPDATE GucianStudent
set undergradID=@undergradID
where id=@studentID
go
create proc  ViewCoursesGrades
@studentID int
as

select cid,grade
from NonGucianStudentTakeCourse
where sid=@studentID
go
create proc ViewCoursePaymentsInstall
@studentID int
as 
IF (@studentId IN (SELECT S.ID FROM GucianStudent S )) 
	raiserror('YOU ARE NOT ENROLLED IN ANY COURSE',16,1) 
ELSE
BEGIN
select cid,paymentId,date,amount,done 
from NonGucianStudentPayForCourse S  inner join Installment I  ON I.paymentId=S.paymentNo
where S.sid=@studentID
order by paymentId,DATE ASC
END
go
create proc ViewThesisPaymentsInstall
@studentID int
AS
IF (@studentId IN (SELECT S.ID FROM GucianStudent S )) 
BEGIN
select S.serialNo,T.title,I.*
FROM GUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID
END 
ELSE 
BEGIN
select S.serialNo,T.title,I.*
FROM NonGUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID
END
go
create proc ViewUpcomingInstallments
@studentID int
as
IF (@studentId IN (SELECT S.ID FROM GucianStudent S )) 
begin 
select I.*
FROM GUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID AND I.date>=GETDATE();
end
else
begin
select I.*
from NonGucianStudentPayForCourse S  inner join Installment I  ON I.paymentId=S.paymentNo
where S.sid=@studentID AND I.date>=GETDATE()
union
select I.*
FROM NonGUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID AND I.date>=GETDATE() AND I.done=0
order by paymentId
end
go
create proc ViewMissedInstallments
@studentID int
as
IF (@studentId IN (SELECT S.ID FROM GucianStudent S )) 
begin 
select I.*
FROM GUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID AND I.date<GETDATE() and I.done=0;
end
else
begin
select I.*
from NonGucianStudentPayForCourse S  inner join Installment I  ON I.paymentId=S.paymentNo
where S.sid=@studentID AND I.date<GETDATE() AND I.done=0
union
select I.*
FROM NonGUCianStudentRegisterThesis S inner join Thesis T on   S.serialNo=T.serialNumber 
	inner join Installment I on T.payment_id=I.paymentId
	where S.sid=@studentID AND I.date<GETDATE() AND I.DONE=0
order by paymentId
end
go
create proc AddProgressReport
@thesisSerialNo int,
@progressReportDate date
as
---getting the student id
DECLARE @studentid int =0
SELECT @studentid=G.sid
FROM GUCianStudentRegisterThesis G
where G.serialNo=@thesisSerialNo 
if(@studentid =0)
begin
SELECT @studentid=G.sid
FROM NonGUCianStudentRegisterThesis G
where G.serialNo=@thesisSerialNo 
end
---getting the progress report number
DECLARE @NO INT=1
SELECT  @NO=MAX(G.no)+1
FROM GUCianProgressReport G
where   @studentid=G.sid ---and G.thesisSerialNumber=@thesisSerialNo
GROUP BY G.sid
if(@NO=1)
begin
SELECT  @NO=MAX(G.no)+1
FROM NonGUCianProgressReport G
where  @studentid=G.sid  ---G.thesisSerialNumber=@thesisSerialNo
GROUP BY G.sid
end
--- inserting into right table
IF (@studentid IN (SELECT S.ID FROM GucianStudent S ))
insert into GUCianProgressReport VALUES(@studentid,@NO,@progressReportDate,null,null,@thesisSerialNo,null,null)
else
insert into NonGUCianProgressReport values(@studentid,@NO,@progressReportDate,null,null,@thesisSerialNo,null,null)
go



---Signature:
---Name: FillProgressReport
---Input: thesisSerialNo int, progressReportNo int, state int, description varchar(200)
---Output: nothing
---SAME ABOUT STUDENT
go
create proc FillProgressReport
@thesisSerialNo int,
@progressReportNo int,
@state int,
@description varchar(200)
as
---filling into right table
IF((@thesisSerialNo NOT IN (SELECT S.thesisSerialNumber FROM GUCianProgressReport S ))AND(@thesisSerialNo NOT IN (SELECT S.thesisSerialNumber FROM NonGUCianProgressReport S )))
		raiserror('THIS THESIS DOESNOT EXIST',16,1)
ELSE 
BEGIN
IF((@progressReportNo NOT IN (SELECT S.no FROM GUCianProgressReport S WHERE S.thesisSerialNumber=@thesisSerialNo)) AND (@progressReportNo NOT IN(SELECT S.no FROM NonGUCianProgressReport S WHERE S.thesisSerialNumber=@thesisSerialNo)))
	raiserror('THIS REPORT NUMBER DOESNOT EXIST FOR THIS THESIS',16,1)
ELSE
BEGIN
IF (@thesisSerialNo IN (SELECT S.thesisSerialNumber FROM GUCianProgressReport S )) 
BEGIN
UPDATE GUCianProgressReport
set state=@state,
description=@description
where thesisSerialNumber=@thesisSerialNo and no=@progressReportNo 
END
else 
BEGIN
UPDATE NonGUCianProgressReport
set state=@state,
description=@description
where thesisSerialNumber=@thesisSerialNo and no=@progressReportNo  
END
END
END
go
create proc ViewEvalProgressReport
@thesisSerialNo int,
@progressReportNo int
as 
IF(@thesisSerialNo IN (select G.thesisSerialNumber from GUCianProgressReport G))
BEGIN 
SELECT G.no,G.eval
FROM GUCianProgressReport G
WHERE G.thesisSerialNumber=@thesisSerialNo AND G.no=@progressReportNo
END
ELSE 
BEGIN
SELECT G.no,G.eval
FROM NonGUCianProgressReport G
WHERE G.thesisSerialNumber=@thesisSerialNo AND G.no=@progressReportNo
END
go
create proc addPublication
@title varchar(50),
@pubDate datetime,
@host varchar(50),
@place varchar(50),
@accepted bit 
AS 
Insert Into Publication values (@title,@pubDate,@place,@accepted,@host)
go
create proc linkPubThesis
@PubID int,
@thesisSerialNo int
as
if(@PubID is null)
	raiserror('PubId can not be null',16,1)
else
	if(@thesisSerialNo is null)
		raiserror('thesisSerialNo can not be null',16,1)
	else
		if(@thesisSerialNo not in (select T.serialNumber from Thesis T ))
			raiserror('thesis serial number not exist',16,1)
		else
			if(@PubID not in (select P.id from  Publication P ))
				raiserror('pubid not exist',16,1)
ELSE
begin
insert into ThesisHasPublication values(@thesisSerialNo,@PubID)
end
go