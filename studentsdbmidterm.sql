create database studentsdbmidterm;

create table Students (
student_id int primary key,
first_name varchar(50),
last_name varchar(50),
course varchar(100),
year_level int
);

insert into Students(student_id, first_name, last_name, course, year_level)
values
(1, 'Juan', 'Dela Cruz', 'BSIT', 1),
(2, 'Maris', 'Reyes', 'BSBA', 2),
(3, 'Jose', 'Santos', 'BSED', 3),
(4, 'Ana', 'Lopez', 'BSIT', 4),
(5, 'Pedro', 'Garcia', 'BSCS', 5);

select * from Students;

select * from Students where course = 'BSIT';

select * from Students where year_level = 2;

update Students set course = 'BSIT' where student_id = 5;

delete from Students where student_id = 3;

alter table Students add email varchar(100);

alter table Students modify email varchar(150);




update Students set first_name = 'Mila' where student_id = 4;

select * from Students where student_id = 4;

/*
delete from Students 
order by student_id, first_name, last_name, course, year_level
limit 1;*/

insert into Students(student_id, first_name, last_name, course, year_level)
values
(6, 'Juanol', 'Delan', 'BSBA', 3);

delete from students
where student_id = 6;