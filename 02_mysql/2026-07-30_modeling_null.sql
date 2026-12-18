-- 데이터모듈링 게시글 2) null값을 가진 l자형 테이블

CREATE TABLE department
(
    dept_no     INT PRIMARY KEY,
    dept_name   VARCHAR(20) NOT NULL,
    dept_loc    VARCHAR(20) NOT NULL
);

INSERT INTO department
VALUES
(1, '관리과', '서울'),
(2, 'IT과', '부산'),
(3, '홍보과', '대전'),
(4, '회계과', '전주'),
(5, '인사과', '인천');

CREATE TABLE employee
(
    emp_no      INT PRIMARY KEY,
    emp_name    VARCHAR(20) NOT NULL,
    emp_job     VARCHAR(20),
    hire_date   DATE,

    dept_no     INT,

    CONSTRAINT fk_employee_department
        FOREIGN KEY (dept_no)
        REFERENCES department(dept_no)
);

INSERT INTO employee
VALUES
(1001, 'jjdev', '관리자', '2015-10-21', 4),
(1002, 'zeroDay', '사원', '2015-10-21', 5);


SELECT
    d.dept_no,
    d.dept_name,
    d.dept_loc,
    e.emp_no,
    e.emp_name,
    e.emp_job,
    e.hire_date
FROM department d
LEFT JOIN employee e
ON d.dept_no = e.dept_no
ORDER BY d.dept_no;

select *
from employee;

-- 데이터모듈링 게시글 3) 키의 개념과 종류

insert into sample(x, y, z)
values (10, 20, 30);

select * from sample;

insert into sample(x,y,z)
values (0,2,100);

select * from sample;

delete from sample where no= 2;

insert into sample(x,y,z)
values(10,12,0);
select * from sample; -- 삭제한 key로 추가한 것이 안들어가는 것을 확인