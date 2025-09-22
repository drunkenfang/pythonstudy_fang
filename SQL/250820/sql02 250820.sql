SELECT
	title,
    rental_rate
FROM film
LIMIT 3;

-- 1달러 이상 /저렴이 ,1~3달러 / 적당하다, 3달러 이상 /비싸다 => 경우 나눌때 case when절을 씀 
-- 이상태 그대로 하면 필드명이 지저분함 AS로 바꾸기 
SELECT title, rental_rate,
CASE
	WHEN rental_rate < 1 THEN "Cheap"
	WHEN rental_rate BETWEEN 1 AND 3 THEN "Moderate"    
    ELSE "Expensive"  
END
FROM film;

SELECT title, rental_rate,
CASE
	WHEN rental_rate < 1 THEN "Cheap"
	WHEN rental_rate BETWEEN 1 AND 3 THEN "Moderate"    
    ELSE "Expensive"  
END AS PriceCategory
FROM film;


#예제 
-- WITH절을 활용해서, sakila데이터베이스의 각 등급별 영화의 평균 길이를 알아보세요.
-- 셀프문제풀이
WITH titlelength AS (
	SELECT length(*) DISTINCT title FROM film WHERE rating
);

-- 선생님 문제풀이 
select * from sakila.film;

-- 등급별 길이 - 등급이 '그룹'이 되어야 함 영화들이 하나의 카테고리 안에 집합화가 되어야 하기 때문에 
SELECT
	rating
FROM film
GROUP BY rating; -- 흩어져 있던 등급값을 하나의 기준 카테고리로 묶음 

-- 영화마다의 길이를 못쓰게 됨 - 집계함수로 가져와야 
SELECT
	rating,
    length 
FROM film
GROUP BY rating;

-- 집계함수로 그룹핑을 집계할수 있도록 
SELECT
	rating,
    AVG(length) 
FROM film
GROUP BY rating;


-- WITH절을 활용해서, sakila데이터베이스의 각 등급별 영화의 평균 길이를 알아보세요.
WITH AvgFilmLenth AS(
	SELECT
		rating,
		AVG(length) 
FROM film
GROUP BY rating
)
SELECT * FROM AvgFilmLenth;
-- 임시 데이터는 구문 시퀀스 종료 전까지만 유효함. 다른 파일에서 오픈 해봐야 실행 안됨 / 구문이 길어지면 훨씬 편함 

-- 예제
-- CASE WHEN을 사용해서 customer 테이블의 고객들을 active컬럼에 따라 
-- "1 => Active" 또는 "그렇지 않으면 => Inactive"로 분류 출력해주세요.
-- 셀프문제풀이
-- 1.customrer테이블 구조 확인
select * from customer;

-- 2.커스터머정보 + activity기준 분류 when/else문으로 출력 
SELECT customer_id, first_name, last_name,
CASE
	WHEN active = 1 THEN "Active"
    ELSE "Inactive"  
END AS activity
FROM customer
Order by activity ASC;

-- 선생님문제풀이
SELECT
	customer_id, 
    CASE
		WHEN active = 1 Then "Active"
        ELSE "Inactive"
    END AS CustomerStatus
FROM customer;

-- 예제
-- WITH를 사용해서 sakila의 film테이블에서 각 rating에 따른 
-- 평균 rental_duration을 계산해보세요.
-- 셀프 문제풀이 

WITH rating_rental_duration AS(
	SELECT
		rating,
		AVG(rental_duration) 
FROM film
GROUP BY rating
)
SELECT * FROM rating_rental_duration;

select * from film;

-- 선생님 문제풀이 
-- 가상테이블 식별을 위해서 테이블명은 대문자로 시작하는 약속 정하기 암묵적 - 카멜표기법
WITH AvgRentalDuration AS (
	SELECT
		rating, AVG(rental_duration)
	FROM film
	GROUP BY rating
)
SELECT * FROM AvgRentalDuration;

