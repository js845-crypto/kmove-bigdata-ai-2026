
-- bigquery 게시글 8) qualify


-- select region ,produjct, amount, rank() over(order by amount) r
-- from `test.sales`
-- where r= 5 이거는 오류 나온다 실행순서가 from -> where -> select이므로 where에서 r이 정의가 안되있으므로



-- from에 긴 inline view를 해야지만 r = 5 같은 특정 순위를 조회할 수 있다. 실행순서가 from -> where -> select 이므로.
select *
from

(select region, product, amount, rank() over(order by amount) r
from `test.sales`) t

where t.r = 5;

-- 위의 inline 방법 말고 CTE 방법으로 특정 순위 조회하는 법
with tmp as(
  select region, product, amount, rank() over(order by amount) r
  from `test.sales`
)
select * from tmp
where r= 5


-- 또 다른 방법으로 qualify를 사용하면 된다. 위의 방법들은 좀 귀찮아서.. 실행순서가 from select 다음에 qualify가 실행되서 가능
select region, product, amount, rank() over(order by amount) r 
from `test.sales`
where year = 2024
qualify r= 5;


-- big query 게시글 9) array 컬럼 데이터 
WITH tmp as (
  SELECT ["축구","영화","게임"] AS hobby, '길동' AS name -- 행은 한개라는것 명심! 세개가 한 행에 들어가는 것
)
SELECT hobby, name 
FROM tmp;


WITH tmp as (
  SELECT ["축구","영화","게임"] AS hobby, '길동' AS name
)
SELECT hobby[1], name  -- 원래는 hobby[offset(1)]가 정석이라 이 형태로 변경되어 실행됨
FROM tmp;


WITH tmp as (
  SELECT ["축구","영화","게임"] AS hobby, '길동' AS name
)
SELECT hobby[offset(0)], name 
FROM tmp;



WITH tmp as (
  SELECT [10,20,30,40] AS scores
)
SELECT scores FROM tmp;

-- 위의 1행에 4개가 들어있는 배열을 테이블 4행짜리로 분해할 수 있다. -> unnest

-- 1) ARRAY를 여러 행(Row)으로 펼처 테이블로 변경하는 UNNEST 표현식 : 배열을 입력 받아 테이블을 반환하는 함수

WITH tmp as (
  SELECT ["축구","영화","게임"] AS hobby, '길동' AS name
)
SELECT h, name 
FROM tmp, UNNEST(hobby) AS h; -- 여기 tmp뒤의 쉼표는 join 축약형
-- hobby배열을 h라는 별칭의 행으로 분리된 테이블 만들어 tmp와 CROSS JOIN 한다
-- BigQuery도 ANSI JOIN뿐 아니라 쉼표(,)를 이용한 join을 지원한다.
-- FROM tmp CROSS JOIN UNNEST(hobby) AS h의 축약형이 FROM tmp, UNNEST(hobby) AS h 



-- 실습

WITH c AS (
    SELECT 1 AS customer_id, '홍길동' AS customer_name UNION ALL
    SELECT 2, '김철수' UNION ALL
    SELECT 3, '이영희'
),
o AS (
    SELECT 101 AS order_id, 1 AS customer_id, '노트북' AS product UNION ALL
    SELECT 102, 1, '마우스' UNION ALL
    SELECT 103, 3, '모니터'
)

select * from o;









WITH c AS (
    SELECT 1 AS customer_id, '홍길동' AS customer_name UNION ALL
    SELECT 2, '김철수' UNION ALL
    SELECT 3, '이영희'
),
o AS (
    SELECT 101 AS order_id, 1 AS customer_id, '노트북' AS product UNION ALL
    SELECT 102, 1, '마우스' UNION ALL
    SELECT 103, 3, '모니터'
)

select * 
from o, c 
where o.customer_id = c.customer_id; -- ANSI 문법으로 inner join







WITH c AS (
    SELECT 1 AS customer_id, '홍길동' AS customer_name UNION ALL
    SELECT 2, '김철수' UNION ALL
    SELECT 3, '이영희'
),
o AS (
    SELECT 101 AS order_id, 1 AS customer_id, '노트북' AS product UNION ALL
    SELECT 102, 1, '마우스' UNION ALL
    SELECT 103, 3, '모니터'
)

select * 
from o, c  -- 위의 inner join에서 where 조건 없애면 cross join -> ANSI 문법으로 cross join




-- 숫자 array 단일행 함수
WITH tmp AS (
SELECT
    [10,20,30,40] AS scores
)

