CREATE DATABASE IF NOT EXISTS bcryptdb;


USE bcryptdb;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL UNIQUE,
    user_pw VARCHAR(255) NOT NULL
);

select * from users;

drop database testschooldb;
CREATE DATABASE IF NOT EXISTS testschooldb;

USE testschooldb;


CREATE TABLE students (
    student_no VARCHAR(20) PRIMARY KEY,   -- 학번 (기본키)
    password VARCHAR(255) NOT NULL,       -- 암호화 비밀번호
    name VARCHAR(50) NOT NULL,            -- 이름
    kor INT NOT NULL,                     -- 국어
    eng INT NOT NULL,                     -- 영어
    math INT NOT NULL,                    -- 수학
    total INT NOT NULL,                   -- 총점
    avg DECIMAL(5,2) NOT NULL,            -- 평균
    grade VARCHAR(2) NOT NULL             -- 학점
);

select * from students;

SHOW PROCESSLIST;
kill 1141;
kill 1146;
kill 5;