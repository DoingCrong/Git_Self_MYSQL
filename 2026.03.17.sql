CREATE DATABASE jsonscoredb;
USE jsonscoredb;

CREATE TABLE student_score (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  kor INT NOT NULL,
  eng INT NOT NULL,
  math INT NOT NULL,
  total INT NOT NULL,
  avg DECIMAL(6,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from student_score;
drop database postman1db;
CREATE DATABASE postman1db;
USE postman1db;

CREATE TABLE member (
  id        VARCHAR(30) PRIMARY KEY,
  pw_hash   VARCHAR(100) NOT NULL,  -- BCrypt 해시 저장
  name      VARCHAR(50)  NOT NULL,
  phone     VARCHAR(20),
  address   VARCHAR(200),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from member;

drop database middletestdb;
create database middletestdb;
use middletestdb;

drop table middle;
create table middle(
	id varchar(20) primary key,
    name varchar(20),
    kor int,
    eng int,
    mat int,
    sci int,
    total int,
    average double,
    grade varchar(20)
    );

select * from middle;

create database middleexam;
use middleexam;

drop table MEMBER_TBL;
create table MEMBER_TBL (
    HAKBUN int not null PRIMARY KEY,
    NAME varchar(15) not null,
    KOR int not null,
    ENG int not null,
    MAT int not null,
    TOTAL int,
    AVERAGE double
);
select * from MEMBER_TBL;

insert into MEMBER_TBL (HAKBUN,NAME, KOR, ENG, MAT)
 values ('1','홍길동', '90', '90', '90');
insert into MEMBER_TBL (HAKBUN,NAME, KOR, ENG, MAT)
 values ('2','이순신', '100', '100', '100');
insert into MEMBER_TBL (HAKBUN,NAME, KOR, ENG, MAT)
 values ('3','강감찬', '80', '80', '80');
 
 select * from MEMBER_TBL;
 
create database spring_member_google default character set utf8mb4;

use spring_member_google;

create table member (
    id varchar(50) primary key,
    password varchar(255) not null,
    phone varchar(30) not null,
    address varchar(200) not null
);

select * from member;