SELECT
    scores,
    ARRAY_LENGTH(scores) AS length,
    ARRAY_FIRST(scores) AS first_value,
    ARRAY_LAST(scores) AS last_value,
    scores[OFFSET(0)] AS offset0,
    scores[OFFSET(2)] AS offset2,
    scores[ORDINAL(1)] AS ordinal1,-- ordinal은 인덱스 1부터 시작 -> ordinal[1] = offset[0]
    scores[ORDINAL(3)] AS ordinal3,
    scores[SAFE_OFFSET(10)] AS safe_offset, -- index 범위를 벗어나면 null로 출력함 오류 발생안시킴
    ARRAY_REVERSE(scores) AS reverse,
    ARRAY_SLICE(scores, 1, 3) AS slice_1_3,
    ARRAY_TO_STRING(
        ARRAY( -- 한 행에 여러개 들어가있는 scores에서 unnest로 테이블로 변환하여 여러행으로 분해후에 cast함수 이용해서 x를 문자열로 반환하여 문자열들을 배열로 만듦
            SELECT CAST(x AS STRING)
            FROM UNNEST(scores) x
        ),
        ', '
    ) AS to_string
FROM tmp;






-- 문자열 array 단일행 함수
WITH tmp AS ( SELECT
    [
    'SQL',
    'Python',
    'BigQuery',
    'Power BI'
    ] AS skills
)

SELECT
    skills,
    ARRAY_LENGTH(skills) AS length,
    ARRAY_FIRST(skills) AS first_skill,
    ARRAY_LAST(skills) AS last_skill,
    skills[OFFSET(1)] AS second,
    skills[ORDINAL(3)] AS third,
    ARRAY_REVERSE(skills) AS reverse,
    ARRAY_SLICE(skills,1,3) AS slice,
    ARRAY_TO_STRING(skills,' | ') AS string_list,
    skills[SAFE_OFFSET(10)] AS safe_value
FROM tmp;





-- array 집계함수 ->  4행 1열짜리를 1행 array으로 바꿔주는 함수 array_agg 사용해서 결과 1행짜리 출력
WITH tmp AS (
  SELECT 'SQL' subject UNION ALL
  SELECT 'Python' UNION ALL
  SELECT 'BigQuery' UNION ALL
  SELECT 'SQL'
) -- 문자열값 4행 짜리 테이블(ARRAY타입이 아니다)

SELECT
  ARRAY_AGG(subject) AS subjects, -- 배열타입으로 집계
FROM tmp;





-- 위의 query에서 distinct를 사용하여 중복된 경우 제외하는 query
-- array 집계함수 ->  4행 1열짜리를 1행 array으로 바꿔주는 함수 array_agg 사용해서 결과 1행짜리 출력
WITH tmp AS (
  SELECT 'SQL' subject UNION ALL
  SELECT 'Python' UNION ALL
  SELECT 'BigQuery' UNION ALL
  SELECT 'SQL'
) -- 문자열값 4행 짜리 테이블(ARRAY타입이 아니다)

SELECT
  ARRAY_AGG(distinct subject) AS subjects, -- 위 query에서 중복된 것이 있으면 제외할 때 distinct 적용






-- big query게시글 10) struct 컬럼 데이터 타입
-- STRUCT는 여러 개의 컬럼을 하나의 컬럼으로 묶어서 저장하는 데이터 타입이다.
-- 파이썬의 dictionary타입과 유사합니다.

WITH tmp AS (
SELECT STRUCT(
        '홍길동' AS name,
        20 AS age,
        '서울' AS city
    ) AS person, -- person이 하나의 컬럼이고 안에 3개가 묶여있다
    'KOREA' as contry
)

SELECT person,contry
FROM tmp;


-- 여러개의 column을 하나의 column으로 묶은 것을 2개의 행으로 union all한 query
WITH tmp AS (
SELECT STRUCT(
        '홍길동' AS name, 20 AS age,'서울' AS city) AS person, -- person이 하나의 컬럼이고 안에 3개가 묶여있다
    'KOREA' as contry
    union all
    SELECT STRUCT(
        '스미스' AS name, 25 AS age,'뉴욕' AS city) AS person, -- person이 하나의 컬럼이고 안에 3개가 묶여있다
    'usa' as contry
)

SELECT person.name,person.city,contry -- 하나의 column이지만 .을 이용해서 세부 요소 하나만 출력할 수 있다 -> 파이썬의 dictionary와 비슷
FROM tmp;



--  STRUCT의 배열타입(ARRAY) -> 하나의 column에 테이블을 넣음 
-- 하나의 column 안에 product와 amount가 포함됨

WITH tmp AS (
  SELECT [
    STRUCT('노트북' AS product, 100 AS amount),
    STRUCT('모니터' AS product, 80 AS amount),
    STRUCT('키보드' AS product, 30 AS amount)
  ] AS items, 
  '2026-08-01' as order_date
)

SELECT items, order_date
FROM tmp;

