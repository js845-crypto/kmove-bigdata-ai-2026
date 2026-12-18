-- 데이터모델링 게시글 5) 이상현상
-- 이상현상이 발생하는 쿼리는 개발자/분석가가 피해야한다. -> 이런 쿼리가 실행되지 않도록 정규화 하여 테이블 설계를 해야한다. 
-- 그러나 꼭 정규화가 옳다는건 아니다 성능이 느려지기 때문에 상황에 따라  성능을 높이거나 수집의 용이성, 프로세스의 간편화, 경비 등의 이유로 일부러 정규화를 안하는 경우도 많다
-- 데이터 조회하려면 정규화되있으면 join해야해서 query가 복잡해지고 불편해짐.
CREATE TABLE employee (
    emp_no      CHAR(4) PRIMARY KEY,
    emp_name    VARCHAR(20),
    address     VARCHAR(100),
    phone       VARCHAR(20),
    dept_no     CHAR(3),
    dept_name   VARCHAR(30),
    dept_loc    VARCHAR(30)
);
INSERT INTO employee VALUES
('E001', '홍길동', '서울', '010-1111-1111', 'D01', '영업부', '서울');

INSERT INTO employee VALUES
('E002', '김철수', '인천', '010-2222-2222', 'D01', '영업부', '서울');

INSERT INTO employee VALUES
('E003', '이영희', '부산', '010-3333-3333', 'D02', '개발부', '판교');

INSERT INTO employee VALUES
('E004', '박민수', '대전', '010-4444-4444', 'D02', '개발부', '판교');

INSERT INTO employee VALUES
('E005', '최지훈', '광주', '010-5555-5555', 'D03', '인사부', '서울');

select *
from employee; 

-- 수정이상 
UPDATE employee -- 수정 이상 발생 유발
SET dept_loc = '성남'
WHERE emp_no = 'E003';

select *
from employee; -- 같은 개발부 d02인데 위치가 달라지는 수정 이상이 발생, d02 부서 근무지 전부 모든 사람 다 수정해야하는 상황  -> 정규화해야 막을 수 있음

UPDATE employee
SET dept_loc = '성남'
WHERE dept_no = 'D02';

select *
from employee;

-- 삽입이상
INSERT INTO employee -- prime key는 null일 수 없어서 실행하면 오류가 발생 -> 삽입이상
VALUES
(NULL, NULL, NULL, NULL, 'D04', '마케팅부', '부산');

INSERT INTO employee -- 영업부라고 넣어야하는데 영업을 넣어서 같은 d01인데 영업이라고 나와서 다르다. -> 삽입이상  이상현상 막으려면 정규화 해야함
VALUES
('E006', '마이클' , '서울', '000', 'D01', '영업', '서울');

select *
from employee;

-- 삭제이상
DELETE    -- E005를 지워서 D03, 인사부 정보가 다 날아감 ->  삭제이상 -> 정규화 해야 예방 가능. 
FROM employee
WHERE emp_no = 'E005';
select *
from employee;



-- 여기서부터는 데이터 모델링 게시글 6) 정규화
-- 이상(anomaly)현상의 요인인 중복성을 최소화하기 위해 일종의 제약 조건을 이론화 하여, relation을 여러개로 나누는 활동 -> 데이터 조회하려면 join을 해야해서 query가 복잡해지고 성능이 느려질 수 있음




-- 여기서부터는 데이터 모델링 게시글 7) 1정규형

-- [방법 1] 하나의 컬럼에 여러 점수 데이터를 저장
-- 문제점
-- 하나의 컬럼에 여러 개의 값을 저장한다. 

-- 특정 시험 점수만 조회하기 어렵다. 

-- 평균, 최고점 등의 집계가 어렵다. 

-- 문자열을 분리해야 하므로 SQL이 복잡해진다. 

-- 점수가 추가될 때마다 문자열을 수정해야 한다.

-- 데이터가 증가할수록 조회, 수정, 삭제, 통계 처리에 많은 어려움 발생



