#rental과 inventory 테이블을 join하고, 
#film테이블에 있는 replacement_cost가 20달러 이상인 영화를 대여한 고객의 이름을 찾아주세요. 
#고객의 이름은 소문자로 출력해주세요. 

#셀프문제풀이 
#고객이름 리스트 소문자/ film테이블에서 / replacement_cost가 20달러 이상 
#rental&inventory테이블 조인 

DESC rental;
DESC inventory;

SELECT 
	
FROM customer C #join 4개 나올거라 약어로 연결 -> as
JOIN rental R ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id 
WHERE F.length > (
	SELECT AVG(FIL.length) #필름 테이블 내의 평균값 보다 긴 영화
    FROM rental REN
    JOIN inventory INV ON INV.inventory_id = REN.rental_id
    WHERE REN.customer_id = C.customer_id 
);

#선생님 문제풀이
SELECT
	C.first_name, C.last_name
FROM rental R 
JOIN customer C ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id
WHERE F.replacement_cost >= 20;


SELECT
	C.first_name, C.last_name
FROM customer C
JOIN rental R ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id
WHERE F.replacement_cost >= 20;


#선생님 문제풀이
SELECT
	CONCAT(C.first_name, " ", C.last_name)
FROM customer C
JOIN rental R ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id
WHERE F.replacement_cost >= 20;


SELECT
	DISTINCT LOWER(CONCAT(C.first_name, " ", C.last_name)) AS customer_name 
FROM customer C
JOIN rental R ON R.customer_id = C.customer_id
JOIN inventory I ON I.inventory_id = R.inventory_id
JOIN film F ON F.film_id = I.film_id
WHERE F.replacement_cost >= 20;

#film 테이블에서 rating이 "PG-13"등급인 영화들에서, 
#description의 길이가 rating이 "PG-13"등급인 영화들의 평균 description길이 보다 
#긴 영화의 제목을 찾아주세요. 
