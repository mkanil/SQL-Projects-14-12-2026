use master 
go 

/*****************************************
Name: ANil kumar 
Date: 12/12/2026
Purspose: school Sql script file for database and its content 
***************************************************************/

create database school 
go 

--use school database
use school 
go 

--schema of table
sp_helpdb school 
go 

--creating coursemaster table for school database
create table Coursemaster 
(
	CID			int				Primary key,
	CourseName	varchar(40)		not null,
	Category	char(1)			null check(Category ='B' or Category = 'M' or Category = 'A'),
	Fee			smallmoney		not null check (Fee >0)
)

--to check table 
sp_help Coursemaster
go

--inserting values into coursemaster table 
insert into Coursemaster values (20,'ADF','M',30000)
insert into Coursemaster values (30,'ADB','A',29000)
insert into Coursemaster values (40,'BA','M',17500)
insert into Coursemaster values (50,'DA','A',18000)
;

--to check data from Coursemaster
Select * from Coursemaster
go 

--creating Studentmaster 
create table Studentmaster
(
	SID					Tinyint				Primary key,
	Studentname			varchar(40)			not null,
	Origin				char(1)				not null check(Origin = 'L' or Origin = 'F'),
	type				char(1)				not null check(type ='UD' or type ='G')
) 
go 

sp_help Studentmaster
go

--insert into Studentmaster values 
insert into studentmaster values (1,'Shiva Shambho','F','G')
insert into studentmaster values (2,'Narayana','F','UD')
insert into studentmaster values (3,'Subramanyam Swamy','L','G')
insert into studentmaster values (4,'Ganesh Swamy','L','UD')
insert into studentmaster values (5,'Nandhishwara','F','G')
;

--to read the Studentmaster table 
select * from Studentmaster 
go 


--Create enrollment master 
create table EnrollmentMaster 
(
	CID			int			not null,
	SID			tinyint		not null,
	DOE			Datetime	not null,
	FWF			Bit			not null,
	Grade		char(1)		not null check(Grade = 'O' or Grade = 'A' or Grade = 'B' or Grade = 'C') 
)

--insert values into EnrollmentMaster
insert into EnrollmentMaster values (200,2,2026/9/14,2,'B')
insert into EnrollmentMaster values (300,3,2025/8/3,4,'O')
insert into EnrollmentMaster values (400,4,2024/7/29,3,'C')
insert into EnrollmentMaster values (500,5,2023/6/27,2,'A')
;

--to read data from Enrollmentmaster table
select * from Enrollmentmaster 
;



--schema of enrollment 
sp_help EnrollmentMaster
;

--to read data from Enrollmentmaster
select * from Enrollmentmaster 
go 
