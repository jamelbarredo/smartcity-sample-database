create database movie_streaming;

create table Users(
user_id int primary key auto_increment,
username varchar (100),
email varchar(100),
signup_date date
);

create table Movies(
movie_id int primary key auto_increment,
title varchar(50),
genre varchar(50),
release_year year,
rating varchar(30)
);

create table Watchlist(
watchlist_id int primary key auto_increment,
user_id int,
movie_id int,
date_added date,
foreign key (user_id) references Users(user_id),
foreign key (movie_id) references Movies(movie_id)
);

create table Reviews(
review_id int primary key auto_increment,
user_id int,
movie_id int,
review_text varchar(100),
rating_given int,
foreign key (user_id) references Users(user_id),
foreign key (movie_id) references Movies(movie_id)
);

create table Subscription(
subscription_id int primary key,
user_id int,
plan_type varchar(100),
start_date date,
end_date date,
foreign key (user_id) references Users(user_id)
);

insert into Users (user_id, username, email, signup_date)
values 
(1, 'Jameliana', 'liana@gmail.com', '2025-12-13');

insert into Movies(movie_id, title, genre, release_year, rating)
values
( 111,'spider jamz', 'musical', '2027', 'SPG');

insert into Watchlist (watchlist_id, user_id, movie_id, date_added)
values
( 1, 1, 111, '2027-12-03');

insert into Reviews (review_id, user_id, movie_id, review_text, rating_given)
values
( 1001, 1, 111, 'nice movie lami keyo', 5);

insert into Subscription (subscription_id, user_id, plan_type, start_date, end_date)
values
( 10001, 1, 'monthly', '2025-12-12', '2026-01-12');

select * from Watchlist;