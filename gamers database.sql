create database gamers;

create table users (
    user_id int primary key auto_increment,
    username varchar(50) not null,
    email varchar(100) unique not null,
    password varchar(255) not null,
    role varchar(20) default 'player',
    created_at datetime default current_timestamp
);

create table platforms (
    platform_id int primary key auto_increment,
    name varchar(50) not null,
    description text
);

create table groups_ (
    group_id int primary key auto_increment,
    platform_id int,
    group_name varchar(100),
    description text,
    created_by int,
    created_at datetime default current_timestamp,
    foreign key (platform_id) references platforms(platform_id),
    foreign key (created_by) references users(user_id)
);

create table groupmembers (
    member_id int primary key auto_increment,
    group_id int,
    user_id int,
    joined_at datetime default current_timestamp,
    foreign key (group_id) references groups_(group_id),
    foreign key (user_id) references users(user_id)
);

create table messages (
    message_id int primary key auto_increment,
    sender_id int,
    group_id int,
    content text not null,
    sent_at datetime default current_timestamp,
    foreign key (sender_id) references users(user_id),
    foreign key (group_id) references groups_(group_id)
);

create table games (
    game_id int primary key auto_increment,
    title varchar(100),
    description text,
    type varchar(50),
    created_by int,
    created_at datetime default current_timestamp,
    foreign key (created_by) references users(user_id)
);

create table campaigns (
    campaign_id int primary key auto_increment,
    marketer_id int,
    product_name varchar(100),
    description text,
    game_id int,
    start_date date,
    end_date date,
    reward_points int,
    foreign key (marketer_id) references users(user_id),
    foreign key (game_id) references games(game_id)
);

create table gamesessions (
    session_id int primary key auto_increment,
    user_id int,
    game_id int,
    score int,
    played_at datetime default current_timestamp,
    foreign key (user_id) references users(user_id),
    foreign key (game_id) references games(game_id)
);

create table rewards (
    reward_id int primary key auto_increment,
    name varchar(100),
    description text,
    points_needed int
);

create table userrewards (
    user_reward_id int primary key auto_increment,
    user_id int,
    reward_id int,
    claimed_at datetime default current_timestamp,
    foreign key (user_id) references users(user_id),
    foreign key (reward_id) references rewards(reward_id)
);

insert into users (username, email, password, role) values
('gamer_john', 'john@example.com', 'hashedpass123', 'player'),
('marketer_amy', 'amy@brand.com', 'hashedpass456', 'marketer'),
('dev_alex', 'alex@dev.com', 'hashedpass789', 'admin'),
('lucy_gamer', 'lucy@example.com', 'hashedpass234', 'player'),
('chris_creator', 'chris@game.com', 'hashedpass345', 'player');

insert into platforms (name, description) values
('quickchat', 'a fast and interactive messaging platform.'),
('playverse', 'gaming-focused social media network.');

insert into groups_ (platform_id, group_name, description, created_by) values
(1, 'strategy gamers', 'group for discussing game strategies.', 1),
(2, 'marketing gurus', 'where marketers share tips and tools.', 2);

insert into groupmembers (group_id, user_id) values
(1, 1), (1, 4), (2, 2), (2, 3);

insert into messages (sender_id, group_id, content) values
(1, 1, 'welcome to the group!'),
(4, 1, 'glad to be here.'),
(2, 2, 'let’s talk campaign funnels.');

insert into games (title, description, type, created_by) values
('trivia rush', 'a fast-paced quiz game.', 'quiz', 3),
('memory flip', 'match the cards in time.', 'puzzle', 5);

insert into campaigns (marketer_id, product_name, description, game_id, start_date, end_date, reward_points) values
(2, 'vitaminplus', 'promoting healthy brain supplements.', 1, '2025-05-01', '2025-06-01', 100),
(2, 'gamefuel', 'energy drinks for gamers.', 2, '2025-05-05', '2025-06-10', 200);

insert into gamesessions (user_id, game_id, score) values
(1, 1, 85), (4, 2, 72), (1, 2, 90);

insert into rewards (name, description, points_needed) values
('10% discount', 'get 10% off your next purchase.', 100),
('exclusive badge', 'unlock a rare in-game badge.', 200);

insert into userrewards (user_id, reward_id) values
(1, 1), (4, 2);

select u.username, m.content, m.sent_at
from messages m
join users u on m.sender_id = u.user_id
join groups_ g on m.group_id = g.group_id
where g.group_name = 'strategy gamers';

select distinct u.username
from gamesessions gs
join users u on gs.user_id = u.user_id
join games g on gs.game_id = g.game_id
where g.title = 'trivia rush';

update users set role = 'marketer' where username = 'lucy_gamer';

update groups_ set group_name = 'advanced strategy gamers' where group_name = 'strategy gamers';

delete from messages where message_id = 3;

delete from groupmembers where user_id = 3 and group_id = 2;

create view topscores as
select u.username, g.title as game_title, gs.score
from gamesessions gs
join users u on gs.user_id = u.user_id
join games g on gs.game_id = g.game_id
where gs.score >= 80;

create index idx_group_user on groupmembers(group_id, user_id);
