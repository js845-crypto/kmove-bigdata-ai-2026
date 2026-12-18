import os
# count = 1
# while True:
    
#    flag = input("입력(종료 q/Q):").upper() # upper()는 q를 입력하던 Q를 입력하던 대문자로 통일

    # Q, q 입력하면 무한루프 탈출 
#    if flag == "Q" :
#       break


#    print(f"{count} 입력값 : {flag}")
#    count += 1


import pymysql

try:
    conn = pymysql.connect(
        host="localhost",
        user="root",
        password=os.getenv("MYSQL_PASSWORD", ""),
        database="lms",
        charset="utf8"
    )

    cursor = conn.cursor()

    while True:

        # 영문자는 대문자로 변경
        student_id = input("학생 아이디(q/Q 종료) : ").upper()

        if student_id == "Q":
            break

        # 학생 존재 여부 확인
        sql = """
        SELECT *
        FROM student
        WHERE id=%s
        """

        cursor.execute(sql, (student_id,)) # student_id 괄호 씌운 이유는 항상 tuple로 들어가야하기 때문에 한개여도 tuple

        # 조회 결과가 없으면(NULL이면) 반환값은 None, 있으면 튜플(tuple) 하나를 반환한다.
        if cursor.fetchone() is None:
            print("존재하지 않는 학생입니다.")
            continue

        # 입력할 학생의 오늘 출석 정보 조회
        # 없으면 None, 있다면 출석은 이미 되었고 퇴실 여부만 이후에 확인을 하면되니 "leave_time"값만 조회
        # leave_time은 아예 없으면 출석 안한거고 숫자가 나오면 퇴실, null이면 출석만 하고 퇴실 안한 것이므로 그 다음 과정 진행
        sql = """
        SELECT leave_time
        FROM attendance
        WHERE id=%s AND attend_date=CURDATE()
        """

        cursor.execute(sql, (student_id,))
        result = cursor.fetchone()

        # 오늘날짜의 출결정보가 없으면 출석(입실) -> INSERT
        if result is None:

            sql = """
            INSERT INTO attendance(id, attend_date, enter_time, leave_time)
            VALUES(%s, CURDATE(), CURTIME(), NULL)
            """

            cursor.execute(sql, (student_id,))
            conn.commit()

            print("입실 처리 완료")

        # SELECT절의 첫번째[0] 조회 열(leave_time)값이 NULL이면 -> 퇴실하지 않은 경우 -> 퇴실시간 NULL에서 수정 -> UPDATE
        elif result[0] is None:

            sql = """
            UPDATE attendance
            SET leave_time=CURTIME()
            WHERE id=%s
              AND attend_date=CURDATE()
              AND leave_time IS NULL
            """

            cursor.execute(sql, (student_id,))
            conn.commit()

            if cursor.rowcount == 1:
                print("퇴실 처리 완료")
            else:
                print("퇴실 처리 실패")

        # 오늘 날짜의 학생정보도 있고, 퇴실시간도 NULL이 아니면 ->  퇴실한 경우
        else:
            print("이미 퇴실 처리된 학생입니다.")

except Exception as e:
    print("프로그램 오류 :", e)

finally:
    cursor.close()
    conn.close()
    print("프로그램 종료")


 