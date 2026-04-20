create database flasklogindb;
use flasklogindb;

create table users (
    id varchar(50) primary key,
    password varchar(255) not null
);

insert into users values('admin', '1234');
insert into users values('test', '1111');

select * from users;

create database self_flasklogindb;
use self_flasklogindb;

drop table info;
create table info(
	id varchar(50) primary key,
    password varchar(200) not null,
    phone varchar(50) not null,
    age varchar(200),
    address varchar(100),
    hobby varchar(100),
    sex varchar(50) not null,
    etc varchar(200)
);

select * from info;