create database MusicJamzDB;

create table Artists (
artist_id int primary key auto_increment,
artist_name varchar (100),
birthdate date,
genre varchar(50)
);

create table Albums (
album_id int primary key auto_increment,
album_title varchar(100),
release_date date,
artist_id int,
foreign key (artist_id) references Artists(artist_id) 
);

create table Songs(
song_id int primary key auto_increment,
song_title varchar(100),
duration time,
album_id int,
foreign key (album_id) references Albums(album_id)
);

create table Fans(
fan_id int primary key auto_increment,
fan_name varchar(100),
location varchar(100),
favorite_artist_id int,
foreign key (favorite_artist_id) references Artists(artist_id)
);

select * from Albums;

/*
Artists holds artist info 🧑‍🎤
Albums links to artists with artist_id 💿
Songs properly links to albums with album_id 🎵
Fans connect to their favorite artists with favorite_artist_id ❤️
SELECT * FROM Albums; works as a test query 📋
*/


