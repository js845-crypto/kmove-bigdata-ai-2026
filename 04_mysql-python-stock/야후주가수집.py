import dotenv
import pymysql
import yfinance as yf
import os
# .env 파일 읽기 - > load_dotenv 함수 호출

dotenv.load_dotenv()
# 메모리 , env파일에서 변수 읽기
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
print(f"DB_USER : {DB_USER}")


# MySQL 연결
conn = pymysql.connect(
    host="localhost",
    user=DB_USER,
    password=DB_PASSWORD,
    database="yahoo_stock",
    charset="utf8"
)
print(f"conn : {conn}")

cursor = conn.cursor()

ticker_sql = """
select ticker
from company
order by ticker
"""

cursor.execute(ticker_sql)
tickers = [r[0] for r in cursor.fetchall()] # 반복문을 리스트로 반환하는 comprehension

#tickers = []
# for r in corsor.fetchall0(): 위의 comprehension이랑 완전히 같은 코드
#    tickers.append(r[0])

print(f"tickers : {tickers}")

# tickers 갯수만큼 1년치 주가를 수집


# =====================================================
# yfinance 전체 API 문서
# https://ranaroussi.github.io/yfinance/reference/index.html
# yfinance 공식 API 문서 (download 함수)
# https://ranaroussi.github.io/yfinance/reference/api/yfinance.download.html?utm_source=chatgpt.com
# download()
#   period="1y"            → 최근 1년 데이터
#   auto_adjust=True       → 액면분할, 배당 등을 반영한 수정주가 사용
#   progress=True # False         → 진행률 출력 / 안함
#   multi_level_index=False → 컬럼을 단일 인덱스로 생성
# =====================================================


for ticker in tickers:
    print(f"{ticker} 수집중...")

    df = yf.download(
        ticker,
        period="1y",
        auto_adjust=True,
        progress=True,
        multi_level_index=False
    )

    for date, row in df.iterrows():

        sql = """
        INSERT IGNORE INTO stock_price
        (
            ticker,
            trade_date,
            open_price,
            high_price,
            low_price,
            close_price,
            volume
        )
        VALUES
        (
            %s,%s,%s,%s,%s,%s,%s
        )
        """

        cursor.execute(sql, (
            ticker,
            date.strftime("%Y-%m-%d"),
            float(row["Open"]),
            float(row["High"]),
            float(row["Low"]),
            float(row["Close"]),
            int(row["Volume"])
        ))

    conn.commit()
    print(f"{ticker} 저장 완료")
#     # df 확인용
#     df = yf.download(
#         "APPL",
#         period = "1y", # 1년
#         auto_adjust = True,
#         progress = True,
#         multi_level_index = False
#     )
#     print(df.head(10))


#     # df 첫번째 회사부터 1년치(행) 주가를 stock_price 테이블에 insert
#     # df 하나만 print해보면 index 명이 date 순서로 되있고 컬럼명이 나오는걸 알 수 있다
#     # date와 data를 분리하기 위해서 iterator를 사용한다 -> df.iterrows()

#     for r in df:
#         print(r)
#     #for i,d in df.iterrows():
#         #print(f"{i} | {d}")
    
print("모든 주식 데이터 저장 완료")






