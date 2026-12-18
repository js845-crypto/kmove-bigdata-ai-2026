-- 8월 3일
-- 8) 2정규형
CREATE TABLE student_course_score (
    student_id INT,
    course_id INT,
    student_name VARCHAR(30),
    course_name VARCHAR(50),
    score INT,
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO student_course_score
VALUES
(1001, 101, '홍길동', '데이터베이스', 95),
(1001, 102, '홍길동', 'Python', 88),
(1002, 101, '김철수', '데이터베이스', 91),
(1002, 103, '김철수', 'Power BI', 85),
(1003, 102, '이영희', 'Python', 93);

select * -- student_name은 student_id에만 종속되고 course_name은 course_id에만 종속되있어서 2정규화 하자
from student_course_score;

-- 2정규화
CREATE TABLE student_master (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(30)
);
INSERT INTO student_master
VALUES
(1001,'홍길동'),
(1002,'김철수'),
(1003,'이영희');

CREATE TABLE course_master (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

INSERT INTO course_master
VALUES
(101,'데이터베이스'),
(102,'Python'),
(103,'Power BI');

CREATE TABLE enrollment_score (
    student_id INT,
    course_id INT,
    score INT,
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id)
        REFERENCES student_master(student_id),
    FOREIGN KEY(course_id)
        REFERENCES course_master(course_id)
);

INSERT INTO enrollment_score
VALUES
(1001,101,95),
(1001,102,88),
(1002,101,91),
(1002,103,85),
(1003,102,93);

select *
from enrollment_score;

-- 정규화 후에는 조회시 학생 + 과목 + 성적을 보기 위해 3개의 테이블을 JOIN한다.

SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.score
FROM student_master s
JOIN enrollment_score e
    ON s.student_id = e.student_id
JOIN course_master c
    ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_name;


-- 게시글 9) 3정규형
-- primary key가 아닌 다른 key에 함수종속되는 column이 있을 때 이를 분리하는 과정을 3정규화 라고 한다
CREATE TABLE employee_info (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    dept_code CHAR(2),
    dept_name VARCHAR(30)
);

INSERT INTO employee_info
VALUES
(1001, '홍길동', 'D1', '영업부'),
(1002, '김철수', 'D2', '개발부'),
(1003, '이영희', 'D2', '개발부'),
(1004, '박민수', 'D3', '인사부');

select * from employee_info;


-- 위의 query를 3 정규화
CREATE TABLE department_master (
    dept_code CHAR(2) PRIMARY KEY,
    dept_name VARCHAR(30)
);

INSERT INTO department_master
VALUES
('D1','영업부'),
('D2','개발부'),
('D3','인사부');

CREATE TABLE employee_master (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    dept_code CHAR(2),
    FOREIGN KEY (dept_code)
        REFERENCES department_master(dept_code)
);

INSERT INTO employee_master
VALUES
(1001,'홍길동','D1'),
(1002,'김철수','D2'),
(1003,'이영희','D2'),
(1004,'박민수','D3');

select *
from employee_master;


-- 정규화 후에는 직원 + 부서명을 보기 위해 직원 테이블과 부서 테이블을 JOIN한다.

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employee_master e
JOIN department_master d
    ON e.dept_code = d.dept_code
ORDER BY e.emp_id;


-- 게시글 11) 정규화 실습
CREATE TABLE employee_project (
    emp_id INT,
    emp_name VARCHAR(30),
    phone_numbers VARCHAR(100),
    project_id INT,
    project_name VARCHAR(50),
    dept_code CHAR(2),
    dept_name VARCHAR(30),
    PRIMARY KEY(emp_id, project_id)
);


INSERT INTO employee_project
VALUES
(1001,'홍길동','010-1111-1111,010-9999-9999',101,'쇼핑몰 구축','D1','개발부'),
(1001,'홍길동','010-1111-1111,010-9999-9999',102,'ERP 구축','D1','개발부'),
(1001,'홍길동','010-1111-1111,010-9999-9999',103,'모바일 앱','D1','개발부'),
(1002,'김철수','010-2222-2222',101,'쇼핑몰 구축','D2','영업부'),
(1002,'김철수','010-2222-2222',104,'CRM 구축','D2','영업부'),
(1003,'이영희','010-3333-3333',103,'모바일 앱','D1','개발부'),
(1003,'이영희','010-3333-3333',105,'AI 챗봇','D1','개발부'),
(1004,'박민수','010-4444-4444',102,'ERP 구축','D3','인사부'),
(1004,'박민수','010-4444-4444',106,'전자결재','D3','인사부'),
(1005,'최지훈','010-5555-5555,010-8888-8888',101,'쇼핑몰 구축','D2','영업부'),
(1005,'최지훈','010-5555-5555,010-8888-8888',107,'데이터웨어하우스','D2','영업부'),
(1006,'한소영','010-6666-6666',105,'AI 챗봇','D1','개발부'),
(1006,'한소영','010-6666-6666',108,'클라우드 전환','D1','개발부'),
(1007,'정우성','010-7777-7777',104,'CRM 구축','D4','마케팅부'),
(1007,'정우성','010-7777-7777',109,'홈페이지 리뉴얼','D4','마케팅부'),
(1008,'오세훈','010-8888-1111',106,'전자결재','D3','인사부'),
(1008,'오세훈','010-8888-1111',108,'클라우드 전환','D3','인사부'),
(1009,'강민지','010-9999-2222',107,'데이터웨어하우스','D5','전략기획부'),
(1010,'윤성호','010-1234-5678',109,'홈페이지 리뉴얼','D4','마케팅부'),
(1010,'윤성호','010-1234-5678',105,'AI 챗봇','D4','마케팅부');


