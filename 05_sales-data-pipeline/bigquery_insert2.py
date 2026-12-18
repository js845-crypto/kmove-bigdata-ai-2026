import os
from google.cloud import bigquery
import pandas as pd
import pandas_gbq
import pydata_google_auth

# --------------------------------------------------
# BigQuery 인증
# --------------------------------------------------

scopes = [
    "https://www.googleapis.com/auth/bigquery"
]

credentials = pydata_google_auth.get_user_credentials(
    scopes=scopes
)

project_id = os.getenv("GCP_PROJECT", "내-프로젝트-ID")
dataset_id = "test"
table_id = "pirate"

# --------------------------------------------------
# BigQuery Client 생성
# --------------------------------------------------

client = bigquery.Client(
    project=project_id,
    credentials=credentials
)

# --------------------------------------------------
# pirate 테이블 생성
# --------------------------------------------------

sql = f"""
CREATE OR REPLACE TABLE `{project_id}.{dataset_id}.{table_id}` (
    name STRING,
    gender STRING
)
"""

client.query(sql).result()

print("pirate 테이블 생성 완료")

# --------------------------------------------------
# DataFrame 생성
# --------------------------------------------------

df = pd.DataFrame({
    "name": [
        "루피",
        "조로",
        "나미",
        "우솝",
        "상디",
        "쵸파",
        "로빈",
        "프랑키",
        "브룩",
        "징베",
        "메리",
        "써니"
    ],
    "gender": [
        "남",
        "남",
        "여",
        "남",
        "남",
        "남",
        "여",
        "남",
        "남",
        "남",
        None,
        None
    ]
})

print(df)

# --------------------------------------------------
# BigQuery 업로드
# --------------------------------------------------

pandas_gbq.to_gbq(
    dataframe=df,
    destination_table=f"{dataset_id}.{table_id}",
    project_id=project_id,
    credentials=credentials,
    if_exists="append"
)

print("데이터 업로드 완료")