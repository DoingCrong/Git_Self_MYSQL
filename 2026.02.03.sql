drop database member;
create database member;
use member;

create table member(
user_id varchar(20) primary key,
user_pw varchar(20) not null,
phone varchar(20) not null unique,
address varchar(200),
email varchar(20),
birth_date date,
remark varchar(20)
);

insert into member(user_id,user_pw,phone,address,email,birth_date,remark) 
values('heize','1234','010-1234-5678','korea','h@123.com','1997-05-21','');

insert into member(user_id,user_pw,phone,address,email,birth_date,remark) 
values('lisa','9999','010-5678-1234','korea','z@123.com','1998-05-24','');

commit;
select * from member;

alter table member
add (age int,license varchar(10));