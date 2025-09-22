use sakila;
#문제풀이-8월 27일 미션 
-- Sakila DB를 참고해서, 가장 많은 영화를 대여한 고객
-- (*단,  가장 많은 영화의 기준 -> 동일한 영화를 반복해서 대여한 경우의 수는 제외, 
-- 오직 서로 다른 영화를 대여했다는 기준으로만) 을 찾아내고, 해당 고객이 대여한 영화 갯수를 찾아주세요. 
-- 또한 해당 고객이 대여한 영화가 가장 많이 속한 카테고리(횟수 가운데서 카테고리)
-- (*단, 이때에는 동일한 영화를 반복해서 대여한 경우의 수도 포함)도 찾아주세요

-- 1.선생님 문제풀이
-- 고객기준 결과값 - 가장많이 빌려본 고객 -> 카테고리 
-- 순수 고객 리스트 customer id 별 고객이름 출력 -> 구문 길어지면 가독성 저하됨 
SELECT
	C.customer_id,
    CONCAT(C.first_name, ",", C.last_name) customer_name
FROM customer C;

-- 조건 추가 -> 고객당 대여 횟수 
-- rental table의 inventory_id(지점 + 재고 정보)inventory_id를 단서로
-- 테이블 여러개 join -> 한 고객의 여러번 렌탈하면 하나의 customer id가 여러번 나오기 시작 
SELECT
	C.customer_id,
    CONCAT(C.first_name, ",", C.last_name) customer_name, -- inventory테이블의 film_id중복값 제거      
--     COUNT(*)
	COUNT(DISTINCT I.film_id) as unique_films_rented -- DISTINCT 중복값 하나로 줄이기/1개의 작품을 여러번 렌탈하면 줄임 
FROM customer C
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
GROUP BY C.customer_id;  #동일한 형태에 동일한 값이 있음 1사람으로 인식 


-- unique films rented 에서 가장 많은 영화대여한 고객 1인 찾기
-- 임시 메모리 공간에 with절 씀 
WITH CustomerUniqueFilms AS (  -- <-가상테이블 내에 테이블값 넣기)
	SELECT
	C.customer_id,
    CONCAT(C.first_name, ",", C.last_name) customer_name, -- inventory테이블의 film_id중복값 제거      
--     COUNT(*)
	COUNT(DISTINCT I.film_id) as unique_films_rented -- DISTINCT 중복값 하나로 줄이기/1개의 작품을 여러번 렌탈하면 줄임 
	FROM customer C
	JOIN rental R USING(customer_id)
	JOIN inventory I USING(inventory_id)
	GROUP BY C.customer_id    -- 동일한 형태에 동일한 값이 있음 1사람으로 인식
), 
MaxUniqueFilms AS (  -- 위에서 작업한 테이블 기준으로 가장 많은 값 찾아오기/ 중첩 위드절 
	SELECT MAX(unique_films_rented) AS max_unique_films
    FROM CustomerUniqueFilms
)
SELECT 
	CUF.customer_id,
    CUF.customer_name,
    CUF.unique_films_rented
    (
		SELECT GROUP_CONCAT(name ORDER BY name) -- ROW데이터 한에서 A-Z순서로
        FROM (
			SELECT CAT.name 
            FROM category CAT
            JOIN film_category FC USING(category_id)
            JOIN inventory INV USING(film_id)
            JOIN rental REN USING(inventory_id)
            WHERE REN.customer_id = CUF.customer_id
            GROUP BY CAT.name
        ) AS inner_cat
    )
FROM CustomerUniqueFilms AS CUF;


-- 각각의 카테고리에 맞는 카운트 찾아내기
WITH CustomerUniqueFilms AS (  -- <-가상테이블 내에 테이블값 넣기)
	SELECT
	C.customer_id,
    CONCAT(C.first_name, ",", C.last_name) customer_name, -- inventory테이블의 film_id중복값 제거      
--     COUNT(*)
	COUNT(DISTINCT I.film_id) as unique_films_rented -- DISTINCT 중복값 하나로 줄이기/1개의 작품을 여러번 렌탈하면 줄임 
	FROM customer C
	JOIN rental R USING(customer_id)
	JOIN inventory I USING(inventory_id)
	GROUP BY C.customer_id    -- 동일한 형태에 동일한 값이 있음 1사람으로 인식
), 
MaxUniqueFilms AS (  -- 위에서 작업한 테이블 기준으로 가장 많은 값 찾아오기/ 중첩 위드절 
	SELECT MAX(unique_films_rented) AS max_unique_films
    FROM CustomerUniqueFilms
)
SELECT 
	CUF.customer_id,
    CUF.customer_name,
    CUF.unique_films_rented,
    (
		-- ROW데이터 한에서 A-Z순서로
		SELECT GROUP_CONCAT(name ORDER BY name) 
        FROM (
			SELECT CAT.name, COUNT(*) AS category_count
            FROM category CAT
            JOIN film_category FC USING(category_id)
            JOIN inventory INV USING(film_id)
            JOIN rental REN USING(inventory_id)
            WHERE REN.customer_id = CUF.customer_id
            GROUP BY CAT.name
        ) AS inner_cat
        WHERE category_count = (
			SELECT MAX(category_count2)
            FROM (
				SELECT COUNT(*) AS category_count2
				FROM category CAT2
				JOIN film_category FC2 USING(category_id)
				JOIN inventory INV2 USING(film_id)
				JOIN rental REN2 USING(inventory_id)
				WHERE REN2.customer_id = CUF.customer_id
				GROUP BY CAT2.name
            ) AS subquery_cat
        )
    )
FROM CustomerUniqueFilms AS CUF
JOIN MaxUniqueFilms MUF ON CUF.unique_films_rented = MUF.max_unique_films;