-- 위의 query를 cross join 해보자
WITH tmp AS (
  SELECT [
    STRUCT('노트북' AS product, 100 AS amount),
    STRUCT('모니터' AS product, 80 AS amount),
    STRUCT('키보드' AS product, 30 AS amount)
  ] AS items,
  '2026-01-01' order_date
)

SELECT tmp,t.product, t.amount,tmp.order_date
FROM tmp, unnest(items) t; -- cross join의 축약형 콤마


-- big query 게시글 11) pivot ( 행 -> 열로 반환), UNPIVOT(열->행으로 반환)
-- PIVOT : 행을 열로 반환하는 SQL 연산자 - FROM 절에서 사용


-- 먼저 원본 데이터 확인
WITH score AS (
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)

SELECT *
from score;



-- 원본 데이터에서 subject 이름이 국어인 경우만 조회
WITH score AS (
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)

SELECT case when subject = '국어' then score end -- 국어가 아닌 것은 null로 남긴다 기존의 3행 2열 유지하면서
from score;


-- null은 출력 안하고 오직 국어인 것만 남기는 query

WITH tmp AS ( -- 여기선 score -> tmp로 이름 바꿔야 오류가 발생 안함. 이유 찾아보기
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)

SELECT max(case when subject = '국어' then score end) `국어` -- 어차피 나머지 값은 null이라서 min, max, sum 뭘 해도 상관없다
from tmp;





WITH tmp AS ( 
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)
select
case when subject = '국어' then score  end `국어`,
case when subject = '영어' then score  end `영어`,
case when subject = '수학' then score  end `수학`

from tmp;




-- 위의 query에서 null을 0으로 바꾼 query

WITH tmp AS ( 
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)
select
case when subject = '국어' then score else 0 end `국어`,
case when subject = '영어' then score else 0 end `영어`,
case when subject = '수학' then score else 0 end `수학`

from tmp;







-- 먼저 pivot 연산자 없이 행 -> 열로 변환하는 query, case 표현식 사용하여 구현한다
-- my sql은 pivot이 없어서 case 표현식으로 행->열로 변환해야한다
WITH tmp AS (
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)

SELECT
    MAX(CASE WHEN subject = '국어' THEN score END) AS `국어`, -- 어차피 나머지 값은 null이라서 min, max, sum 뭘 해도 상관없다
    MAX(CASE WHEN subject = '영어' THEN score END) AS `영어`,
    MAX(CASE WHEN subject = '수학' THEN score END) AS `수학`
FROM tmp;




with tmp as(
    select '국어' as subject, 90 as score union all
    select '영어',             85 union all
    select '수학',            100
)

select
  sum(case when subject ='국어' then score else 0 end) `국어`,
  sum(case when subject ='영어' then score else 0 end) `영어`,
  sum(case when subject ='수학' then score else 0 end) `수학`
from tmp;



-- pivot 연산자 사용

WITH tmp AS (
    SELECT '국어' AS subject, 90 AS score UNION ALL
    SELECT '영어',            85 UNION ALL
    SELECT '수학',           100
)

SELECT *
FROM tmp
PIVOT (
    MAX(score)
    FOR subject IN ('국어', '영어', '수학')
);



-- unpivot : 열이름을 행값으로 반환하는 SQL 연산자 - FROM 절에서 사용

-- 원본데이터
with tmp as(
      select
        90 as `국어`,
        85 as `영어`,
       100 as `수학`
)
select *
from tmp;


with tmp as(
      select
        90 as kor,
        85 as eng,
       100 as math
)
select "국어" as subject, kor as score
from tmp;


-- 위의 query 여러개

with tmp as(
      select
        90 as kor,
        85 as eng,
       100 as math
)
select "국어" as subject, kor as score from tmp
union all
select "영어" as subject, eng as score from tmp
union all
select "수학" as subject, math as score from tmp;

-- 먼저 unpivot 연산자 사용 없이 구현 -> UNION ALL 사용

WITH tmp AS (
    SELECT
        90 AS 국어,
        85 AS 영어,
        100 AS 수학
)

SELECT '국어' AS subject, 국어 AS score
FROM tmp

UNION ALL

SELECT '영어', 영어
FROM tmp

UNION ALL

SELECT '수학', 수학
FROM tmp;



-- unpivot 사용
WITH tmp AS (
    SELECT
        90 AS kor,
        85 AS eng,
       100 AS math
)

SELECT *
FROM tmp unpivot(tmp for subject in(kor,eng,math));


-- 요약
-- pivot : 행의 값을 -> 열 이름으로
-- case 표현식 + 집계함수
-- pivot 연산자


-- unpivot : 열의 이름을을 -> 행의 값으로
-- union all
-- unpivot 연산자

