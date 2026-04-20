/* 기본타입
varchar : 문자
int : 숫자
double : 실수
decimal(10,2) : 전체자리수, 소수점자리
char : 1문자(고정길이)
date : 날짜만
datetime : 날짜와 시간
boolen : 논리형자료
enum : 선택형자료(enum('A','B','C','D'))
*/

/* 테이블
primary key : 기본키(중복불가+반드시입력)
auto_increment : 자동번호 부여(자동시퀀스)
unique : 중복불가
not null : 필수입력
default : 기본값 지정
*/
-- 주석처리 
/* 주석처리 */ 

-- MySQL에서는 create database 이름; 생성하고
-- use 이름; 마무리해야함
drop database test;
create database test;
use test;

drop table sung;
create table sung(
num int primary key auto_increment,
name varchar(10) not null,
kor int not null,
eng int not null,
mat int not null,
tot int,
avg double,
grd char(3));

insert into sung(name,kor,eng,mat) values('홍길동',95,80,100);

set sql_safe_updates = 0;
-- mysql에서 조건 비교없이 업데이트를 하면 항상 나오는 오류 메시지 1175코드 오류코드
-- 강제로 업그레이드 할수 있도록 set sql_safe_updates = 0; 구문 먼저 해줌.
update sung
set tot = kor+eng+mat;
update sung
set avg = tot/3.0;
update sung
set grd = case
when avg>=90 then 'A'
when avg>=80 then 'B'
when avg>=70 then 'C'
when avg>=60 then 'D'
else 'F' end;

select * from sung;

-- Q2
drop database quest;
create database quest;
use quest;

drop table test;
create table test(
id int primary key auto_increment,
name char(5),
create_date datetime);
/* 시스템 날짜를 자동으로 입력 받으려면
 create_date datetime default current_timestamp
 입력하면 자동으로 시스템 날짜가 입력
*/

insert into test(name, create_date) values('heize', '2026-02-02 14:16:20');

select * from test;

delete from test
where id=3;

-- Q2-2
drop database quest2;
create database quest2;
use quest2;

drop table test2;
create table test2(
id int primary key auto_increment,
name char(10),
create_date datetime default current_timestamp);
/* 시스템 날짜를 자동으로 입력 받으려면
 create_date datetime default current_timestamp
 입력하면 자동으로 시스템 날짜가 입력
*/

insert into test2(name) values('heize');
insert into test2(name) values('홍길동');
insert into test2(name) values('이순신');

select * from test2;

delete from test2
where create_date >= '2026-02-02 12:27:00';

delete from test2
where name like '%동%';

delete from test2
where id>=11 and id<=15;

update test2
set name = case 
when id=10 
then name 'back' end;

/*
alter table test  auto_increment =1;
-- 테이블은 유지를 하고 번호를 다시 부여(데이터 존재시 기존 번호에 +1)

truncate table test; 
-- 테이블 전체를 비우고 자동 번호 초기화
*/


create table employees;
drop table employees;
-- (참고) MySQL용 테이블(INSERT 컬럼에 맞춤)
-- 이미 테이블이 있다면 이 CREATE는 생략하세요.
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    first_name  VARCHAR(20) NOT NULL,
    last_name   VARCHAR(20) NOT NULL,
    email       VARCHAR(50),
    phone       VARCHAR(50),
    hire_date   DATE NOT NULL,
    manager_id  INT,
    job_title   VARCHAR(50)
);

