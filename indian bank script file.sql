use master 
go 

--create database 
create database Indian_bank 
;
sp_helpdb Indian_bank
go
--use indian_bank 
use Indian_bank
go 

--create table 
create table accountmaster 
(
	ACID					int				Primary key,
	NAME					varchar(40)		not null,
	Address					varchar(50)		not null,
	BRID					char(3)			not null Foreign key references Branchmaster (BRID),
	PID						char(3)			not null Foreign key references Productmaster (PID),
	Date_of_Opening			Datetime		not null,
	Clear_balance			money			not null,
	unclear_balance			money			not null,
	Status					char(1)			not null check(Status = 'I' or Status = 'C' or Status = 'O') 
)
;

--insert into values 
insert into AccountMaster values (10,'Narayana','Hyd','BR3','SA','1993/4/14',780000,14000,'O')
insert into AccountMaster values (20,'Shiva','Bang','BR2','SB','1992/1/10',870000,34000,'I')
insert into AccountMaster values (30,'Hare Krishna','Chennai','BR1','SB','1991/2/21',910000,27000,'C')
insert into AccountMaster values (40,'Ganesh','Mumbai','BR5','FD','1992/9/28',490000,80000,'I')
insert into AccountMaster values (50,'Saraswathi','Delhi','BR4','SB','1993/4/14',860000,37000,'O')
insert into AccountMaster values (60,'Lakshmi Devi','Pune','BR6','SA','1993/4/08',890000,40000,'C')
insert into AccountMaster values (70,'Rukmini Devi','kolkata','BR7','SB','1995/7/11',590000,48000,'O')
insert into AccountMaster values (80,'Kanaka Durga','Punjab','BR8','FD','1993/4/19',210000,69000,'I')
insert into AccountMaster values (90,'Annapurnama','Gujarat','BR9','SA','1999/7/15',680000,99000,'C')
;

--to read data 
select * from AccountMaster
go 

sp_help accountmaster
go



--create table Productmaster
create table Productmaster
(
	PID					char(3)			Primary key,
	Productname			varchar(25)		not null
)
;

--insert into values 
insert into ProductMaster values ( 'SA','Savings Account')
insert into ProductMaster values ( 'SB','Savings Bank')
insert into ProductMaster values ( 'CA','Current Account')
insert into ProductMaster values ( 'FD','Fixed Deposit')
;

--to read data 
select * from Productmaster
;

--schema 
sp_helpdb Productmaster
;

--create table Regionmaster
create table Regionmaster
(
	RID				int			primary key,
	Regionname		char(6)		not null
)
go 

--insert into Regionmaster values 
insert into RegionMaster values (10,'North')
insert into RegionMaster values (20,'South')
insert into RegionMaster values (30,'East')
insert into RegionMaster values (40,'West')
;

--to read Regionmaster
select * from Regionmaster 
;

--delete Regionmaster 
delete from Regionmaster 
;

--truncate table
truncate table Regionmaster 
; 

--schema Regionmaster 
sp_help Regionmaster
go

--create table Branchmaster
create table Branchmaster
(
	BRID				char(3)			Primary key,
	Branchname			varchar(10)		not null,
	Branchaddress		varchar(50)		not null,
	RID					int				not null foreign key references RegionMaster(RID)
) 
go 

-- insert into values
insert into Branchmaster values ('BR1','United Sta','North America',10)
insert into Branchmaster values ('BR2','Canada CA','Northern North America',30)
insert into Branchmaster values ('BR3','Mexico MX','Southern North America',20)
insert into Branchmaster values ('BR4','Brazil BR','Eastern South America',40)
insert into Branchmaster values ('BR5','Argentina','Southern South America',20)
insert into Branchmaster values ('BR6','Colombia','Northwestern South America',10)
insert into Branchmaster values ('BR7','Chile CL','Western South America',30)
insert into Branchmaster values ('BR8','Peru PE','Western South America',40)
insert into Branchmaster values ('BR9','Venezuela','Northern South America',20)
;

--to read data from Branchmaster 
select * from Branchmaster
;

--schmea of Branchmaster 
sp_help Branchmaster
go

--create table usermaster 
create table usermaster 
(
	USERID			int				Primary key,
	USERNAME		varchar(30)		not null,
	Designation		char(1)			not null check(Designation = 'M' or Designation = 'T' or Designation = 'C' or Designation = 'O') 
) 
go 

--insert into usermaster
insert into usermaster values (100,'Subramanyam Swamy','T')
insert into usermaster values (200,'Anjaneya','O')
insert into usermaster values (300,'Murugan','M')
insert into usermaster values (400,'Annamalai','T')
insert into usermaster values (500,'Nataraja','M')
insert into UserMaster values (600,'Kedarnath','T')
insert into UserMaster values (700,'Shani','C')
insert into UserMaster values (800,'Narayana','O')
insert into UserMaster values (900,'Narasimha','M')
;

--to read data from usermaster 
select * from usermaster
;

--schema of usermaster 
sp_help usermaster
go

--create table Transactionmaster
Create table Transactionmaster 
(
	Transaction_number			int			Primary key identity(1,1),
	Date_of_transaction			Datetime		not null,
	ACID						int				not null Foreign key references Accountmaster(ACID),
	BRID						char(3)			not null Foreign key references Branchmaster(BRID),
	Txn_type					char(3)			not null check (Txn_type ='CW' or Txn_type ='CD' or Txn_type ='CQD'),
	Chq_no						int				null,
	Chq_date					smalldatetime	null,
	txn_amount					money			not null,
	user_id						int				not null Foreign key references usermaster(USERID)
) 
go 

--insert values transactionmaster 
insert into TransactionMaster values ('1999/9/10',90,'BR3','CW',9203894,'2001/2/10',49000,200)
insert into TransactionMaster values ('1998/8/11',80,'BR2','CD',8967561,'2003/11/11',98000,100)
insert into TransactionMaster values ('1997/7/9',70,'BR1','CQD',7890542,'2005/10/12',69000,300)
insert into TransactionMaster values ('1995/6/14',60,'BR4','CW',6778021,'2007/2/13',48000,400)
insert into TransactionMaster values ('1996/5/17',50,'BR5','CD',4598012,'2009/6/15',39000,500)
insert into TransactionMaster values ('1994/4/21',40,'BR6','CQD',3490672,'2006/3/14',28000,700)
insert into TransactionMaster values ('1993/3/19',30,'BR7','CW',2308916,'2002/4/13',46000,600)
insert into TransactionMaster values ('1992/2/18',20,'BR8','CD',1690293,'2002/5/12',38000,900)
insert into TransactionMaster values ('1991/1/18',10,'BR9','CQD',8025385,'2000/7/11',99000,800)
;

--to read data transactionmaster 
select * from Transactionmaster
;


