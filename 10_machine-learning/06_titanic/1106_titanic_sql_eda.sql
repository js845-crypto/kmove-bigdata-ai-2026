-- 타이타닉 데이터 MySQL 탐색 (2026-11-06)
-- seaborn titanic.csv 를 titanic 테이블로 불러온 뒤 실행 (Workbench 가져오기 마법사)
-- 수업에서는 Spaceship Titanic으로 했고, 복습은 원조 타이타닉으로 같은 순서를 따라 했다.

CREATE DATABASE IF NOT EXISTS ml_eda DEFAULT CHARACTER SET utf8mb4;
USE ml_eda;
SET SQL_SAFE_UPDATES = 0;   -- Workbench 안전 모드에서 키 없는 UPDATE 허용

-- 1) 빈 문자열 → NULL (CSV로 불러오면 빈칸이 ''로 들어온다)
UPDATE titanic SET age = NULL WHERE age = '';
UPDATE titanic SET deck = NULL WHERE deck = '';
UPDATE titanic SET embarked = NULL WHERE embarked = '';

-- 2) 형 변환
ALTER TABLE titanic MODIFY age DECIMAL(5,2), MODIFY fare DECIMAL(10,4), MODIFY survived TINYINT;

-- 3) 결측 개수와 비율
SELECT COUNT(*) AS 전체,
       SUM(age IS NULL)                         AS age_결측,
       ROUND(AVG(age IS NULL) * 100, 1)         AS age_결측률,
       SUM(deck IS NULL)                        AS deck_결측,
       ROUND(AVG(deck IS NULL) * 100, 1)        AS deck_결측률,
       SUM(embarked IS NULL)                    AS embarked_결측
FROM titanic;

-- 4) 범주별 생존율
SELECT sex, pclass, COUNT(*) AS 인원, ROUND(AVG(survived) * 100, 1) AS 생존율
FROM titanic
GROUP BY sex, pclass
ORDER BY sex, pclass;

-- 5) 파생변수: 가족 수 구간
SELECT CASE WHEN sibsp + parch = 0 THEN '혼자'
            WHEN sibsp + parch BETWEEN 1 AND 3 THEN '2~4인'
            ELSE '5인 이상' END        AS 가족,
       COUNT(*)                        AS 인원,
       ROUND(AVG(survived) * 100, 1)   AS 생존율
FROM titanic
GROUP BY 가족
ORDER BY 생존율 DESC;

-- 6) 나이대 × 생존 (결측은 따로)
SELECT CASE WHEN age IS NULL THEN '미상'
            WHEN age < 13 THEN '어린이'
            WHEN age < 20 THEN '청소년'
            WHEN age < 60 THEN '성인'
            ELSE '노년' END            AS 나이대,
       COUNT(*) AS 인원,
       ROUND(AVG(survived) * 100, 1)   AS 생존율
FROM titanic
GROUP BY 나이대;

-- 7) 요금 사분위 구간별 생존율 (윈도 함수)
SELECT 요금구간, COUNT(*) AS 인원, ROUND(AVG(survived) * 100, 1) AS 생존율, ROUND(MIN(fare), 1) AS 최소요금, ROUND(MAX(fare), 1) AS 최대요금
FROM (SELECT survived, fare, NTILE(4) OVER (ORDER BY fare) AS 요금구간 FROM titanic) t
GROUP BY 요금구간
ORDER BY 요금구간;
