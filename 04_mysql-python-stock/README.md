# 04. Python × MySQL 주가 수집 · BigQuery 이관

**기간** 2026.07.27 ~ 07.28 · **도구** yfinance, PyMySQL, SQLAlchemy, pandas-gbq

| 날짜 | 내용 | 파일 |
|---|---|---|
| 07.27 | yfinance로 주가를 받아 MySQL `yahoo_stock` DB에 저장 | `야후주가수집.py` |
| 07.27 | MySQL에 저장한 주가를 다시 읽어 간단한 분석 | `데이터분석1.py` |
| 07.28 | 종목별 종가·시가·거래량 기초통계, 기간 최저가·최고가 (Workbench) | `2026-07-28_stock_basic_stats.sql` |
| 07.28 | MySQL 테이블을 BigQuery로 옮기기 (pandas → `to_gbq`) | `MYSQL_BIGQUERY_마이그레이션.py` |

## 실행 준비
DB 접속 정보는 코드에 쓰지 않고 `.env` 파일에서 읽습니다. `env.example`을 `.env`로 복사해서 값을 채우면 됩니다. (`.env`는 저장소에 올리지 않음)
