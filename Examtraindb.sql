create database Examtraindb;

create table Players (
pl_id int primary key,
pl_ngalan varchar(100),
pl_apilido varchar(100),
pl_age int,
pl_role varchar(50)
);players

create table Coaches (
ch_id int primary key,
ch_ngalan varchar(100),
ch_apilido varchar(100),
ch_age int,
ch_role varchar(50)
);

insert into Players (pl_id, pl_ngalan, pl_apilido, pl_age, pl_role)
values 
(1, 'Lebron', 'Catunog', 24, 'assist'),
(2, 'Steven', 'Jaugan', 8, 'shooter');

insert into Coaches (ch_id, ch_ngalan, ch_apilido, ch_age, ch_role)
values 
(1, 'Kimuel', 'Platito Jr.', 46, 'Mangasaba ra!');

select * from Players; -- para mo open ang table nga //Player

select * from Players where pl_apilido ='Catunog'; -- para e select ang specific data na gipangayu, (mo open syag specific row)

update Players set pl_apilido ='Julumad', pl_age='22' where pl_id = '1'; -- para maka usob/ maka edit sa data specific row

alter table Players add phone_number int; -- to add another column (ex. phone_number)

-- alter table Players modify phone_number varchar(50); -- to change number of characters

select * from Coaches;

insert into Players (pl_id, pl_ngalan, pl_apilido, pl_age, pl_role)
values
(2, 'Steven', 'Jaugan', 8, 'shooter');