--  문제점을 찾아 1NF → 2NF → 3NF로 개선하다.

-- 1) 이 테이블에서 발생하는 수정 이상을 2가지 설명하시오.



-- 2) 삽입 이상이 발생하는 이유를 설명하시오. 

​

-- 3) 삭제 이상이 발생하는 예를 작성하시오. 

​

-- 4) 1정규형으로 변경하여 DDL을 작성하시오. 

​

-- 5) 2정규형으로 변경하여 DDL과 ERD를 작성하시오. 

​

-- 6) 함수 종속을 이용하여 부분 함수 종속을 설명하시오. 

​

-- 7) 3정규형으로 변경하여 DDL과 ERD를 작성하시오. 

​

-- 8) 최종 설계에서 직원, 부서, 프로젝트를 조회하는 JOIN SQL을 작성하시오.








-- 게시글 12) 반정규화

-- 반정규화(Denormalization)는 조회 성능을 높이기 위해 의도적으로 정규화를 일부 해제하는 것이다.

-- 정규화는 데이터 중복을 제거하여 저장 공간을 절약하고 데이터의 일관성을 유지하는 것이 목적이다.

-- 반대로 반정규화는 중복 데이터를 허용하고, JOIN을 줄여 조회 속도를 높이는 것이 목적이다.

-- -> 쓰기(INSERT/UPDATE)는 조금 느려져도, 조회(SELECT)를 빠르게 하기 위한 설계 기법이다.


-- 정규화 되있는 table query 작성

use test2;
CREATE TABLE department (
    dept_no CHAR(3) PRIMARY KEY,
    dept_name VARCHAR(30)
);

CREATE TABLE employee (
    emp_no INT PRIMARY KEY,
    emp_name VARCHAR(30),
    dept_no CHAR(3),
    FOREIGN KEY(dept_no)
        REFERENCES department(dept_no)
);

INSERT INTO department VALUES
('D01','인사'),
('D02','영업'),
('D03','개발');

INSERT INTO employee VALUES
(1001,'홍길동','D01'),
(1002,'김철수','D02'),
(1003,'이영희','D03'),
(1004,'박민수','D03');
SELECT
    e.emp_name,
    d.dept_name
FROM employee e
JOIN department d
ON e.dept_no=d.dept_no;

-- 이 정규화되 있는 table을 반정규화
CREATE TABLE employee_denorm (
    emp_no INT PRIMARY KEY,
    emp_name VARCHAR(30),

    dept_no CHAR(3),
    dept_name VARCHAR(30)
);

INSERT INTO employee_denorm VALUES
(1001,'홍길동','D01','인사'),
(1002,'김철수','D02','영업'),
(1003,'이영희','D03','개발'),
(1004,'박민수','D03','개발');

SELECT
    emp_name,
    dept_name
FROM employee_denorm;


-- 반정규화 유형 중에 이력 데이터 중복
-- 사용자 정보에서 비밀번호 변경시 이력테이블에 저장, 이력 테이블을 JOIN하면 현재(가장 최근) 비밀번호를 조회 가능하지만, 사용자 정보 테이블에도 가장 최근 변경된 비밀번호를 저장 

CREATE TABLE member (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(30),
    password VARCHAR(100),
    password_changed_at DATETIME
);

CREATE TABLE password_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    password VARCHAR(100),
    changed_at DATETIME,

    FOREIGN KEY(member_id)
        REFERENCES member(member_id)
);

INSERT INTO member VALUES
(1001,'홍길동','pw1234',NOW()),
(1002,'김철수','abcd1234',NOW());
select * from member;
--  password_changed_at DATETIME 스패너 들어가서 default now()로 수정
update member
set password= '1234'
where member_id = 1001;

insert into password_history(member_id, password, changed_at) values(1001, '1234', now());

select *
from member;

select * from password_history;

update member
set password= '0000'
where member_id = 1001;

insert into password_history(member_id, password, changed_at) values(1001, '0000', now());

select * from password_history;

select * from password_history
where member_id=1001 and password = '1234'; -- 이전에 사용한 비밀번호로는 바꿀 수 없다는 기능을 넣을 때