-- [방법 2] 점수 컬럼을 여러 개 생성
-- 시험 횟수가 늘어나면 점수5, 점수6... 컬럼을 계속 추가해야 한다. 

-- 대부분의 행에 NULL 값이 발생한다. 

-- "3번째 시험 점수"처럼 컬럼 위치에 의미가 의존한다. 

-- 시험별 통계나 조회가 어렵다. 

-- 테이블 구조가 자주 변경된다.

-- -> 데이터가 증가할수록 조회, 수정, 삭제, 통계 처리에 많은 어려움 발생





-- 1정규화 실습
-- 1) 원자값이 아닌 컬럼값에 대해 1:N관계로 테이블 분리


CREATE TABLE person (
    person_id INT PRIMARY KEY,
    person_name VARCHAR(30),
    hobby VARCHAR(100)
);


INSERT INTO person VALUES
(1001, '홍길동', '야구,농구'),
(1002, '김철수', '독서'),
(1003, '이영희', '영화감상,여행'),
(1004, '박민수', '등산,수영,캠핑'),
(1005, '최지훈', '게임,발야구');

select * from person -- 영화감상, 여행이라서 영화감상이 검색이 안된다. , 컬럼에 여러개 넣으므로써 생기는 문제
where hobby = '영화감상';
SELECT *
FROM person
WHERE hobby = '야구'; -- 조회결과가 없다 , 야구,농구 라고 해야 검색된다

SELECT *
FROM person
WHERE hobby LIKE '%야구%'; -- 발야구도 조회되어 나온다


-- 위의 사례를 1정규형으로 분리해보자 , 그러나 이 방식은 설계를 애초부터 잘하는 것이고 비정규화된 테이블을 컬럼들을 분해하려면 상당히 복잡하다
CREATE TABLE person1 (
    person_id INT PRIMARY KEY,
    person_name VARCHAR(30)
);

INSERT INTO person1 VALUES
(1001,'홍길동'),
(1002,'김철수'),
(1003,'이영희'),
(1004,'박민수'),
(1005,'최지훈');

CREATE TABLE person1_hobby (
    person_id INT,
    hobby VARCHAR(30),
    PRIMARY KEY(person_id, hobby),
    FOREIGN KEY(person_id)
        REFERENCES person1(person_id)
);

INSERT INTO person1_hobby VALUES
(1001,'야구'),
(1001,'농구'),
(1002,'독서'),
(1003,'영화감상'),
(1003,'여행'),
(1004,'등산'),
(1004,'수영'),
(1004,'캠핑'),
(1005,'게임'),
(1005,'발야구');

select * from person1_hobby -- 야구랑 영화감상 잘 검색됨을 알 수 있으나 join을 해야 다른 정보들까지 같이 보여짐을 알 수 있다, 귀찮다
where hobby = '야구';

select * from person1_hobby
where hobby = '영화감상';

-- 다른 정보(이름)을 출력을 위해 join 해야함
select *
from person1_hobby ph join person1 p
on ph.person_id = p.person_id
where hobby = '영화감상';



-- 2) 반복되는 컬럼을 분리하여 1:N관계로 테이블 분리
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(30),
    subject1 VARCHAR(30),
    subject2 VARCHAR(30),
    subject3 VARCHAR(30)
);

INSERT INTO student VALUES
(1001,'홍길동','DB','Python','Power BI'),
(1002,'김철수','Java','SQL',NULL),
(1003,'이영희','Python',NULL,NULL);

select * -- null이 많아짐 메모리 낭비, 그리고 column을 계속 추가하려면 alter table 에서 구조를 바꿔야함 복잡함
from student;

-- 그러므로 또 똑같이 1정규형으로 쪼개자
CREATE TABLE student1 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(30)
);

INSERT INTO student1 VALUES
(1001,'홍길동'),
(1002,'김철수'),
(1003,'이영희');
CREATE TABLE student1_subject (
    student_id INT,
    subject_name VARCHAR(30),
    PRIMARY KEY(student_id, subject_name),
    FOREIGN KEY(student_id)
        REFERENCES student1(student_id)
);

