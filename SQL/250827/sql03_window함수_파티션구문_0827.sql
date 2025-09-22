-- 파티션구문 보완 설명 

#customer id, rental date추출 
SELECT
	customer_id,
    rental_date
FROM rental;


#파티션으로 부분 집합화 -> 그룹화, 집계함수 가능 / 파티션별 아이템 갯수 32개, 전체 32번째까지 돌았다. 
SELECT
	customer_id,
    rental_date,
    COUNT(*) OVER (PARTITION BY customer_id)
FROM rental;


#cusotmerid 기준 부분집합을 rental date로 정렬해서 오름차순으로 값의 순서대로 1~32번 순번 매김
SELECT
	customer_id,
    rental_date,
    COUNT(*) OVER (PARTITION BY customer_id ORDER BY rental_date) count
FROM rental;

#고객별 대여날짜별 누적대여 횟수 계산
-- 고객 누적대여횟수 (대여날짜별 * 카운트
-- 1.고객별 rental date(customer id로 정리
SELECT
	customer_id,
	rental_date
FROM rental;


-- 2.부분집합
-- unbounded preceding 파티션의 첫번째 행부터 시작해라 / 
-- current row 하나의 파티션의 아이템의 갯수를 하나씩 읽어 내려간다- 읽는 단계에서는 반복순회 
SELECT
	customer_id,
	rental_date,
    COUNT(*) OVER (PARTITION BY customer_id ORDER BY rental_date
					ROWS BETWEEN unbounded preceding AND current row) counts 
FROM rental;


-- customer_id별 부분집합 - 32개의 값을 가지고 있는 한개의 파티션을 읽어오는데 / 해당 파티션을 마지막 순서값까지 '읽었다'
-- 파티션의 첫번째행부터 /  unbounded following 해당파티션의 '마지막'까지 
SELECT
	customer_id,
	rental_date,
    COUNT(*) OVER (PARTITION BY customer_id ORDER BY rental_date
					ROWS BETWEEN unbounded preceding AND unbounded following) counts  
FROM rental;


-- 1 preceding AND 1 following : currentrow기준 현재 읽어내려오는 그룹에서 순회하면서 값을 일고 개수를 찾음 
-- 첫번째 행을 봤더니 count가 2 해당행을 읽는 타이밍이 1이라는 값이 나오려면 오로지 1번째 값만 나옴 
-- 값이 유일하게 하나인 값을 찾으라고 할때 
-- 내앞의 값1 / 나1 / 내 뒤의 값1 -> 다 있으면 3
SELECT
	customer_id,
	rental_date,
    COUNT(*) OVER (PARTITION BY customer_id ORDER BY rental_date
					ROWS BETWEEN 1 preceding AND 1 following) counts  
FROM rental;



-- 예제1. PARITON BY
-- 날짜별 지불값 
SELECT
	R.rental_date, 
	P.amount
FROM payment P
JOIN rental R USING(rental_id);

-- 사용자별로 분류, 렌탈비용을 집계
SELECT
	R.customer_id,
	R.rental_date, 
	P.amount,
    SUM(P.amount) OVER (PARTITION BY R.customer_id ORDER BY rental_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) sample #partion으로 조건 만들어서 집계 
FROM payment P
JOIN rental R USING(rental_id);


-- 누적평균 
SELECT
	R.customer_id,
	R.rental_date, 
	P.amount,
    AVG(P.amount) OVER (PARTITION BY R.customer_id ORDER BY rental_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as avg #partion으로 조건 만들어서 집계 
FROM payment P
JOIN rental R USING(rental_id);


#같은 customer id에서 누적합산
SELECT
	R.customer_id,
	R.rental_date, 
	P.amount,
    DATE(R.rental_date),
    SUM(P.amount) OVER (PARTITION BY R.customer_id ORDER BY rental_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) sample #partion으로 조건 만들어서 집계 
FROM payment P
JOIN rental R USING(rental_id);


-- ROW대신 RANGE 
SELECT
	R.customer_id,
	R.rental_date, 
	P.amount,
    DATE(R.rental_date),
    SUM(P.amount) OVER (PARTITION BY R.customer_id ORDER BY rental_date
						RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) sample #partion으로 조건 만들어서 집계 
FROM payment P
JOIN rental R USING(rental_id);


-- sum요소 뒤에 order by date뒤에 시간값이 있으니 시간값 추출했으니 추출값 기준으로 날짜중심 정렬 
-- rows에서는 같은 날이라도 따로따로 하는데에 비해서 date정렬하면 같은날 값은 하나로 묶어버림 (같은 값을 가지고 있다면 하나의 행으로 간주함)-- 
SELECT
	R.customer_id,
	R.rental_date, 
	P.amount,
    DATE(R.rental_date),
    SUM(P.amount) OVER (PARTITION BY R.customer_id ORDER BY DATE(rental_date)
						RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) sample #partion으로 조건 만들어서 집계 
FROM payment P
JOIN rental R USING(rental_id);

-- film_id당 어떤 매출이 발생했나 & 누적매출 
-- OVER 파티션 구문과 집계함수 쓸때 
-- ORDER BY P.payment_date 지금 날짜를 기준으로 
SELECT
	I.film_id,
	P.amount,
    P.payment_date,
    sum(P.amount) OVER (PARTITION BY I.film_id ORDER BY P.payment_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) revenue
FROM payment P
JOIN rental R USING(rental_id)
JOIN inventory I USING(inventory_id);


-- 미션) 장르별 영화 대여 수익 
-- 영화 장르의 수익성 분석이 필요
-- 장르별 대여 수익의 누적 합계와 전체 대여 수익 대비 비율을 출력 

-- 셀프 문제풀이
-- 수익 amount 누적합계 - 장르별 파티션, 장르별 누적합계 / 수익 * 100  
SELECT 
	amount OVER (PARTITION BY film_id
FROM payment;


-- 선생님문제풀이 
-- 수익 - payment 장르당 합계 - 카테고리
-- rental_id // inventory_id// film_id // category_id
-- with절 임시데이터
-- with => 장르당 총 합계 매출금액 
-- partition 특정 기준으로 다시 그룹을 다시 쪼갬 
WITH genre_revenue AS (
	SELECT
		C.name genre,
		SUM(P.amount) revenue #카테고리당 누적 수익
	FROM payment P
	JOIN rental R USING(rental_id)
	JOIN inventory I USING(inventory_id)
	JOIN film F USING(film_id)
	JOIN film_category FC USING(film_id)
	JOIN category C USING(category_id)
	GROUP BY C.name #카테고리당 sum 나옴 
)
SELECT
	genre,
    revenue,
    SUM(revenue) OVER (partition by revenue ORDER BY  revenue DESC #partition by revenue는 생략 가능 
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) revenue2,
	revenue / SUM(revenue) OVER() revenue_ratio
FROM genre_revenue;


-- partition쓰지 않고 sum~over를 쓰면 전체 총 결과를 기준으로 그룹핑을 하겠다는 말  cf partition by는 특정 필드 기준으로 값을쪼개겠다
-- sum의 인자값을 하나의 파티션으로 인식하고 누적합계 알아서 계산
WITH genre_revenue AS (
	SELECT
		C.name genre,
		SUM(P.amount) revenue #카테고리당 누적 수익
	FROM payment P
	JOIN rental R USING(rental_id)
	JOIN inventory I USING(inventory_id)
	JOIN film F USING (film_id)
	JOIN film_category FC USING(film_id)
	JOIN category C USING(category_id)
	GROUP BY C.name #카테고리당 sum 나옴 
)
SELECT
	genre,
    revenue,
    SUM(revenue) OVER (ORDER BY revenue DESC #partition by revenue는 생략 가능 
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) revenue2,
	revenue / SUM(revenue) OVER() revenue_ratio #SUM(revenue) OVER() : 전체 누적 되어진 값 / 모든 장르의 누적 값 중 해당 revenue의 값이 몇프로인가? 
FROM genre_revenue;


-- 예제
SELECT 
	rental_id,
    rental_date,
    LAG(rental_id, 1, 0)  OVER (ORDER BY rental_date) prev_rental  #LAG() 특정컬럼의 몇번째에 있는 값을 찾아오라 LAG(rental_id, 1, 0) : 렌탈id컬럼에서 현재행 위 행의 값 찾아오고 없으면 0 찾아와라
FROM rental;

SELECT 
	rental_id,
    rental_date,
    LEAD(rental_id, 1, 0)  OVER (ORDER BY rental_date) next_rental  
FROM rental;

SELECT
	I.film_id,
    R.rental_date,
    FIRST_VALUE(R.rental_date) OVER (PARTITION BY I.film_id ORDER BY R.rental_date),
    LAST_VALUE(R.rental_date) OVER (PARTITION BY I.film_id ORDER BY R.rental_date
     								ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM rental R
JOIN inventory I USING(inventory_id); 


SELECT
	I.film_id,
    R.rental_date,
    FIRST_VALUE(R.rental_date) OVER (PARTITION BY I.film_id ORDER BY R.rental_date),
    LAST_VALUE(R.rental_date) OVER (PARTITION BY I.film_id ORDER BY R.rental_date
     								ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) counts
FROM rental R
JOIN inventory I USING(inventory_id); 

-- percent_rank, cume_dist, ntile 8월 28일 이어서 학습 
