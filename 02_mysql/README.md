# 02. MySQL

**기간** 2026.07.13 ~ 08.04 · **도구** MySQL 8, MySQL Workbench, PyMySQL · **실습 DB** sakila, 직접 만든 test DB

수업 중 Workbench에서 작성한 쿼리를 날짜별 파일로 정리했습니다. 주석은 수업 때 적은 메모 그대로입니다.

| 날짜 | 내용 | 파일 |
|---|---|---|
| 07.13 | DDL(create·drop·alter)과 DML 기초 / 파이썬에서 PyMySQL로 INSERT·SELECT | `2026-07-13_ddl_dml_basics.sql`, `2026-07-13_python_pymysql.ipynb` |
| 07.14 | SELECT 실행 순서, WHERE·ORDER BY·LIMIT (sakila customer·film) | `2026-07-14_select_basics.sql` |
| 07.15 | CASE로 영화 러닝타임 구분, 단일행 함수, GROUP BY | `2026-07-15_case_functions_groupby.sql` |
| 07.16 | INNER JOIN (country·city·address) / 출결 관리 프로그램과 SQL 연동 | `2026-07-16_sakila_country_city.sql`, `2026-07-16_lms_attendance_app.py` |
| 07.17 | 제약조건(PK·NOT NULL·FK)으로 학생 테이블 설계 | `2026-07-17_constraints_student.sql` |
| 07.20 | LEFT·RIGHT JOIN, 매칭 안 되는 행 찾기 | `2026-07-20_join_outer.sql` |
| 07.21 | GROUP BY와 HAVING, 실행 순서 복습 | `2026-07-21_groupby_having.sql` |
| 07.22 | 서브쿼리, EXISTS | `2026-07-22_subquery_exists.sql` |
| 07.23 | 윈도 함수(RANK·ROW_NUMBER·LAG, ROWS·RANGE 프레임) | `2026-07-23_window_functions.sql` |
| 07.24 | 윈도 함수 연습문제(고객별 최근 3회 결제 합계 등), VIEW | `2026-07-24_window_practice.sql` |
| 07.27 | 옵티마이저와 실행 계획(EXPLAIN) | `2026-07-27_optimizer_explain.sql` |
| 07.30 | 데이터 모델링: NULL이 많은 L자형 테이블 나누기 | `2026-07-30_modeling_null.sql` |
| 07.31 | 이상현상(삽입·수정·삭제)과 1정규형 | `2026-07-31_anomaly_1nf.sql` |
| 08.03 | 2정규형·3정규형 | `2026-08-03_2nf_3nf.sql` |
| 08.04 | 정규화되지 않은 CSV를 정규화된 테이블에 나눠 넣기 | `2026-08-04_csv_to_normalized.sql` |

비밀번호가 들어가는 파이썬 코드는 `MYSQL_PASSWORD` 환경변수로 읽도록 바꿔서 올렸습니다.
