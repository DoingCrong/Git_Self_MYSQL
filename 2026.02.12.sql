
drop database loginlogout;
create database loginlogout;
use loginlogout;

drop table member;
create table member(
	id varchar(20) not null primary key,
    password varchar(20) not null,
    regdate timestamp not null default current_timestamp
);

insert into member (id,password)
values('aaa','1234');

insert into member (id,password)
values('bbb','1234');

select * from member;
commit;

create database logintest;
use logintest;

drop table member;
create table member(
id varchar(20) primary key,
pw varchar(20) not null,
name varchar(20),
phone varchar(20),
date timestamp not null default current_timestamp
);

insert into member(id,pw,name,phone)
values('1','1234','홍길동','010-1234-5678');

insert into member(id,pw,name,phone)
values('2','1234','김철수','010-8888-9999');

select * from member;
commit;