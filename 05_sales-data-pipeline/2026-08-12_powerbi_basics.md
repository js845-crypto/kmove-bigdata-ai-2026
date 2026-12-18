# Power BI 기초 정리 (2026-08-12)

수업 때 Power BI Desktop으로 따라 한 순서를 나중에 다시 볼 수 있게 정리한 노트.

## 1. 데이터 가져오기
- 홈 → 데이터 가져오기 → MySQL 데이터베이스 → 서버 `localhost`, DB 이름 입력
- 처음 연결할 때 MySQL Connector/NET이 없으면 설치하라는 메시지가 뜬다
- 테이블을 고르고 **데이터 변환**을 누르면 Power Query 편집기로 들어간다

## 2. Power Query에서 정리
- 열 형식 바꾸기(날짜·정수·텍스트), 필요 없는 열 제거, 빈 값 바꾸기
- **쿼리 병합**: SQL의 JOIN과 같다. 조인 종류(왼쪽 외부, 내부 등)를 고른 뒤 확장 버튼으로 필요한 열만 펼친다
- **쿼리 추가**: SQL의 UNION과 같다

## 3. 모델 보기에서 관계 설정
- 기준이 되는 표(지역, 상품, 날짜)가 1, 판매 표가 N인 1:N 관계
- 필터 방향은 기본 '단일'로 두고, 꼭 필요할 때만 '양방향'
- 이렇게 차원 표가 사실 표를 둘러싼 모양이 별 모양 스키마(Star Schema)

## 4. DAX 측정값
```
총 매출 = SUM(sales[amount])
주문 수 = DISTINCTCOUNT(sales[order_id])
평균 주문 금액 = DIVIDE([총 매출], [주문 수])
지역별 매출 비중 = DIVIDE([총 매출], CALCULATE([총 매출], ALL(region)))
전년 대비 = DIVIDE([총 매출] - CALCULATE([총 매출], SAMEPERIODLASTYEAR('date'[date])), CALCULATE([총 매출], SAMEPERIODLASTYEAR('date'[date])))
```
- 계산 열은 행마다 값이 저장되고, 측정값은 보고서에서 필터가 바뀔 때마다 계산된다 → 합계·비율은 측정값으로
- `CALCULATE`는 필터 조건을 바꿔서 다시 계산, `ALL`은 필터를 무시

## 5. 시각화
- 카드(총 매출), 꺾은선(월별 추이), 막대(지역·상품별), 슬라이서(기간·지역)
- 시각적 개체 상호 작용 편집으로 한 차트를 클릭했을 때 다른 차트가 필터될지 정할 수 있다
