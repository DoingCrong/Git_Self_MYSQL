create database python_car_loan_db;
use python_car_loan_db;

create table car_loan (
    loan_no varchar(20) primary key,     -- 대출번호
    car_price int not null,              -- 자동차 금액
    down_payment int not null,           -- 선수금
    loan_amount int not null,            -- 대출금액
    loan_interest int not null,          -- 대출이자
    total_payment int not null,          -- 총상환금액
    monthly_payment int not null,        -- 월불입금액
    loan_period int not null             -- 대출기간(년)
);

select * from car_loan;

create database household_db;
use household_db;

create table household_book (
    trade_no varchar(20) primary key,   -- 거래번호
    trade_type varchar(10) not null,    -- 거래구분(수입/지출)
    item_name varchar(50) not null,     -- 항목명
    amount int not null,                -- 금액
    trade_date varchar(20) not null,    -- 거래일자
    memo varchar(100)                   -- 내용
);

select * from household_book;