-- 예제)with사용해서 sakila의 payment테이블에서 각 고객별 총 지불액을 계산하고, 
-- 그 지불액에 따라 고객을 "Low, Medium, High"로 분류하세요 
-- Low : 0-50 / Medium : 51 - 100 / High : 100달러 초과 alter
-- 셀프 문제풀이 
SELECT * FROM payment;

WITH Customer_Grade AS(
	SELECT 
		customer_id, AVG(amount)
		CASE
			WHEN 50 > amount > 0 Then "Low"
            WHEN 100 > amount > 51 Then "Medium"
			ELSE "High"
		END AS Customer_Grade
	FROM payment)
SELECT * FROM Customer_Grade;
    

-- 선생님 문제풀이
-- payment테이블 구조 파악 -> 
-- 고객별로 타임별로 지불 정보 흩어져 있으니 고객 정보별로 group by필요 
SELECT * FROM payment;		


-- 사용자에 따라서 출력/ROUND 실수형 자료 반올림, 정수화
-- 출력만 된다고 되는게 아니라 실제로 괄호 안이 연산이니까 거기까지 함수 먹여야함 
WITH CustomPayments AS (
	SELECT
		customer_id, SUM(amount) AS total_payment -- 고객의 정보별로 결제값 sum하고 필드명 변경
	FROM payment
	GROUP BY customer_id
)
SELECT customer_id, ROUND(total_payment, 0), 
	CASE
		WHEN ROUND(total_payment, 0) BETWEEN 0 AND 50 THEN "Low"
 		WHEN ROUND(total_payment, 0) BETWEEN 51 AND 100 THEN "Medium"
        ELSE "High"
	END AS PaymentStatus
FROM CustomPayments;

-- group concat함수 예제 
-- concat동일한 테이블에서 연결 
-- group concat 타테이블 공통분모에서 하나의 행과 컬럼안에 값을 다 모아놓고 싶을때 
SELECT * FROM customer;
SELECT * FROM rental;
SELECT * FROM film;

SELECT
	C.customer_id,
    CONCAT(C.first_name, "", C.last_name) AS customer_name,
    group_concat(F.title ORDER BY F.title ASC separator "/") AS rented_movies
FROM customer C
JOIN rental R USING (customer_id)
JOIN inventory I USING (inventory_id)
JOIN film F USING (film_id)
GROUP BY C.customer_id
LIMIT 10;

-- 예제) 각 배우(actor)가 출연한 영화들의 제목을 세미콜론(;)으로 구분하여 하나의 문자열로 
-- 출력하세요. 결과에는 배우 ID, 배우이름, 출연영화 제목 리스트가 포함되도록 해주세요. 
-- 셀프문제풀이 

SELECT * FROM film_actor;
SELECT * FROM film;
SELECT * FROM actor;

SELECT
	A.actor_id,
    CONCAT(A.first_name, "", A.last_name) AS actor_name,
    group_concat(F.title ORDER BY F.title ASC separator ";") AS actors_movie
FROM actor A
JOIN film_actor FI USING (actor_id)
JOIN film F USING (film_id)
GROUP BY A.actor_id
LIMIT 10;

-- 선생님문제풀이 
SELECT * FROM film; -- film_id, title영화제목 title로 들어와있음 - primary key : film_id만 있음 => group concat
SELECT * FROM film_actor; -- film과 actor_id 모두 존재 => join
SELECT * FROM actor; -- 배우id, 이름(first,last_name) 모두 존재 - 주축테이블로 => concat으로 묶기 


SELECT 
	*
FROM actor AS A
LIMIT 5;

SELECT 
	A.actor_id,
    CONCAT(A.first_name, " ", A.last_name) AS actor_name,
    GROUP_CONCAT(F.title ORDER BY F.title ASC separator ";") AS films
FROM actor AS A
JOIN film_actor FA USING(actor_id) -- filmactor와 연결고리
JOIN film F USING(film_id)
GROUP BY A.actor_id;



	