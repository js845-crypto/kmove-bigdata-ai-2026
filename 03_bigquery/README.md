# 03. Google BigQuery

**기간** 2026.08.04 ~ 08.05 · **도구** BigQuery 콘솔

| 날짜 | 내용 | 파일 |
|---|---|---|
| 08.04 | GROUP BY 확장: ROLLUP(소계·총계), CUBE, GROUPING SETS | `2026-08-04_bigquery_group_by.sql` |
| 08.05 | QUALIFY로 순위 조건 걸기(인라인 뷰·CTE와 비교), ARRAY·UNNEST·STRUCT | `2026-08-05_qualify_array_struct.sql` |

- 윈도 함수 결과로 WHERE를 걸면 실행 순서(FROM → WHERE → SELECT) 때문에 에러가 난다. 예전엔 인라인 뷰나 CTE로 감쌌는데, BigQuery는 `QUALIFY`로 바로 걸 수 있다.
- MySQL 주가 데이터를 BigQuery로 옮긴 작업은 [04_mysql-python-stock](../04_mysql-python-stock)에 있습니다.
