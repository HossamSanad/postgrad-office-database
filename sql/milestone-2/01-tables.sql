create table PostGradUser(id int primary key identity not null,
email varchar(100),
password varchar(100));

create table Admin(id int primary key not null,
foreign key (id) references PostGradUser on delete cascade on update cascade);

create table GucianStudent (id int primary key not null,
firstName char(30),
lastName char(30),
type varchar(20),
faculty varchar(20),
address varchar(50),
GPA numeric(3,2) check (GPA < 5.0 and GPA>0.7),
undergradID varchar(20),
foreign key (id) references PostGradUser on delete cascade on update cascade);

create table NonGucianStudent (id int primary key not null,
firstName char(30),
lastName char(30),
type varchar(20),
faculty varchar(20),
address varchar(50),
GPA numeric(3,2) check (GPA < 5.0 and GPA>0.7),
foreign key (id) references PostGradUser on delete cascade on update cascade);

create table GUCStudentPhoneNumber(id int not null,
phone varchar(20) not null,
PRIMARY KEY(id,phone),
foreign key (id) references GucianStudent on delete cascade on update cascade);

create table NonGUCStudentPhoneNumber(id int not null,
phone varchar(20) not null,
PRIMARY KEY(id,phone),
foreign key (id) references NonGucianStudent on delete cascade on update cascade);

create table Course(id int primary key identity not null,
fees int,
creditHours int,
code varchar(10));

create table Supervisor (id int primary key not null,
name char(30),
faculty varchar(20),
foreign key (id) references PostGradUser on delete cascade on update cascade);


create table Payment(id int primary key identity not null,
amount int,
no_Installments int,
fundPercentage decimal(6,2));

create table Thesis(serialNumber int primary key not null,
field varchar(20),
type varchar(20),
title varchar(20),
startDate datetime,
endDate datetime,
defenseDate datetime,
years As endDate-startDate,
grade decimal(6,3),
payment_id int,
noExtension int,
foreign key (payment_id) references Payment on delete cascade on update cascade);

create table Publication(id int primary key identity not null,
title varchar(20),
date datetime,
place varchar(100),
accepted bit,
host varchar(15));

create table Examiner(id int primary key not null,
name varchar(30),
fieldOfWork varchar(20),
isNational bit,
foreign key (id) references PostGradUser on delete cascade on update cascade);

create table Defense (serial_no int not null,
date datetime,
location varchar(20),
grade decimal(6,3),
primary key (serial_no,date),
foreign key (serial_no) references Thesis on delete cascade on update cascade);

create table GUCianProgressReport(sid int not null,
no int not null,
date datetime,
eval int,
state int,
thesisSerialNumber int,
supid int,
description varchar(200),
primary key (sid,no),
foreign key (sid) references GucianStudent on delete cascade on update cascade,
foreign key (thesisSerialNumber) references Thesis on delete cascade on update cascade,
foreign key (supid) references Supervisor);




create table NonGUCianProgressReport(sid int not null,
no int not null,
date datetime,
eval int,
state int,
thesisSerialNumber int,
supid int,
description varchar(200),
primary key (sid,no),
foreign key (sid) references NonGucianStudent on delete cascade on update cascade,
foreign key (thesisSerialNumber) references Thesis on delete cascade on update cascade,
foreign key (supid) references Supervisor);


create table Installment(date datetime not null,
paymentId int not null,
amount int,
done bit,
primary key (date,paymentId),
foreign key (paymentId) references Payment on delete cascade on update cascade); 


create table NonGucianStudentPayForCourse(sid int not null,
paymentNo int not null,
cid int not null,
primary key (sid , paymentNo,cid),
foreign key (sid) references NonGucianStudent on delete cascade on update cascade,
foreign key (paymentNo) references Payment on delete cascade on update cascade,
foreign key (cid) references Course on delete cascade on update cascade);


create table NonGucianStudentTakeCourse(sid int not null,
cid int not null,
grade  decimal(6,3),
primary key (sid,cid),
foreign key (sid) references NonGucianStudent on delete cascade on update cascade,
foreign key (cid) references Course on delete cascade on update cascade);

create table GUCianStudentRegisterThesis(sid int not null,
supid int not null,
serialNo int not null,
primary key (sid , supid , serialNo),
foreign key (sid) references GucianStudent on delete cascade on update cascade,
foreign key (supid) references Supervisor,
foreign key (serialNo) references Thesis on delete cascade on update cascade);


create table NonGUCianStudentRegisterThesis(sid int not null,
supid int not null,
serialNo int not null,
primary key (sid , supid , serialNo),
foreign key (sid) references NonGucianStudent on delete cascade on update cascade,
foreign key (supid) references Supervisor,
foreign key (serialNo) references Thesis on delete cascade on update cascade);

create table ExaminerEvaluateDefense(date datetime not null,
serialNo int not null,
examinerId int not null,
comment varchar(300),
primary key (date,serialNo,examinerId),
foreign key (serialNo,date) references Defense on delete cascade on update cascade,
foreign key (examinerId) references Examiner on delete cascade on update cascade);

create table ThesisHasPublication(serialNo int not null,
pubid int not null,
primary key (serialNo,pubid),
foreign key (serialNo) references Thesis on delete cascade on update cascade,
foreign key (pubid) references Publication on delete cascade on update cascade);