-- ✅ 전체 INSERT (MySQL 변환 완료)
INSERT INTO employees
(employee_id, first_name, last_name, email, phone, hire_date, manager_id, job_title)
VALUES
(107,'Summer','Payne','summer.payne@example.com','515.123.8181','2016-06-07',106,'Public Accountant'),
(106,'Rose','Stephens','rose.stephens@example.com','515.123.8080','2016-06-07',2,'Accounting Manager'),
(101,'Annabelle','Dunn','annabelle.dunn@example.com','515.123.4444','2016-09-17',2,'Administration Assistant'),
(1,'Tommy','Bailey','tommy.bailey@example.com','515.123.4567','2016-06-17',NULL,'President'),
(3,'Blake','Cooper','blake.cooper@example.com','515.123.4569','2016-01-13',1,'Administration Vice President'),
(2,'Jude','Rivera','jude.rivera@example.com','515.123.4568','2016-09-21',1,'Administration Vice President'),
(11,'Tyler','Ramirez','tyler.ramirez@example.com','515.124.4269','2016-09-28',9,'Accountant'),
(10,'Ryan','Gray','ryan.gray@example.com','515.124.4169','2016-08-16',9,'Accountant'),
(14,'Elliot','Brooks','ellibrooks@example.com','515.124.4567','2016-12-07',9,'Accountant'),
(12,'Elliott','James','elliott.james@example.com','515.124.4369','2016-09-30',9,'Accountant'),
(13,'Albert','Watson','albert.watson@example.com','515.124.4469','2016-03-07',9,'Accountant'),
(9,'Mohammad','Peterson','mohammad.peterson@example.com','515.124.4569','2016-08-17',2,'Finance Manager'),
(104,'Harper','Spencer','harper.spencer@example.com','515.123.7777','2016-06-07',2,'Human Resources Representative'),
(4,'Louie','Richardson','louie.richardson@example.com','590.423.4567','2016-01-03',3,'Programmer'),
(5,'Nathan','Cox','nathan.cox@example.com','590.423.4568','2016-05-21',4,'Programmer'),
(8,'Bobby','Torres','bobby.torres@example.com','590.423.5567','2016-02-07',4,'Programmer'),
(7,'Charles','Ward','charles.ward@example.com','590.423.4560','2016-02-05',4,'Programmer'),
(6,'Gabriel','Howard','gabriel.howard@example.com','590.423.4569','2016-06-25',4,'Programmer'),
(102,'Emma','Perkins','emma.perkins@example.com','515.123.5555','2016-02-17',1,'Marketing Manager'),
(103,'Amelie','Hudson','amelie.hudson@example.com','603.123.6666','2016-08-17',102,'Marketing Representative'),
(105,'Gracie','Gardner','gracie.gardner@example.com','515.123.8888','2016-06-07',2,'Public Relations Representative'),
(17,'Frederick','Price','frederick.price@example.com','515.127.4563','2016-12-24',15,'Purchasing Clerk'),
(16,'Alex','Sanders','alex.sanders@example.com','515.127.4562','2016-05-18',15,'Purchasing Clerk'),
(18,'Ollie','Bennett','ollie.bennett@example.com','515.127.4564','2016-07-24',15,'Purchasing Clerk'),
(19,'Louis','Wood','louis.wood@example.com','515.127.4565','2016-11-15',15,'Purchasing Clerk'),
(20,'Dexter','Barnes','dexter.barnes@example.com','515.127.4566','2016-08-10',15,'Purchasing Clerk'),
(15,'Rory','Kelly','rory.kelly@example.com','515.127.4561','2016-12-07',1,'Purchasing Manager'),
(49,'Isabella','Cole','isabella.cole@example.com','011.44.1344.619268','2016-10-15',1,'Sales Manager'),
(48,'Jessica','Woods','jessica.woods@example.com','011.44.1344.429278','2016-03-10',1,'Sales Manager'),
(47,'Ella','Wallace','ella.wallace@example.com','011.44.1344.467268','2016-01-05',1,'Sales Manager'),
(46,'Ava','Sullivan','ava.sullivan@example.com','011.44.1344.429268','2016-10-01',1,'Sales Manager'),
(50,'Mia','West','mia.west@example.com','011.44.1344.429018','2016-01-29',1,'Sales Manager'),
(56,'Evie','Harrison','evie.harrison@example.com','011.44.1344.486508','2016-11-23',46,'Sales Representative'),
(57,'Scarlett','Gibson','scarlett.gibson@example.com','011.44.1345.429268','2016-01-30',47,'Sales Representative'),
(58,'Ruby','Mcdonald','ruby.mcdonald@example.com','011.44.1345.929268','2016-03-04',47,'Sales Representative'),
(59,'Chloe','Cruz','chloe.cruz@example.com','011.44.1345.829268','2016-08-01',47,'Sales Representative'),
(60,'Isabelle','Marshall','isabelle.marshall@example.com','011.44.1345.729268','2016-03-10',47,'Sales Representative'),
(61,'Daisy','Ortiz','daisy.ortiz@example.com','011.44.1345.629268','2016-12-15',47,'Sales Representative'),
(62,'Freya','Gomez','freya.gomez@example.com','011.44.1345.529268','2016-11-03',47,'Sales Representative'),
(80,'Elizabeth','Dixon','elizabeth.dixon@example.com','011.44.1644.429262','2016-01-04',50,'Sales Representative'),
(64,'Florence','Freeman','florence.freeman@example.com','011.44.1346.229268','2016-03-19',48,'Sales Representative'),
(65,'Alice','Wells','alice.wells@example.com','011.44.1346.329268','2016-01-24',48,'Sales Representative'),
(66,'Charlotte','Webb','charlotte.webb@example.com','011.44.1346.529268','2016-02-23',48,'Sales Representative'),
(67,'Sienna','Simpson','sienna.simpson@example.com','011.44.1346.629268','2016-03-24',48,'Sales Representative'),
(68,'Matilda','Stevens','matilda.stevens@example.com','011.44.1346.729268','2016-04-21',48,'Sales Representative'),
(69,'Evelyn','Tucker','evelyn.tucker@example.com','011.44.1343.929268','2016-03-11',49,'Sales Representative'),
(70,'Eva','Porter','eva.porter@example.com','011.44.1343.829268','2016-03-23',49,'Sales Representative'),
(71,'Millie','Hunter','millie.hunter@example.com','011.44.1343.729268','2016-01-24',49,'Sales Representative'),
(72,'Sofia','Hicks','sofia.hicks@example.com','011.44.1343.629268','2016-02-23',49,'Sales Representative'),
(73,'Lucy','Crawford','lucy.crawford@example.com','011.44.1343.529268','2016-03-24',49,'Sales Representative'),
(74,'Elsie','Henry','elsie.henry@example.com','011.44.1343.329268','2016-04-21',49,'Sales Representative'),
(75,'Imogen','Boyd','imogen.boyd@example.com','011.44.1644.429267','2016-05-11',50,'Sales Representative'),
(76,'Layla','Mason','layla.mason@example.com','011.44.1644.429266','2016-03-19',50,'Sales Representative'),
(77,'Rosie','Morales','rosie.morales@example.com','011.44.1644.429265','2016-03-24',50,'Sales Representative'),
(78,'Maya','Kennedy','maya.kennedy@example.com','011.44.1644.429264','2016-04-23',50,'Sales Representative'),
(79,'Esme','Warren','esme.warren@example.com','011.44.1644.429263','2016-05-24',50,'Sales Representative'),
(55,'Grace','Ellis','grace.ellis@example.com','011.44.1344.987668','2016-12-09',46,'Sales Representative'),
(54,'Lily','Fisher','lily.fisher@example.com','011.44.1344.498718','2016-03-30',46,'Sales Representative'),
(53,'Sophia','Reynolds','sophia.reynolds@example.com','011.44.1344.478968','2016-08-20',46,'Sales Representative'),
(52,'Sophie','Owens','sophie.owens@example.com','011.44.1344.345268','2016-03-24',46,'Sales Representative'),
(51,'Poppy','Jordan','poppy.jordan@example.com','011.44.1344.129268','2016-01-30',46,'Sales Representative'),
(63,'Phoebe','Murray','phoebe.murray@example.com','011.44.1346.129268','2016-11-11',48,'Sales Representative'),
(85,'Holly','Shaw','holly.shaw@example.com','650.509.1876','2016-01-27',22,'Shipping Clerk'),
(86,'Emilia','Holmes','emilia.holmes@example.com','650.509.2876','2016-02-20',22,'Shipping Clerk'),
(87,'Molly','Rice','molly.rice@example.com','650.509.3876','2016-06-24',22,'Shipping Clerk'),
(88,'Ellie','Robertson','ellie.robertson@example.com','650.509.4876','2016-02-07',22,'Shipping Clerk'),
(89,'Jasmine','Hunt','jasmine.hunt@example.com','650.505.1876','2016-06-14',23,'Shipping Clerk'),
(90,'Eliza','Black','eliza.black@example.com','650.505.2876','2016-08-13',23,'Shipping Clerk'),
(91,'Lilly','Daniels','lilly.daniels@example.com','650.505.3876','2016-07-11',23,'Shipping Clerk'),
(92,'Abigail','Palmer','abigail.palmer@example.com','650.505.4876','2016-12-19',23,'Shipping Clerk'),
(93,'Georgia','Mills','georgia.mills@example.com','650.501.1876','2016-02-04',24,'Shipping Clerk'),
(94,'Maisie','Nichols','maisie.nichols@example.com','650.501.2876','2016-03-03',24,'Shipping Clerk'),
(95,'Eleanor','Grant','eleanor.grant@example.com','650.501.3876','2016-07-01',24,'Shipping Clerk'),
(96,'Hannah','Knight','hannah.knight@example.com','650.501.4876','2016-03-17',24,'Shipping Clerk'),
(97,'Harriet','Ferguson','harriet.ferguson@example.com','650.507.9811','2016-04-24',25,'Shipping Clerk'),
(98,'Amber','Rose','amber.rose@example.com','650.507.9822','2016-05-23',25,'Shipping Clerk'),
(99,'Bella','Stone','bella.stone@example.com','650.507.9833','2016-06-21',25,'Shipping Clerk'),
(100,'Thea','Hawkins','thea.hawkins@example.com','650.507.9844','2016-01-13',25,'Shipping Clerk'),
(81,'Lola','Ramos','lola.ramos@example.com','650.507.9876','2016-01-24',21,'Shipping Clerk'),
(82,'Willow','Reyes','willow.reyes@example.com','650.507.9877','2016-02-23',21,'Shipping Clerk'),
(83,'Ivy','Burns','ivy.burns@example.com','650.507.9878','2016-06-21',21,'Shipping Clerk'),
(84,'Erin','Gordon','erin.gordon@example.com','650.507.9879','2016-02-03',21,'Shipping Clerk'),
(33,'Reggie','Simmons','reggie.simmons@example.com','650.124.8234','2016-04-10',22,'Stock Clerk'),
(44,'Emily','Hamilton','emily.hamilton@example.com','650.121.2874','2016-03-15',25,'Stock Clerk'),
(43,'Olivia','Ford','olivia.ford@example.com','650.121.2994','2016-01-29',25,'Stock Clerk'),
(42,'Amelia','Myers','amelia.myers@example.com','650.121.8009','2016-10-17',25,'Stock Clerk'),
(41,'Connor','Hayes','connor.hayes@example.com','650.121.1834','2016-04-06',24,'Stock Clerk'),
(26,'Leon','Powell','leon.powell@example.com','650.124.1214','2016-07-16',21,'Stock Clerk'),
(27,'Kai','Long','kai.long@example.com','650.124.1224','2016-09-28',21,'Stock Clerk'),
(28,'Aaron','Patterson','aaron.patterson@example.com','650.124.1334','2016-01-14',21,'Stock Clerk'),
(29,'Roman','Hughes','roman.hughes@example.com','650.124.1434','2016-03-08',21,'Stock Clerk'),
(30,'Austin','Flores','austin.flores@example.com','650.124.5234','2016-08-20',22,'Stock Clerk'),
(31,'Ellis','Washington','ellis.washington@example.com','650.124.6234','2016-10-30',22,'Stock Clerk'),
(32,'Jamie','Butler','jamie.butler@example.com','650.124.7234','2016-02-16',22,'Stock Clerk'),
(45,'Isla','Graham','isla.graham@example.com','650.121.2004','2016-07-09',25,'Stock Clerk'),
(34,'Seth','Foster','seth.foster@example.com','650.127.1934','2016-06-14',23,'Stock Clerk'),
(35,'Carter','Gonzales','carter.gonzales@example.com','650.127.1834','2016-08-26',23,'Stock Clerk'),
(36,'Felix','Bryant','felix.bryant@example.com','650.127.1734','2016-12-12',23,'Stock Clerk'),
(37,'Ibrahim','Alexander','ibrahim.alexander@example.com','650.127.1634','2016-02-06',23,'Stock Clerk'),
(38,'Sonny','Russell','sonny.russell@example.com','650.121.1234','2016-07-14',24,'Stock Clerk'),
(39,'Kian','Griffin','kian.griffin@example.com','650.121.2034','2016-10-26',24,'Stock Clerk'),
(40,'Caleb','Diaz','caleb.diaz@example.com','650.121.2019','2016-02-12',24,'Stock Clerk'),
(25,'Ronnie','Perry','ronnie.perry@example.com','650.123.5234','2016-11-16',1,'Stock Manager'),
(24,'Callum','Jenkins','callum.jenkins@example.com','650.123.4234','2016-10-10',1,'Stock Manager'),
(23,'Jackson','Coleman','jackson.coleman@example.com','650.123.3234','2016-05-01',1,'Stock Manager'),
(22,'Liam','Henderson','liam.henderson@example.com','650.123.2234','2016-04-10',1,'Stock Manager'),
(21,'Jaxon','Ross','jaxon.ross@example.com','650.123.1234','2016-07-18',1,'Stock Manager');
select * from employees;
commit;

