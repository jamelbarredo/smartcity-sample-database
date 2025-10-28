create database ZombieDb;

create table Survivors(
survivor_id int primary key,
name_ varchar(50),
age int,
blood_type varchar(15),
skill_set varchar(50), /*[Medic, Engineer, Fighter, Scout]*/ 
camp_id int,
foreign key (camp_id) references Camps(camp_id)
);

create table Camps (
camp_id int primary key,
location varchar(50),
leader_id int,
supply_level int,
fortified boolean,
foreign key (leader_id) references Survivors(survivor_id)
);

create table Zombie_Encounters(
encounter_id int primary key,
survivor_id int,
zombie_type varchar(100) /*walker, screamer, spitter, brute*/,
location varchar(50),
date_ date,
outcome varchar(50), /*escaped, killed, bitten*/
foreign key (survivor_id) references Survivors(survivor_id)
);

create table Supplies_log(
log_id int primary key,
survivor_id int,
item_name varchar(50),
quantity int,
action_ /*found, used, traded*/ varchar(50),
date_ date,
foreign key (survivor_id) references Survivors(survivor_id)
);

insert into Survivors(survivor_id, name_, age, blood_type, skill_set, camp_id)
values
(1, 'Mary', 18, 'A', 'Scout', 23),
(2, 'Jester', 20, 'B', 'Fighter', 55);

insert into Camps(camp_id, location, leader_id, supply_level, fortified)
values
(55, 'Siaton', 1, 99, true),
(23, 'Bonawon', 2, 87, false);

insert into Zombie_encounters(encounter_id, survivor_id, zombie_type, location, date_, outcome)
values
(223, 2, 'Spitter', 'Siaton', '2025-02-03', 'Killed'),
(434, 1, 'Walker', 'Bonawon', '2025-03-03', 'Bitten');

insert into Supplies_log(log_id, survivor_id, item_name, quantity, action_, date_)
values
(88, 1, 'Lading', 2, 'Used', '2025-01-01'),
(78, 2, 'Sanggot', 2, 'Traded', '2025-01-05');


