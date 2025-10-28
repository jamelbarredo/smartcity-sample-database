create database HospitalDB;

create table Doctors(
doctor_id int auto_increment primary key,
doctor_name varchar(100),
specialization varchar(100),
contact_number varchar(100)
);

create table Patients(
patient_id int auto_increment primary key,
patient_name varchar(100),
birthdate date,
doctor_id int,
foreign key (doctor_id) references Doctors(doctor_id)
);

create table Appointments(
appoin_id int auto_increment primary key,
appoin_date date,
appoin_time time,
patient_id int,
doctor_id int,
foreign key (patient_id) references Patients(patient_id),
foreign key (doctor_id) references Doctors(doctor_id)
);

insert into Doctors (doctor_name, specialization, contact_number)
values
('Dr. Ken Pajun', 'Cardiology', '0937 423 883'),
('Dr. Jane Hulo', 'Pediatrics', '0937 535 2830');

insert into Patients (patient_name, birthdate, doctor_id)
values 
('kidoy', '2025-06-22', '1'),
('hulki', '2025-03-21', '2');

insert into Appointments (appoin_date, appoin_time, patient_id, doctor_id)
values 
('2025-03-16', '9:00:00', '1', '1'),
('2025-04-27', '6:00:00', '1', '2');

select * from Appointments;

