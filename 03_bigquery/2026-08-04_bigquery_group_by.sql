SELECT
    region,
    SUM(amount) total_sales
FROM test.sales
GROUP BY region;

SELECT
    product,
    SUM(amount)
FROM test.sales
GROUP BY product;

SELECT
    region,
    product,
    SUM(amount)
FROM test.sales
GROUP BY region, product;



-- rollup

select gender, count(*), grouping(gender)
from test.pirate
group by rollup(gender)

SELECT
    region,
    SUM(amount) sales
FROM test.sales
GROUP BY ROLLUP(region); -- 총계 조회

-- 다음과 쿼리와 동일(확장기능을 사용하지 않으면)
SELECT null, SUM(amount) sales FROM test.sales
UNION ALL
SELECT region, SUM(amount) sales FROM test.sales GROUP BY region;


SELECT
    region,
    product,
    SUM(amount) sales
FROM test.sales
GROUP BY ROLLUP(region, product);

-- 1) region + product 집계 
-- 2) region 집계(소계)
-- 3) 전체집계(총계)





-- cube

SELECT
    region,
    product,
    SUM(amount)
FROM test.sales
GROUP BY CUBE(region, product);

-- 1) region + product 집계 
-- 2) product 집계
-- 3) region 집계
-- 4) 전체집계를 합친다.



-- grouping sets


SELECT
    region,
    product,
    SUM(amount)
FROM test.sales
GROUP BY GROUPING SETS (region, product);

-- 1) product 집계
-- 2) region 집계

-- 다음과 동일
SELECT region, null, SUM(amount) sales FROM test.sales GROUP BY region
UNION ALL
SELECT null, product, SUM(amount) sales FROM test.sales GROUP BY product;


-- 괄호 유의, 결과가 다르다
select region, product ,year, sum(amount) sales 
from test.sales
group by grouping sets(region, (product, year));


-- grouping() : 확장된 group by 사용 여부 체크
-- rollup/cube의 집계값을 구분하는 grouping()함수 사용
select gender, count(*), grouping(gender)
from test.pirate
group by rollup(gender);







select case when gender is not null then gender
            when gender is null and grouping(gender) = 0 then 'null값'
            when gender is null and grouping(gender) = 1 then '전체총계'
            end `성별`, -- BigQuery 별칭은 백틱 사용 
            count(*)  
from test.pirate
group by rollup(gender);