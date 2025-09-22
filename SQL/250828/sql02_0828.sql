#영화 길이에 대한 백분위 순위와 누적 분포 계산 
#백분위 순위 : 전체를 100% => 0 ~ 1  ex)상위몇프로에 있는가? 
#누적분포 : 전체를 기준으로 각 그룹의 비율이 몇프로대까지 인지를 누적해서 보는 것 => cume_dist()

SELECT
	title, length,
    PERCENT_RANK() OVER (ORDER BY length) percent,
    CUME_DIST() OVER (ORDER BY length) cume
FROM film;

-- customerid-name매칭 테이블 찾아오기 
SELECT
	customer_id,
    CONCAT(first_name, ",", last_name) AS customer_name,
    NTILE(4) OVER (ORDER BY customer_id) AS cusotmer_group
FROM customer; 

-- 문제1. payment 테이블에서 각 고객들의 결제금액을 출력하세요. 
-- 단, 출력 내용은 다음과 같이 같아야합니다. 
-- 고객 ID, 고객 결제금액, 해당 행의 결제 금액의 이전 결제금액, 해당 행의 결제 금액의 다음 결제금액  
-- 단 group by불가 
-- lead, lag사용?
-- 셀프 문제풀이
SELECT
	C.customer_id,
    SUM(P.amount),
    
from payment
group by 
join customer C USING 
join customer C USING 
join customer C USING ;

-- 선생님 문제풀이
SELECT
	customer_id,
    amount, 
    LAG(amount) OVER (PARTITION BY customer_id ORDER BY payment_date) AS previous_amount,-- 윗줄 row값 찾아옴
	LEAD(amount) OVER (PARTITION BY customer_id ORDER BY payment_date) AS next_amount-- 윗줄 row값 찾아옴
FROM payment;


-- 문제 - rental테이블에서 각 고객별로 첫번째 대여일자와 마지막 대여일자를 출력하세요 
-- 출력 결과물에는 고객 ID, 첫번째 대여일자, 마지막 대여일자가 포함되어 있으면 됩니다. 
-- 셀프문제풀이
WITH(
SELECT
	C.customer_id customer_id, 
	R. rental_date rental_date
FROM rental
JOIN customer USING customer_id
GROUP BY customer_id);

#이렇게 하면 final_rental_date값이 이상함
SELECT
	DISTINCT customer_id, 
    FIRST_VALUE(rental_date) OVER 
		(PARTITION BY customer_id ORDER BY rental_date) AS first_rental_date, #customer id 내의 rental date - 에서 정렬 ORDER BY rental_date rentaldate오름차순
	LAST_VALUE(rental_date) OVER
		(PARTITION BY customer_id ORDER BY rental_date) AS final_rental_date # -> 이렇게 하면 적용되어야할 범위를 지정해줘야 하는데 
FROM rental;

#이렇게 파티션 한정을 rows로 한정해주어야 
SELECT
	DISTINCT customer_id, 
    FIRST_VALUE(rental_date) OVER 
		(PARTITION BY customer_id ORDER BY rental_date) AS first_rental_date, #customer id 내의 rental date - 에서 정렬 ORDER BY rental_date rentaldate오름차순
	LAST_VALUE(rental_date) OVER
		(PARTITION BY customer_id ORDER BY rental_date
			ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING  #파티션의 범위 한정 
        ) AS final_rental_date 
FROM rental;


-- payment테이블에서 각 직원이 처리한 첫번째 결제와 마지막 결제 금액을 출력해주세요 
-- 직원ID, 첫번째 결제금액, 마지막 결제금액 
-- 셀프 문제풀이
SELECT
	DISTINCT customer_id, 
    FIRST_VALUE(amount) OVER 
		(PARTITION BY customer_id ORDER BY payment_date) AS first_pay, #customer id 내의 rental date - 에서 정렬 ORDER BY rental_date rentaldate오름차순
	LAST_VALUE(amount) OVER
		(PARTITION BY customer_id ORDER BY payment_date
			ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING  #파티션의 범위 한정 
        ) AS final_pay 
FROM payment;

