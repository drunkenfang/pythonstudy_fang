-- 윈도우 함수 
SELECT
	title,
    length
FROM film
LIMIT 1;

-- 정렬 : order by
SELECT
	title,
    length
FROM film
ORDER BY length DESC;

-- 윈도우함수의 특징 : 출력하고자하는 공간에 직접 구문을 때려씀-> 뭔소리지???
-- RANK함수 - over절 > 공동1등이 있어도 2등이 아니라 1등이 10명이면 11등으로 다음 순위 건너띔(수능 % 석차 같은 개념)
SELECT
	title,
    length,
    RANK() OVER (ORDER BY length DESC) AS ranking
FROM film
ORDER BY length DESC;

-- dense_rank 동일한값이 뭉쳤을경우 다음순위 안건너띄고 '인정' -> 2등 
SELECT
	title,
    length,
    DENSE_RANK() OVER (ORDER BY length DESC) AS dense_anking
FROM film
ORDER BY length DESC;

-- row_number : 순위 상관없음, 그냥 무작위로 인덱스값 쭉 조건따라 걸기 
SELECT
	title,
    length,
    ROW_NUMBER() OVER (ORDER BY length DESC) AS row_numbers
FROM film
ORDER BY length DESC;

-- 고객에대한 customer_id출력
SELECT
	C.customer_id
FROM customer C;


-- concat함수로 문자열 합치기 
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name
FROM customer C;


-- payment테이블 합치기 customer_id기준으로 중복값 제고
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;


-- 고객별 매출 - 고객당 id와 지출내역 
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name,
    SUM(P.amount) total_amount
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;

-- rank윈도우 함수 - 지불금액 기준 -> 동순위는 건너띄기 때문에 5위가 없는 것을 확인 가능함 
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name,
    SUM(P.amount) total_amount,
    RANK() OVER (ORDER BY SUM(P.amount) DESC) ranking
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;

-- dense rank윈도우 함수 - 지불금액 기준 -> 그다음순위 인정
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name,
    SUM(P.amount) total_amount,
    DENSE_RANK() OVER (ORDER BY SUM(P.amount) DESC) dense_ranking
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;



-- row numbers 윈도우 함수 - 그냥 분류 순서대로 인덱스값 나열 
SELECT
	C.customer_id,
    CONCAT(C.first_name, " ", C.last_name) customer_name,
    SUM(P.amount) total_amount,
	row_number() OVER (ORDER BY SUM(P.amount) DESC) row_numbers
FROM customer C
JOIN payment P USING(customer_id)
GROUP BY C.customer_id;


-- rental테이블에서 찾아오기/ 고객 id별 rental date
SELECT
	customer_id,
    rental_date
FROM rental;

-- rental테이블에서 찾아오기/ 고객 id별 rental date /부분집합
-- customer id를 기준으로 rental_date집합을 잡음 
SELECT
	customer_id,
    rental_date,
    count(*) OVER (PARTITION BY customer_id) 
FROM rental;


-- 하나의 partion으로 묶은 customerdate의 기본 오름차순 - 부분 파티션  묶음 내에서 오름차순 -> 사용자가 몇번 빌려갔는가 세기 편함 
-- cumulative_rentals 누적된값
-- PARTITION BY customer_id : 부분집합 
-- ORDER BY rental_date : 정렬의 기준 오름차순
-- ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) cumulative_rentals : AND를 기준으로 좌항의 요소가 UNBOUNDED PRECEDING 파티션으로 설정된 부분집합의 첫번째 행부터 현재행까지(??)
SELECT
	customer_id,
    rental_date,
    count(*) OVER (PARTITION BY customer_id ORDER BY rental_date
					ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) cumulative_rentals
FROM rental;

-- range함수 customerid 별 렌탈 데이트 확인 
SELECT
	R.customer_id,
    R.rental_date
FROM rental R;


-- range함수 customerid 별 렌탈 데이트 + 매출 - 사용자당 얼마 지불했나 나옴 (그룹핑 X)
SELECT
	R.customer_id,
    R.rental_date,
    P.amount
FROM rental R
JOIN payment P USING(rental_id);


-- range함수 customerid 별 렌탈 데이트 + 매출 - 사용자당 얼마 지불했나 나옴 + 파티션으로 부분집합 집계함수 group by X
SELECT
	R.customer_id,
    R.rental_date,
    P.amount,
    SUM(P.amount) OVER (PARTITION BY R.customer_id) #group by와 동일한 기능)
FROM rental R
JOIN payment P USING(rental_id);


-- range함수 customerid 별 렌탈 데이트 + 매출 - 사용자당 얼마 지불했나 나옴 + 파티션으로 부분집합 집계함수 group by X + order by추가 정렬 
SELECT
	R.customer_id,
    R.rental_date,
    P.amount,
    SUM(P.amount) OVER (PARTITION BY R.customer_id ORDER BY DATE(R.rental_date)) #group by와 동일한 기능
FROM rental R
JOIN payment P USING(rental_id);

-- customer 테이블에서 고객의 총 지출 금액을 계산하고 총 지출 금액에 따라 고객의 순위를 매기세요. 
-- 출력 되어진 결과값은 고객 id, 고객 이름, 총 지출금액, 순위(rank)가 포함되도록 해주세요! 
-- 셀프문제풀이

SELECT
	
	RANK
FROM customer C;

-- 선생님 문제풀이
SELECT
    C.customer_id, #customer_id
    CONCAT(C.first_name, ",", last_name), #고객이름
    SUM(P.amount), #총지출금액
    RANK() OVER (ORDER BY SUM(P.amount) DESC) ranking
FROM customer C #테이블출처
JOIN payment P USING(customer_id) #테이블 조인 
GROUP BY C.customer_id; #cusotmer id로 그룹핑 

-- 문제2.film테이블에서 각 영화의 대여횟수를 계산하고 대여횟수에 따라 영화의 순위를 매겨주세요 
-- 만약 같은 대여 횟수가 발생했을 때에는 다음번째 순위를 건너뛰지 않고 출력해주세요.
-- 출력해야할 값은 영화제목, 대여횟수, 순위가 포함될 수 있도록 해주세요!!
-- 1.셀프문제풀이
SELECT
	title
    대여횟수 - count 
    순위 DENSE RANK
FROM film F
JOIN rental R USING();
join 
GROUP BY title


SELECT * FROM film; #title filim id

SELECT * FROM rental; #rentaldate, rentalid, inventory id 

-- 2.선생님문제풀이

SELECT
	F.title,
    COUNT(*) rental_count, #영화당 렌탈카운트 (기준은 group by)
    DENSE_RANK() OVER (ORDER BY count(*) DESC) ranking
FROM film F
JOIN inventory I USING(film_id)
JOIN rental R USING(inventory_id)
GROUP BY F.film_id; #영화제목 title대신 filmid 






