# 08. 이상치 탐지 · 시각화

**기간** 2026.09.18 ~ 09.21 · **도구** pandas, scikit-learn, matplotlib, seaborn

| 날짜 | 파일 | 내용 |
|---|---|---|
| 09.18 | `2026-09-18_outlier_scaling.ipynb` | 다이아몬드 가격으로 IQR·Z-score 비교, 로그 변환, 측정 오류(크기 0) 찾기, Standard·MinMax·Robust 스케일러 |
| 09.21 | `2026-09-21_matplotlib_seaborn.ipynb` | Figure·Axes 구조, subplots, 산점도·박스플롯·회귀선·히트맵, `relplot`으로 그룹별 나눠 그리기 |

가격처럼 오른쪽 꼬리가 긴 변수는 IQR로 자르면 진짜 비싼 물건이 이상치로 잡힌다. 이상치는 '지울 값'이 아니라 '확인할 값'이라는 걸 데이터로 확인했다.
