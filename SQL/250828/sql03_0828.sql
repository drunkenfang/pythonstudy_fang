#customer테이블과 payment테이블을 사용해서 각 도시별 총 결제 금액 순위를 출력 
#고객 ID, 도시, 총 결제 금액, 도시 순위
-- 셀프문제풀이
SELECT
	C.customer_id customer_id,
    CI.city city,
    sum(amount) SUM,
    RANK() OVER (ORDER BY city) cityrank
FROM customer C
GROUP BY CI.city;
JOIN payment P USING customer_id
JOIN store_id S USING store_id
JOIN address A USING adress_id
JOIN city CI USING city_id;


-- 선생님문제풀이
SELECT
	C.customer_id, CI.city,
    SUM(P.amount) AS total_amount,
    RANK() OVER (PARTITION BY CI.city ORDER BY SUM(P.amount) DESC) AS city_rank
FROM customer C
JOIN address A USING(address_id)
JOIN city CI USING(city_id)
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;
	



# customer테이블에서 고객별 대여 횟수에 따라 4개의 그룹으로 나눠주세요.
# 고객ID, 대여횟수, 그룹 -> 출력될 수 있도록 해주세요! 
-- 셀프문제풀이
SELECT
	C.customer_id,
    count(R.rental_date) AS rental_count,
    NTILE(4) OVER (ORDER BY count(R.rental_date)) AS cusotmer_group
FROM customer C
JOIN rental R USING(customer_id)
GROUP BY C.customer_id;


-- 선생님 문제풀이
-- 1.고객당 렌탈회수 먼저 구하기
SELECT
	C.customer_id,
    COUNT(*) AS rental_count
FROM customer C
JOIN rental R USING(customer_id)
GROUP BY C.customer_id;


-- 2.N타일 윈도우함수
SELECT
	C.customer_id,
    COUNT(*) AS rental_count,
    NTILE(4) OVER (ORDER BY COUNT(*) DESC)
FROM customer C
JOIN rental R USING(customer_id)
GROUP BY C.customer_id;



#film테이블에서 영화를 대여기간에 따라서 5개의 그룹으로 나누어 주세요. 
#영화 iD, 대여기간, 그룹 
-- 셀프문제풀이 
SELECT
	F.film_id,
    F.rental_duration AS rental_duration
    NTILE(5) OVER (ORDER BY F.rental_duration DESC)
FROM film F
GROUP BY F.film_id;

-- 선생님 문제풀이
SELECT
	film_id, rental_duration,
    NTILE(5) OVER (order by rental_duration)
FROM film;

-- payment 테이블에서 각 고객별로 지불 내역에 행 번호를 부여해주세요. 
-- 단 고객별 지불 내역의 행 번호는 payment_date가 낮은 순으로 부여해주세요. 
-- 지불 ID, 고객 ID, 지불 날짜, 지불 금액, 행번호 
-- 셀프 문제풀이
SELECT 
	P.payment_id,
    P.customer_id,
    P.payment_date,
    RANK() OVER (ORDER BY rental_duration) AS , 
	order by amount
FROM payment P;

SELECT
	payment_id, customer_id, payment_date, amount,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY payment_date) AS row_numbers #행별에 대한 번호 매기기 
FROM payment;

-- film테이블에서 각 등급별로 영화에 행 번호를 부여하세요! 
-- 영화는 대여기간에 따라 정렬될 수 있도록 해주세요. 
-- 영화ID, 등급, 대여기간, 행번호
-- 셀프문제풀이-> 문제의 조건 분석을 잘못함 
SELECT
	film_id,
    rating,
    rental_duration,
    ROW_NUMBER() OVER (PARTITION BY film_id ORDER BY rental_duration ) AS row_numbers #행별에 대한 번호 매기기 
FROM film;



SELECT
	film_id, rating, rental_duration, 
    ROW_NUMBER() OVER (partition by rating order by rental_duration) AS row_numbers
FROM film;

use sakila;
#customer테이블과 payment테이블을 사용해서 고객을 총 결제금액에 따라 10개의 그룹으로 나누고
#각 그룹 내에서 고객별 총 결제 금액에 따라 번호를 부여하세요. 
#고객 ID, 총 결제금액, 그룹, 그룹 내 행 번호 -> 출력해주세요! 
-- 셀프문제풀이 - 1630에러
SELECT
	C.customer_id,
    P.SUM(amount),
    ntile(10) OVER (order by sum (amount)) AS customer_group,
    ROW_NUMBER() OVER (partition by sum(amount) order by C.customer_id) AS groupmember_number
FROM customer C
JOIN payment P USING (customer_id)   
GROUP BY C.customer_id;

-- 선생님문제풀이
SELECT
	C.customer_id
FROM customer C;


-- 고객당 총결제금액
SELECT
	C.customer_id,
    SUM(P.amount) AS total_amount
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;


WITH CustomerPayments As(
	SELECT
		C.customer_id,
		SUM(P.amount) AS total_amount
	FROM customer C
	JOIN payment P USING(customer_id)
	GROUP BY C.customer_id
), 
CustomerGroup AS (
	SELECT
		customer_id, total_amount,
        NTILE(10) OVER (ORDER BY total_amount) AS ten
    FROM CustomerPayments
)
SELECT
	customer_id, total_amount, ten,
    ROW_NUMBER() OVER (PARTITION BY ten ORDER BY total_amount) AS row_numbers
FROM CustomerGroup;

