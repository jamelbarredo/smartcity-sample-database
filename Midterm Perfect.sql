create database CRUD;

create table parking_spots(
spot_id int primary key,
location varchar(50),
status_ varchar(15)
);

create table Vehicles(
vehicle_id int primary key,
plate_number int,
owner_name varchar(100),
model varchar(50)
);

select * from parking_spots;

insert into parking_spots(spot_id, location, status_)
values 
(1, 'Meciano Road 324', 'Occupied'),
(2, 'Mabini street 431', 'Free'),
(3, 'Sitio Kalubihan', 'Free'),
(4, 'Omanod 24', 'Occupied'),
(5, 'San Francisco', 'Free');

insert into Vehicles(vehicle_id, plate_number, owner_name, model)
values 
(111, 3233, 'Marlo', 'pedicab'),
(222, 3644, 'Doren', 'dukati'),
(333, 7464, 'Jamz', 'ferarri'),
(444, 9876, 'Sheena', 'bakho'),
(555, 6332, 'Jusniel', 'vios');

delete from Vehicles
where vehicle_id = 111;

alter table Vehicles
drop column model;