select * from employees;

-- Q1
select * from employees
where manager_id = 4 and substr(hire_date,1,7)='2016-05';

-- Q2
select * from employees
where manager_id in(1,4,21);

-- Q3 (X)error
select * from employees
where substr(email,1,length(frist_name)+length(last_name)+1);

-- Q3
select email, substr(email, 1, instr(email,'@')-1) as email_name
from employees;

-- Q4
select * from employees
where manager_id is null;

-- Q5
select manager_id from employees
order by manager_id asc;

-- Q6
select manager_id, hire_date from employees
order by manager_id asc,
hire_date desc;

-- Q7
select manager_id, count(manager_id) from employees
group by manager_id
order by manager_id;


/* alter table
alter table 테이블명
add 컬럼 타입; //추가
modify 컬럼 타입; //수정
drop column 컬럼; //제거
set unused 컬럼; //잠금?->읽지못함
*/
-- Q8
alter table employees
add(salary int, remark varchar(10));

update employees
set salary = case
when manager_id between 1 and 4 then 15000
when manager_id between 5 and 20 then 20000
when manager_id between 21 and 40 then 30000
when manager_id between 41 and 50 then 40000
else 50000 end;

select manager_id,salary, remark from employees
order by manager_id;

select * from employees;
-- Q9
select employee_id , first_name, manager_id, salary*0.12
from employees
where salary in(select salary from employees
where manager_id between 20 and 29);

