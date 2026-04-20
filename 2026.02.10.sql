
drop database academy;
create database academy;
use academy;
CREATE TABLE  member (
  id        VARCHAR(30)  NOT NULL primary key ,         -- <input name="id">
  pw        VARCHAR(255) NOT NULL,         -- <input name="pw">
  name      VARCHAR(50)  NULL,             -- <input name="name">
  email     VARCHAR(100) NULL,             -- <input name="email">

  phone1    VARCHAR(4)   NULL,             -- <select name="phone1">
  phone2    VARCHAR(4)   NULL,             -- <input name="phone2">
  phone3    VARCHAR(4)   NULL,             -- <input name="phone3">

  gender    ENUM('M','F') NULL,            -- <input name="gender" value="M/F">
  hobby     VARCHAR(200) NULL,             -- checkbox 여러개 -> "movie,music"
  intro       TEXT         NULL             -- <textarea name="intro">
);

insert into member(id,pw,name,email,phone1,phone2,phone3,gender,hobby,intro)
values('lee','1234','이홍준','aa@123.com','010','2367','9515','M','homeless','hello');
insert into member(id, pw,name,email, phone1, phone2, phone3, gender, hobby,intro)
values('hong', '1234','홍길동','abcd@naver.com','010','1111','1111','M','movie','안녕하세요');
insert into member(id, pw,name,email, phone1, phone2, phone3, gender, hobby,intro)
values('kim', '1234','김길동','abcd@naver.com','010','1111','1111','M','movie','안녕하세요');

select * from member;
commit;

create database calC;
use calC;
drop table result;
create table result (
	id int auto_increment primary key,
	num1 int not null,
    s varchar(1) not null,
    num2 int not null,
    cl int not null
);

insert into result(num1,s,num2,cl)
values('5','*','10','50');

select * from result;
commit;