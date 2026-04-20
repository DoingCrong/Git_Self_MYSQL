create database schooldb;
use schooldb;
-- 2) 성적 테이블
drop table student_score;
CREATE TABLE  student_score (
  stu_no   VARCHAR(20)  NOT NULL   primary key, -- 학번(기본키)
  name     VARCHAR(50)  NOT NULL,   -- 이름
  kor      INT          NOT NULL,   -- 국어
  eng      INT          NOT NULL,   -- 영어
  mat  	  INT          NOT NULL,   -- 수학
  total    INT,         
  avg      DECIMAL(6,2)   -- 평균(소수2자리)
 );
 
 insert into student_score (stu_no,name, kor, eng, mat)
 values ('1','홍길동', '90', '90', '90');
 
 select * from student_score;
 commit;
 
 