-- Q10
select year(hire_date) 년도, sum(salary) 합계, avg(salary) 평균
from employees
group by year(hire_date);

select year(hire_date) , sum(salary) , round(avg(salary),1)
from employees
group by year(hire_date) 
having sum(salary) and avg(salary);

select * from employees;
-- Q11
select manager_id, count(manager_id) from employees
group by manager_id
having count(manager_id) >=5;

-- Q12
select manager_id, avg(salary) from employees
group by manager_id
having avg(salary) >= 30000;

-- Q13
select month(hire_date), sum(salary) from employees
group by month(hire_date)
having sum(salary) >= 300000;

-- Q14
select manager_id, max(salary) from employees
group by manager_id
having max(salary) >= 40000;

-- Q15
select manager_id, min(salary) from employees
group by manager_id
having min(salary)<= 20000;

-- Q16
select manager_id, count(manager_id) from employees
group by manager_id
having count(manager_id) between 3 and 7;

-- Q17
select manager_id, avg(salary) from employees
group by manager_id
having avg(salary) > (
select avg(salary) from employees);

-- Q18
select manager_id, count(email) from employees
where email is not null
group by manager_id
having count(email) >= 4;

-- Q19
drop database academy;
create database academy;
use academy;

drop table student;
create table student(
stu_id int primary key auto_increment,
stu_name varchar(10) not null,
course varchar(10) not null,
phone varchar(15) unique,
join_date datetime default current_timestamp,
kor int,
eng int,
math int
);

alter table student
add(total int, avg double, grade char(3));

insert into student(stu_name, course, phone, kor, eng, math)
values('heize', '초급', '010-1234-5678',70,60,50);

insert into student(stu_name, course, phone, kor, eng, math)
values('lisa', '중급', '010-5678-1234',100,90,80);

set sql_safe_updates = 0;
update student
set total = kor+eng+math;
update student
set avg = total/3;
update stsys_configudent
set grade = case
when avg>=90 then 'A'
when avg>=80 then 'B'
when avg>=70 then 'C'
when avg>=60 then 'D'
else 'F' end;

select * from student;
-- 반드시 commit사용함
commit;
desc employees;