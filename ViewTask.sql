

----------------------- VIEW ------------------------------------
use CompanyDB;

create table Workers(
	WorkerId int Identity(1,1) primary key,
	WorkerName varchar(50) not null
);


insert into Workers
Values
('Majid'),
('Salman'),
('Shanku'),
('Ajnas');

create table Works(
	workId int identity(1,1) primary key,
	WorkName varchar(100) not null,
	WorkerId int,
	Foreign key (WorkerId) References Workers(WorkerId)
);

Insert into Works
values
('devoleper' , 1),
('Tester' , 1), 
('Manager', 2),
('Dev' , 3),
('Senior' , 4);

select * from Works;

create view vw_AllWorkTitles
AS
Select WorkName from Works;

Select * from vw_AllWorkTitles


Create View vw_WorksforWorker
As
Select 
	b.WorkName,
	a.WorkerName
	From Works b 
	join Workers a 
	On b.WorkerId = a.WorkerId;

Select * from vw_WorksforWorker;


Create view vm_MajiidsWorks
As
Select 
	b.WorkName
	From Works b
	join Workers a
	ON b.WorkerId = a.WorkerId
	Where a.WorkerName = 'Majid';

select * from vm_MajiidsWorks;



--------------------------------Index ______________________


create index IX_Workers on Workers(WorkerId);

Select * from Workers where WorkerId =3 ;

       

create nonclustered index XI_Workers_WorkerName
on Workers(WorkerName);

Select * from Workers where WorkerName = 'Majid';