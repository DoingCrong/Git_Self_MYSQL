CREATE DATABASE IF NOT EXISTS bankdb;
use bankdb;

CREATE TABLE account (
    account_no   VARCHAR(20) PRIMARY KEY,      -- 계좌번호(직접입력, PK)
    owner_name   VARCHAR(20) NOT NULL,          -- 이름
    phone        VARCHAR(20) NOT NULL,          -- 연락처
    balance      BIGINT NOT NULL DEFAULT 0,     -- 잔액(기본 0)
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- 계좌 개설일시
);

insert into account (account_no,owner_name,phone)
values('123456','홍길동','010-2367-9515');

select * from account