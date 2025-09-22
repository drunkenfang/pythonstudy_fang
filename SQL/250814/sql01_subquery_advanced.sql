USE sakila;

SHOW TABLES; #테이블에 뭐가 있나 보기

SELECT 
	P.customer_id, P.amount, P.payment_date
#상관서브쿼리 - 위쪽에서 참조해서 가져온다 
FROM payment P #=as P와 같은 구조 as생략 
WHERE P.amount > (
	SELECT AVG(amount)
    FROM payment
    WHERE customer_id = P.customer_id
);


# 중고급 서브쿼리 시작!!!

SELECT * FROM customer
LIMIT 5;


SELECT 
	first_name 
    last_name
FROM customer
WHERE customer_id IN ( #첫번째 where절
	SELECT customer_id 
    FROM payment
    WHERE amount > (SELECT AVG(amount) FROM payment) #두번째 where절 
);


SELECT 
	first_name 
    last_name
FROM customer
WHERE customer_id IN ( #첫번째 where절 / IN : where부분이 만족되면서 IN뒷부분의 조건도 참 
	SELECT customer_id 
    FROM payment
    WHERE amount > 3 #상수값으로 대체 
);


#집계함수 -> 그룹&집계함수 = HAVING절 
SELECT
	first_name,
    last_name
FROM customer;



SELECT
	first_name,
    last_name
FROM customer #customer테이블 내에서 first lastname찾아오기 
WHERE customer_id IN( #해당 칼럼에서 연결고리 기준으로 값을 찾아오려고함
	SELECT customer_id
    FROM payment
	GROUP BY customer_id
    HAVING COUNT(*) > ( #많이 빌린 사람의 횟수 
		SELECT
			AVG(payment_count) #평균렌탈횟수보다 
        FROM (
			SELECT COUNT(*) AS payment_count 
            FROM payment
            GROUP BY customer_id
        ) AS payment_counts		
    ) #customer_id가 몇번 사용되었는가 에 대한 조건
);

#customer테이블에서 first_name, last_name 값찾아오기
SELECT
	first_name, 
    last_name
FROM customer
WHERE customer_id = (
	SELECT customer_id
    FROM (
		SELECT customer_id, COUNT(*) AS payment_count
        FROM payment
		GROUP BY customer_id
) AS payment_counts   #customer와 payment테이블의 연결고리 
ORDER BY payment_count DESC
LIMIT 1
);


#상관서브쿼리 
SELECT
	P.customer_id, 
    P.amount, 
    P.payment_date
FROM Payment P
WHERE P.amount > (
	SELECT
		AVG(amount)
    FROM payment
    WHERE customer_id = P.customer_id
);

#film테이블 에서 평균 영화길이(length)보다 긴 영화들의 
#제목을 찾아주세요!!! -> 서브쿼리를 통해서 문제 해결!!! 
#셀프 문제풀이 1. 
DESC film;

SELECT title, length from film
WHERE length > (
	SELECT
		AVG(length)
	FROM film); 
    
    
#갯수 구하기 필드값-실패      
SELECT title, length from film
WHERE length > (
	SELECT
		count(*) AVG(length)
	FROM film); 
    
    
#셀프 문제풀이 2. 
#film테이블의 구조 파악 - length, tile 
SELECT * FROM film limit 1;

#평균보다 긴값의 타이틀 구하기 
SELECT 
	title
FROM film 
WHERE length > (
	SELECT
		AVG(length) FROM film
);


#rental 테이블에서 고객별 평균 대여횟수보다 많은 대여를 한 고객들의 이름(first, last)
#셀프 문제 풀이 1
DESC rental;
DESC customer;
select count(*)customer_id from rental;

#rental& customer조인 -> rhror 
SELECT
	first_name,
	last_name,
FROM rental
WHERE ;


#선생님 문제풀이1
#테이블 구조 파악 
SHOW TABLES;
SELECT
	*
FROM customer
LIMIT 5;

#위와 밑의 selct구문 묶기 - 조인과 같은 기능 
SELECT
	first_name, last_name #최종적으로 구해야할 값 
FROM customer
WHERE customer_id IN (
	SELECT customer_id
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(*) > (
		SELECT AVG(rental_count) #집계함수 사용 고객당 
		FROM (
			SELECT count(*) AS rental_count #count함수로 몇번인지 집계, 구해야할 값 as로 정의 
			FROM rental 
			GROUP BY customer_id 
		) AS rental_counts
    ) #customer_id가 몇번 사용되었는가/조건 - 고객별 평균 대여횟수보다 많이 
);


#3번째 문제 : 가장 많은 영화를 대여한 고객의 이름(first, last)을 찾아주세요! 
#셀프문제풀이 1
#구해야할값 : first, last/ 조건 가장많은 영화를 대여한 / 조건 세부 - 영회 대여 횟수 집계함수 max
SELECT
	first_name, last_name #최종적으로 구해야할 값 
FROM customer
WHERE customer_id IN (
	SELECT customer_id
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(*) = (
		SELECT MAX(rental_count) #집계함수 사용 고객당 
		FROM (
			SELECT count(*) AS rental_count #count함수로 몇번인지 집계, 구해야할 값 as로 정의 
			FROM rental 
			GROUP BY customer_id 
		) AS rental_counts
	)
);


#선생님 문제풀이 1 - 그룹핑의 내림차순에서 제일 높은 값 1개만 찾아옴 
SELECT
	first_name,
    last_name
FROM customer
LIMIT 3;

SELECT
	first_name,
    last_name
FROM customer
WHERE customer_id = (
	SELECT customer_id 
    FROM (
    	SELECT customer_id, COUNT(*) AS rental_count
		FROM rental
		GROUP BY customer_id 
    ) AS rental_counts
    ORDER BY rental_count DESC #내림차순 정렬 
    LIMIT 1
);

#문제4. 각 고객에 대해 자신이 대여한 평균 영화 길이보다 긴 영화들의 제목을 출력 
#셀프문제풀이 1. 고객별 영화제목 출력 - 제일 긴 영화제목길이 / 조건 / 자신이 대여한 평균 영화길이보다 제일 긴 MAX

DESC rental; #cutomer_id
DESC film; # length, title, film_id
DESC customer; #customer_id 
DESC inventory; #film id 

SELECT
	title
FROM film
WHERE customer_id = (
	SELECT customer_id 
    FROM (
    	SELECT customer_id
		FROM rental
		GROUP BY customer_id
		HAVING COUNT(*) = (
		SELECT MAX(AVG(length))
    ) AS rental_counts
    ORDER BY customr_id #내림차순 정렬 
);

#선생님 문제풀이 
#1. 고객 이름 customer테이블에서 찾아오기 
SELECT
	*
FROM film
LIMIT 3; #film_id

SELECT
	* 
FROM customer
LIMIT 3; #customer_id 

SELECT
	* 
FROM inventory
LIMIT 3; #inventory_id

SELECT
	* 
FROM rental
LIMIT 3; #customer_id & inventory_id

#2. 고객 이름 customer테이블에서 찾아오기 
SELECT 
	C.first_name, C.last_name, F.title
FROM customer C #join 4개 나올거라 약어로 연결 -> as
JOIN rental R ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id 
WHERE F.length > (
	SELECT AVG(FIL.length) #필름 테이블 내의 평균값 보다 긴 영화
    FROM film FIL
    JOIN inventory INV ON INV.film_id = FIL.film_id
	JOIN rental REN ON REN.inventory_id = INV.inventory_id
    WHERE REN.customer_id = C.customer_id 
);