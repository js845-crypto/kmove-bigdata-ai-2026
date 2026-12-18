# 05. 판매 데이터 파이프라인 · Power BI 기초

**기간** 2026.08.04 ~ 08.12 · **도구** PyMySQL, google-cloud-bigquery, Power BI Desktop

| 날짜 | 내용 | 파일 |
|---|---|---|
| 08.04 | 판매 CSV를 MySQL 테이블에 적재 | `csv_mysql_insert.py`, `Sales_All.csv` |
| 08.04 | 같은 CSV를 BigQuery 테이블로 적재 | `bigquery_insert2.py` |
| 08.12 | Power BI 기초: MySQL 연결, 관계, 병합, DAX 측정값 (정리 노트) | `2026-08-12_powerbi_basics.md` |

비밀번호와 GCP 프로젝트 ID는 환경변수(`MYSQL_PASSWORD`, `GCP_PROJECT`)로 읽게 바꿨습니다.
