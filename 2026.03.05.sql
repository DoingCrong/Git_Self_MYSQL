CREATE DATABASE mybatiscalcdb;
USE mybatiscalcdb;
-- 계산 결과를 저장할 테이블
CREATE TABLE calc (
  id INT PRIMARY KEY AUTO_INCREMENT, -- 자동 증가 번호
  num1 INT NOT NULL,                 -- 첫 번째 숫자
  num2 INT NOT NULL,                 -- 두 번째 숫자
  op   VARCHAR(1) NOT NULL,          -- 연산자 (+,-,*,/)
  result INT NOT NULL                -- 계산 결과
);
select * from calc;

create database mybatisdb;
use mybatisdb;
CREATE TABLE member (
  id       VARCHAR(50) PRIMARY KEY,
  password VARCHAR(100) NOT NULL,
  phone    VARCHAR(20),
  address  VARCHAR(200),
  gender   VARCHAR(10),
  join_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  memo     VARCHAR(200)
);
select * from member;


drop database scoredb;
CREATE DATABASE scoredb;
USE scoredb;
CREATE TABLE student_score (
  stu_no   VARCHAR(20)  PRIMARY KEY,      -- 학번
  password VARCHAR(100) NOT NULL,         
  name     VARCHAR(50)  NOT NULL,
  kor      INT          NOT NULL,
  eng      INT          NOT NULL,
  math     INT          NOT NULL,
  total    INT          ,
  avg      DECIMAL(6,2) ,
  grade    VARCHAR(2)
);
drop table student_score;
select * from student_score;

create database car;
use car;
CREATE TABLE car_loan (
  id INT PRIMARY KEY AUTO_INCREMENT,
  carPrice INT NOT NULL,          -- 차량가
  months INT NOT NULL,             -- 할부개월
  yearlyRate DOUBLE NOT NULL,     -- 연이율(%)

  totalInterest DOUBLE,  -- 총이자
  totalPayment DOUBLE,   -- 총납입금
  monthlyPayment DOUBLE -- 월납입금
);
drop table car_loan;

select * from car_loan;


create database loan_save;
use loan_save;

CREATE TABLE loan_account (
  account_no      VARCHAR(30) PRIMARY KEY,      -- 계좌번호(기본키)
  password_hash   VARCHAR(100) NOT NULL,         -- BCrypt 해시
  principal       BIGINT NOT NULL,               -- 대출금액
  start_date      DATE NOT NULL,                 -- 대출시작일
  years           INT NOT NULL,                  -- 대출기간(년)
  annual_rate     DECIMAL(6,2) NOT NULL,         -- 연이율(%)

  maturity_date   DATE,                 -- 만기일(계산값)
  interest        BIGINT NOT NULL,               -- 이자(계산값)
  monthly_payment BIGINT NOT NULL,               -- 월납입(계산값)
  total_payment   BIGINT NOT NULL               -- 총납입(계산값)
);

drop table loan_account;

select * from loan_account;