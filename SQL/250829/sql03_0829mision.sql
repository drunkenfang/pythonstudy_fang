-- 문제1. Sakila 데이터베이스의 결제 내역을 활용하여 다음 조건을 만족하는 SQL 쿼리를 작성하세요.
-- 고객별 결제 내역을 (날짜순으로 정렬)하여 누적 결제 금액을 계산하고, 
-- 각 결제 건마다 (이전 결제 금액 차이)와 (다음 결제 금액 차이)를 구하세요. 
-- 고객별 (첫 번째 결제일)과 (마지막 결제일)을 찾으며, 전체 고객의 총 결제 금액을 기준으로 (5개의 그룹)으로 나누어 각 결제가 속한 그룹을 표시하세요. 
-- 또한 고객별 (총 결제 금액)을 기준으로 (내림차순 순위)를 매기되, 동일 금액은 같은 순위를 부여하고 이후 순위는 연속되게 이어지도록 하세요. 
-- 고객별 총 결제 금액에 대해 (백분위 순위)와 (누적 분포)를 계산하고, 마지막으로 (고객별 결제 내역을 날짜순으로 정렬했을 때) 각 (결제가 몇 번째 결제인지 순서)를 부여하세요.
-- 위 내용들을 다음 항목으로 출력해주세요. 

-- 필드 정의
-- customer_id, payment_date, cumulative_amount(고객별 결제내역 누적결제)
-- prev_payment_diff(이전 결제금액 차이), next_payment_diff(다음 결제금액 차이), 
-- first_payment_date(고객별 첫번째 결제일), last_payment_date(고객별 마지막 결제일), 
-- total_amount_rank(고객별 총결제금액 내림차순 순위), payment_amount_pct_rank(고객별 총결제금액 백분위 순위), payment_amount_cume_dist(고객별 총결제금액 누적분포), 
-- total_amount_group(5개 그룹 전체 고객의 총 결제 금액기준), group_row_number(날짜순 고객별 결제 내역 순번)




WITH
-- 1) 결제 기본정보 
payments AS (
  SELECT
    p.payment_id,
    p.customer_id,
    p.amount,
    p.payment_date
  FROM payment AS p
),

-- 2) 고객별 집계(총액, 첫/마지막 결제일)
customer_stats AS (
  SELECT
    customer_id,
    SUM(amount) AS total_amount,
    DATE(MIN(payment_date)) AS first_payment_date,
    DATE(MAX(payment_date)) AS last_payment_date
  FROM payment
  GROUP BY customer_id
),

-- 3) 고객 간 순위/백분위/누적분포/5등분 그룹
customer_ranks AS (
  SELECT
    customer_id,
    total_amount,
    first_payment_date,
    last_payment_date,
    ROUND(DENSE_RANK()  OVER (ORDER BY total_amount DESC), 2) AS total_amount_rank ,          -- 동일 금액 같은 순위, 다음 순위는 연속
    ROUND(PERCENT_RANK() OVER (ORDER BY total_amount), 2) AS payment_amount_pct_rank,   -- [0,1] 구간 백분위(최솟값 0, 최댓값 1)
    ROUND(CUME_DIST()   OVER (ORDER BY total_amount), 2)  AS payment_amount_cume_dist,  -- 누적분포(해당 값 이하 비율)
    NTILE(5) OVER (ORDER BY total_amount DESC)  AS total_amount_group         -- 전체 고객 총액 기준 5개 그룹(1=상위)
  FROM customer_stats
),

-- 4) 결제별: 고객 안에서 시간순 정렬해 누적합/이전·다음 차이/순번 계산
payments_sequenced AS (
  SELECT
    p.payment_id,
    p.customer_id,
    p.payment_date,
    p.amount,
    -- 결제 순서
    ROW_NUMBER() OVER (
      PARTITION BY p.customer_id
      ORDER BY p.payment_date, p.payment_id
    ) AS group_row_number,

    -- 누적 결제 금액(고객별, 시간순)
    SUM(p.amount) OVER (
      PARTITION BY p.customer_id
      ORDER BY p.payment_date, p.payment_id
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_amount,

    -- 이전 결제 금액 차이 = 현재 - 직전
    (p.amount - LAG(p.amount) OVER (
       PARTITION BY p.customer_id
       ORDER BY p.payment_date, p.payment_id
     )) AS prev_payment_diff,

    -- 다음 결제 금액 차이 = 다음 - 현재
    (LEAD(p.amount) OVER (
       PARTITION BY p.customer_id
       ORDER BY p.payment_date, p.payment_id
     ) - p.amount) AS next_payment_diff
  FROM payments AS p
)

-- 5) 최종 출력: 결제행(payments_sequenced)에 고객 집계/랭크(customer_ranks) 붙이기
SELECT
  cr.total_amount_group,
  ps.customer_id,
  ps.payment_date,
  ps.cumulative_amount,
  ps.prev_payment_diff,
  ps.next_payment_diff,
  cr.first_payment_date,
  cr.last_payment_date,
  cr.total_amount_rank,
  cr.payment_amount_pct_rank,
  cr.payment_amount_cume_dist,
  ps.group_row_number
FROM payments_sequenced AS ps
JOIN customer_ranks    AS cr
  ON cr.customer_id = ps.customer_id
ORDER BY
  cr.total_amount_group,
  ps.customer_id,
  ps.payment_date,
  ps.payment_id;  -- 동시 타임스탬프 정렬 안정화