-- 선생님 문제풀이
-- 결제건에 대한 직원 id찾아오기
SELECT
	DISTINCT staff_id,
    FIRST_VALUE(amount) OVER
		(PARTITION BY staff_id ORDER BY payment_date) AS first_payment_amount,
	LAST_VALUE(amount) OVER
	(PARTITION BY staff_id ORDER BY payment_date
		ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_payment_amount
FROM payment;


-- 문제2. film테이블에서 각 영화의 대여기간에 대한 백분위순위, 누적 분포를 계산해주세요. 
-- 영화제목, 대여기간rentalduration, 백분위 순위, 누적분포 -> 출력되게 해주세요! 
-- 셀프문제풀이
SELECT
	title, rental_duration,
    PERCENT_RANK() OVER (ORDER BY rental_duration) percent,
    CUME_DIST() OVER (ORDER BY rental_duration) cume
FROM film;

-- 선생님 문제출이
SELECT
	title, rental_duration,
    PERCENT_RANK() OVER (ORDER BY rental_duration) AS percentile_rank, 
    CUME_DIST() OVER (ORDER BY rental_duration) AS cumulative_distribution
FROM film;

-- customer테이블에서 각 고객의 결제금액에 대한 백분위 순위와 누적분포를 계산해 주세요
-- 고객id, 총결제금액, 백분위순위, 누적분포 -> 출력되어야할대상 
-- 셀프 문제풀이 -> error code 1140
SELECT
	DISTINCT C.customer_id customer_id, 
    sum(P.amount) customer_payment,
	PERCENT_RANK() OVER (ORDER BY P.amount) AS percentile_rank, 
    CUME_DIST() OVER (ORDER BY P.amount) AS cumulative_distribution
FROM customer C
JOIN payment P USING (customer_id);

-- 선생님문제풀이 
-- 2개 테이블 붙이기부터
SELECT
	C.customer_id, 
    SUM(P.amount)
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;


-- 백분위와 누적분포 정렬 
-- 이렇게 하면 에러뜸 -> total amount칼럼 부재 -> 윈도우 함수에는 as를 못쓴다! row값 찾아와야함 
SELECT
	C.customer_id, 
    SUM(P.amount) AS total_amount,
    PERCENT_RANK() OVER (ORDER BY total_amount DESC) #이자리에 직접적으로 as값이 아닌 원래의 필드값을 넣어야 연산이됨 
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id
ORDER BY total_amount;


SELECT
	C.customer_id, SUM(P.amount) AS total_amount,
    PERCENT_RANK() OVER (ORDER BY SUM(P.amount) DESC) AS percentile_rank,
    CUME_DIST() OVER (ORDER BY SUM(P.amount) DESC) AS cumulative_distribution
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id
ORDER BY total_amount;


-- rental테이블에서 각 고객별로 대여순서(asc)에 따른 누적 대여 횟수(cumulative)를 불력해 주세요. 
-- 대여ID, 고객 ID, 대여 날짜, 누적 대여 횟수 -> 출력되어야 합니다. 
SELECT
	R.rental_id,
    C.customer_id
    R.rental_date,
    count(R.rental_date),
	CUME_DIST() OVER (ORDER BY count(P.amount) ASC) AS cumulative_rentalcount
FROM rental R
JOIN customer C USING(customer_id)
GROUP BY C.customer_id;

-- 선생님 문제풀이
-- 자동으로 오름차순된 rental date를 기준으로 대여횟수 
SELECT
	rental_id, customer_id, rental_date,
    COUNT(*) OVER (PARTITION BY customer_id ORDER BY rental_date
					ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
                    AS cumulative_amount
FROM rental;

#payment 테이블 에서 각 고객별로 결제 일자에따른(order by) 누적 결제(count over) 금액을 출력해주세요 / 고객 id,결제id, 결제날짜, 결제 금액, 누적결제 금액 
-- 셀프문제풀이
SELECT
	customer_id, 
    payment_id, 
    payment_date, 
    amount,
    COUNT(*) OVER (partition by customer_id ORDER BY amount
					ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
                    AS cumulative_amount
    
FROM payment
GROUP BY customer_id;

-- 선생님문제풀이
SELECT
	payment_id, customer_id, payment_date, amount,
    SUM(amount) OVER (PARTITION BY customer_id ORDER BY payment_date)
FROM payment;

-- 정석풀이
SELECT
	payment_id, customer_id, payment_date, amount,
    SUM(amount) OVER (PARTITION BY customer_id ORDER BY payment_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
						AS cumulative_amount
FROM payment;


#rental테이블에서 각 직원들의 대여 날짜에 따른 대여 횟수와 각 직원별 누적 대여횟수를 출력해주세요 
#대여id, 직원id, 대여날짜, 대여횟수, 누적대여횟수 
-- 셀프문제풀이
SELECT
	rental_id, staff_id, count(rental_date) as rental_date, 
    count(rental_date) OVER (PARTITION BY staff_id ORDER BY rental_date
						ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
						AS cumulative_staff_rental
FROM rental;

-- 선생님문제풀이
SELECT
	rental_id, staff_id, rental_date,    #날짜 -> 시간의 영향을 받으면안됨 - 날짜만 추출 / rental_date를 그냥 쓰면 안됨 date함수로 발라내야
    COUNT(*) OVER (PARTITION BY staff_id, DATE(rental_date)) AS rental_count,
    COUNT(*) OVER (PARTITION BY staff_id)
FROM rental;

-- 누적 데이터 구하기
SELECT
	rental_id, staff_id, rental_date,    #날짜 -> 시간의 영향을 받으면안됨 - 날짜만 추출 / rental_date를 그냥 쓰면 안됨 date함수로 발라내야
    COUNT(*) OVER (PARTITION BY staff_id, DATE(rental_date)) AS rental_count,
    COUNT(*) OVER (PARTITION BY staff_id) AS cumulative_count
FROM rental;

