create database schoolDB10;
use schoolDB10;
create table school_user (
    stu_no      varchar(20) primary key,     -- 학번
    password    varchar(200) not null,       -- 암호화 비밀번호
    name        varchar(50) not null,        -- 이름
    phone       varchar(20),                 -- 연락처
    kor         int default 0,               -- 국어
    eng         int default 0,               -- 영어
    math        int default 0,               -- 수학
    total       int default 0,               -- 총점
    avg_score   double default 0,            -- 평균
    grade       varchar(2) default 'F',      -- 학점
    role        varchar(20) not null,        -- ADMIN / STUDENT
    created_at  datetime default current_timestamp
);

select * from school_user;

create database scoredb20;

use scoredb20;

create table student_score (
    stu_no   varchar(20) primary key,
    name     varchar(30) not null,
    kor      int not null,
    eng      int not null,
    math     int not null,
    sci      int not null
);