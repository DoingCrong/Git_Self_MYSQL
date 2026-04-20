create database flaskdb;
use flaskdb;

drop table student;
create table student (
    id int primary key auto_increment,
    name varchar(50),
    kor int,
    eng int,
    math int,
    total int,
    avg int,
    grade varchar(2)
);

select * from student;

create database selfdb;
use selfdb;

drop table student;
create table student (
    id int primary key auto_increment,
    name varchar(50),
    kor int,
    eng int,
    math int,
    total int,
    average int,
    grade varchar(2)
);

select * from student;