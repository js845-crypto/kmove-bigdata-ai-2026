-- 8월 4일
-- power bi 5) 게시글에서 정규화되지 않은 csv파일을 정규화된 테이블에 입력하기 라는 링크 게시글로 이동

CREATE TABLE customer(
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(50),
    grade VARCHAR(20),
    region VARCHAR(30)
);

CREATE TABLE product(
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    unit_price INT
);

CREATE TABLE sales(
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    product_id VARCHAR(10),
    qty INT,
    sales INT,
    FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY(product_id) REFERENCES product(product_id)
);


select *
from customer c join sales s
on c.customer_id = s.customer_id
	join product p
    on s.customer_id = p.product_id;  -- 이건 틀린 것
    

select *
from customer c join sales s 
on c.customer_id = s.customer_id
	join product p
    on s.product_id = p.product_id;
    
    
-- group by 확장 기능
-- 상품별 판매량
select product_id, count(*)
from sales
group by product_id;

-- 전체 상품 판매량
select count(*)
from sales;
-- group by null; 이 생략되있는것과 같으므로 전체 판매량이 나옴

select 'total' as "total", count(*)
from sales;

-- 전체 판매량과 각 판매량 합쳐서 조회
-- window 함수랑은 결이 다르다.  window함수는 집계와 원래 결과를 join하는것이고 이 방식은 원래 결과에 집계를 추가
select product_id, count(*)
from sales
group by product_id
union all -- 이것이 중요
select 'total' as "total", count(*)
from sales;

-- group by 확장 방식. 위와 완전히 결과가 같다
select product_id, count(*)
from sales
group by rollup(product_id); -- group by 확장


-- 아래의 두가지 방식 차이점 공부하기
select product_id, customer_id, count(*)
from sales
group by product_id, customer_id;

select product_id, customer_id, count(*)
from sales
group by rollup(product_id, customer_id);