INSERT INTO student1_subject VALUES
(1001,'DB'),
(1001,'Python'),
(1001,'Power BI'),
(1002,'Java'),
(1002,'SQL'),
(1003,'Python');


select * from student1_subject; -- 1정규화되서 분리됬으므로 학생 이름과 과목을 같이 볼 수 없으므로 마찬가지로 join해야한다

insert into student1_subject -- 새로운 과목 추가를 위해 구조를 바꿔서 행이나 열을 추가하지 않아도 된다.
values('1001', 'Java');

select* 
from student1_subject
where student_id='1001';


-- 위의 table 두개 join해서 이름이랑 과목명 id 같이 나오게 하자
select s.student_id, s.student_name, ss.subject_name
from student1_subject ss join student1 s
on ss.student_id =s.student_id
where s.student_id= '1001'; -- 그러나 여전히 홍길동이라는 중복 행들이 발생함.
-- 즉 정규화 전에는 사람 하나당 한 행으로 여러 과목들이 나왔는데 정규화 후에 사람 하나당 과목이 여러개라서 여러 행이 나와버렸다. -> group by하면 된다



-- 한 행에 사람 한명 당 여러 과목을 출력하기 위해 group by 사용하자
-- 문자열 합쳐야하므로 group_concat 사용
select s.student_id, s.student_name, group_concat(ss.subject_name)
from student1_subject ss join student1 s
on ss.student_id =s.student_id
where s.student_id= '1001'
group by s.student_id, s.student_name; 


-- 여기서부터는 데이터모델링 게시글 8) 2정규형
-- 1정규화 후에 column을 잘못 나눠서 여전히 중복이 발생했을 때 해결하고 싶을 때 2정규화 -> 복합key 사용
-- 예시 : 할인률은 과목당 고정이 아니고, 학생의 등급, 시기 등등에 따라 매번 다르다.
-- 복합 key의 일부에만 종속된 어떤 column이 있을 때 사용하는 정규화: 2정규화 사용!!!!
-- 또 복합 key가 있으면 where 절에서 복잡해진다 길어짐. -> 인조 key(auto increment, 인덱스)를 도입하자



CREATE TABLE student_course (
    student_id INT,
    student_name VARCHAR(30),
    subject_id CHAR(3),
    subject_name VARCHAR(30),
    tuition INT,
    discount_rate INT,
    PRIMARY KEY(student_id, subject_id)
);
 
 INSERT INTO student_course
(student_id, student_name, subject_id, subject_name, tuition, discount_rate)
VALUES
(1001, '홍길동', 'S01', 'Python',    300000, 10),
(1001, '홍길동', 'S02', 'SQL',       250000, 20),
(1001, '홍길동', 'S03', 'Power BI',  350000, 15),

(1002, '김철수', 'S01', 'Python',    300000,  5),
(1002, '김철수', 'S02', 'SQL',       250000, 10),
(1002, '김철수', 'S04', 'Java',      280000,  0),

(1003, '이영희', 'S01', 'Python',    300000,  0),
(1003, '이영희', 'S03', 'Power BI',  350000, 20),
(1003, '이영희', 'S04', 'Java',      280000, 10),

(1004, '박민수', 'S02', 'SQL',       250000, 15),
(1004, '박민수', 'S03', 'Power BI',  350000,  5),

(1005, '최유리', 'S01', 'Python',    300000, 20),
(1005, '최유리', 'S04', 'Java',      280000, 10);

select * from student_course;

-- 합쳐진 테이블(원본 데이터)만으로 column에 종속되는지 안되는지 확인하는 법 -> query

-- 수강료 확인
SELECT
    subject_id,
    COUNT(DISTINCT tuition) AS tuition_count
FROM student_course
GROUP BY subject_id;

-- 할인률 확인
SELECT
    subject_id,
    COUNT(DISTINCT discount_rate) AS discount_count
FROM student_course
GROUP BY subject_id;