create database flask_calc_db;

-- 데이터베이스 선택
use flask_calc_db;

-- 계산 결과 저장 테이블 생성
create table if not exists calculator (
    id int auto_increment primary key,   -- 번호
    num1 double not null,                -- 첫 번째 숫자
    num2 double not null,                -- 두 번째 숫자
    total  double,             -- +
    sub  double,        -- -
    mult double,  -- *
    avge  double, -- /
    created_at timestamp default current_timestamp -- 저장 시간
);

select * from calculator;