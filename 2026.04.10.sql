create database chartjsschooldb;
use chartjsschooldb;

drop table student;
create table student (
    id int auto_increment primary key,
    name varchar(50) not null,
    kor int not null,
    eng int not null,
    math int not null,
    total int not null,
    average float not null,
    grade varchar(2) not null
);

select * from student;