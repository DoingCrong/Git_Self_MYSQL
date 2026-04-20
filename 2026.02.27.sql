drop database student;
create database student;

drop table student;
CREATE TABLE student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    kor INT,
    eng INT,
    math INT
);

use student;

select * from student;

drop database car;
create database car;

drop table car;
create table car (
	num int primary key auto_increment,
	price int,
    rate int,
    yearrate double,
    totalrate int,
    totalprice double,
    monthprice double
);

use car;

select * from car;

  CREATE DATABASE login_db;
USE login_db;

CREATE TABLE member (
    id VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100) NOT NULL
);
select * from member;

create database test7;
use test7;

drop table if exists test7;
create table test7(
	id varchar(50) primary key,
    pw varchar(100) not null,
    ph varchar(50) not null,
    ad varchar(50) not null,
    gd varchar(50) not null,
    tx varchar(50)
);

select * from test7;

create database test8;
use test8;

create table test8(
	id varchar(50) primary key not null,
    pw varchar(100) not null,
	ph varchar(50) not null
);

select * from test8;