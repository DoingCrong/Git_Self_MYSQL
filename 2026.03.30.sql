create database pythondbtest;

use pythondbtest;
create table student(
name varchar(20),
kor int,
eng int,
math int
);

select * from student;

create database pythondb;
use pythondb;
create table student (
    hakbun varchar(20) primary key,
    name varchar(30) not null,
    kor int not null,
    eng int not null,
    math int not null,
    total int not null,
    average float not null,
    grade varchar(2) not null
);

select * from student;

create database  pythonbankdb;
use pythonbankdb;

create table  account (
    acc_no varchar(20) primary key,
    owner varchar(30) not null,
    password varchar(20) not null,
    balance int not null
);

select * from account;