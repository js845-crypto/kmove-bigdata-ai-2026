
-- optimizer와 실행계획

SELECT
    c.name AS category, f.title, f.length, a.first_name, a.last_name
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
JOIN film_actor fa
    ON f.film_id = fa.film_id
JOIN actor a
    ON fa.actor_id = a.actor_id
WHERE c.name = 'Action' AND f.length >= 120
ORDER BY f.length DESC;



-- 여기서부터 야후 라이브러리이용해서 주가 수집
use yahoo_stock;

CREATE TABLE company (
    ticker VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL
);

CREATE TABLE stock_price (
    ticker VARCHAR(10) NOT NULL,
    trade_date DATE NOT NULL,

    open_price DECIMAL(10,2),
    high_price DECIMAL(10,2),
    low_price DECIMAL(10,2),
    close_price DECIMAL(10,2),
    volume BIGINT,

    PRIMARY KEY (ticker, trade_date),

    CONSTRAINT fk_stock_company
        FOREIGN KEY (ticker)
        REFERENCES company(ticker)
);

INSERT INTO company VALUES
('AAPL','Apple'),
('MSFT','Microsoft'),
('GOOGL','Alphabet'),
('AMZN','Amazon'),
('META','Meta'),
('NVDA','NVIDIA'),
('TSLA','Tesla'),
('NFLX','Netflix'),
('AMD','AMD'),
('INTC','Intel');

select * from stock_price;
select ticker from company;

-- python 다 코드 실행 후에 query 실행
select * from stock_price;

-- 251일 * 10개 회사 = 2510개
select count(*) from stock_price;

-- 회사별 입력된 마지막 날짜의 회사별 주가만 조회
select *
from company c inner join stock_price sp
on c.ticker = sp.ticker
order by  sp.trade_date desc, c.ticker
limit 10; -- 회사가 10개인걸 알 때만 가능

select max(trade_date) from stock_price;

-- 회사가 10개가 아니어도
select *
from company c inner join stock_price sp
on c.ticker = sp.ticker
where sp.trade_date = (select max(trade_date) from stock_price)
order by c.ticker;








