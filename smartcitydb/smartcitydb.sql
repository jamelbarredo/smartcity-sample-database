create database smartcitydb;
use smartcitydb;

create table citizen ( -- citizen table
    citizenid int primary key auto_increment,
    firstname varchar(50),
    lastname varchar(50),
    address text,
    email varchar(100),
    phonenumber varchar(20)
);

create table infrastructure ( -- infrastructure table
    infraid int primary key auto_increment,
    name varchar(100),
    type varchar(50),
    location varchar(100),
    status varchar(50)
);

create table servicerequest ( -- servicerequest table
    requestid int primary key auto_increment,
    requesttype varchar(50),
    description text,
    status varchar(50),
    requestdate date,
    citizenid int,
    infraid int,
    foreign key (citizenid) references citizen(citizenid),
    foreign key (infraid) references infrastructure(infraid)
);

create table personnel ( -- personnel table
    personnelid int primary key auto_increment,
    fullname varchar(100),
    role varchar(50),
    contactnumber varchar(20)
);

create table maintenanceschedule ( -- maintenanceschedule table
    scheduleid int primary key auto_increment,
    infraid int,
    startdate date,
    enddate date,
    maintenancetype varchar(100),
    assignedto varchar(100),
    foreign key (infraid) references infrastructure(infraid)
);

create table assignment ( -- assignment table
    assignmentid int primary key auto_increment,
    scheduleid int,
    personnelid int,
    roleinmaintenance varchar(100),
    foreign key (scheduleid) references maintenanceschedule(scheduleid),
    foreign key (personnelid) references personnel(personnelid)
);

-- insertion of data sa citizen
insert into citizen (citizenid, firstname, lastname, address, email, phonenumber) 
values
(1, 'joana', 'canseco', '123 main st', 'joana@gmail.com', '09171234567'),
(2, 'mary', 'reyes', '456 siaton', 'mary@gmail.com', '09181234567'),
(3, 'sheena', 'estrella', '789 datag', 'sheena@gmail.com', '09191234567'),
(4, 'doren', 'elli', '987 zambo', 'elli@gmail.com', '09201234567'),
(5, 'jamel', 'barredo', '533 omanod', 'jammy@gmail.com', '09211234567');

-- inserting data sa infrastructure
insert into infrastructure (name, type, location, status) 
values
('main street light', 'streetlight', 'main st', 'operational'),
('park water fountain', 'fountain', 'city park', 'under maintenance'),
('downtown camera', 'cctv', 'downtown', 'operational'),
('flood sensor 1', 'sensor', 'riverbank', 'offline'),
('traffic light a', 'traffic light', 'intersection a', 'operational');

-- inserting data sa personnel
insert into personnel (fullname, role, contactnumber) 
values
('joshua gadiana', 'technician', '09179876543'),
('mila fe bongcawil', 'engineer', '09179999999'),
('junrey rempojo', 'electrician', '09220000000'),
('lin paul cardente', 'supervisor', '09221111111'),
('mitz villanueva', 'plumber', '09222222222');

-- inserting data sa maintenanceschedule
insert into maintenanceschedule (infraid, startdate, enddate, maintenancetype, assignedto) 
values
(1, '2025-05-01', '2025-05-03', 'routine check', 'joshua gadiana'),
(2, '2025-05-05', '2025-05-07', 'repair', 'mila fe bongcawil'),
(3, '2025-05-10', '2025-05-12', 'inspection', 'junrey rempojo'),
(4, '2025-05-15', '2025-05-17', 'sensor replacement', 'lin paul cardente'),
(5, '2025-05-20', '2025-05-22', 'traffic signal sync', 'mitz villanueva');

-- inserting data sa assignment
insert into assignment (scheduleid, personnelid, roleinmaintenance) 
values
(1, 1, 'technician'),
(2, 2, 'engineer'),
(3, 3, 'electrician'),
(4, 4, 'supervisor'),
(5, 5, 'plumber');

-- inserting data sa servicerequest
insert into servicerequest (requesttype, description, status, requestdate, citizenid, infraid) 
values
('repair', 'light not working', 'pending', '2025-05-01', 1, 1),
('checkup', 'fountain water pressure low', 'in progress', '2025-05-02', 2, 2),
('camera glitch', 'no video feed', 'resolved', '2025-05-03', 3, 3),
('sensor error', 'no data from flood sensor', 'pending', '2025-05-04', 4, 4),
('traffic timing', 'signal delay issue', 'in progress', '2025-05-05', 5, 5);

-- to update queries
update servicerequest 
set status = 'resolved' where requestid = 1;
update infrastructure 
set status = 'under maintenance' where infraid = 3;

-- to delete queries
delete from servicerequest 
where requestid = 2;
delete from assignment 
where assignmentid = 5;

-- to select queries and join citizen and servicerequest
select c.firstname, c.lastname, s.requesttype, s.status
from citizen c
join servicerequest s on c.citizenid = s.citizenid
where s.status = 'pending';

-- list all infrastructure with assigned maintenance schedule
select i.name, m.maintenancetype, m.startdate, m.enddate
from infrastructure i
join maintenanceschedule m on i.infraid = m.infraid
order by m.startdate;

-- list personnel roles and assignments
select p.fullname, p.role, a.roleinmaintenance
from personnel p
join assignment a on p.personnelid = a.personnelid
order by p.fullname;

select * from citizen; 