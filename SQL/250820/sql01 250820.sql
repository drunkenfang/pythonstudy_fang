USE sakila;
SHOW TABLES;

SELECT
	*
FROM actor
LIMIT 5;

/*임시 가상테이블 만들기 - 100미만인 액터 id값*/
/*그룹핑이 안되어있을때 조건절 where*/
SELECT
	first_name, 
    last_name
FROM actor 
WHERE actor_id < 100;

/*가상의 테이블 생성- as앞에 있는 actorinfo라는 이름으로 만든다 */
CREATE VIEW ActorInfo AS
SELECT
	first_name, 
    last_name
FROM actor 
WHERE actor_id < 100;

/*가상테이블확인*/
SELECT * FROM ActorInfo;

-- REPLACE : ActorInfo를 새로 수정하던지 찾아와야 하는 값을 변경해라 
CREATE OR REPLACE CREATE VIEW ActorInfo AS
SELECT
	first_name, 
    last_name
FROM actor 
WHERE actor_id < 100;

-- 가상메모리 삭제 : drop 
DROP VIEW ActorInfo;
-- 가상테이블로 저장하고자 하는 데이터 먼저 정의하고 그다음에 replace문으로 정의
CREATE OR REPLACE VIEW myview AS
SELECT * FROM customer
WHERE customer_id =1;

SELECT * FROM myview;

SELECT * FROM customer
WHERE customer_id =1;

-- UPDATE customer
-- SET first_name = "DAVID"
-- 이렇게 하면 한방에 firstname이 전부 바뀌어버림 

UPDATE customer
SET first_name = "DAVID"
WHERE customer_id = 1;

-- myview라는 데이터의 customer id가 1인 first_name을 mary로 변경 
UPDATE myview
SET first_name = "MARY"
WHERE customer_id = 1;

#ActorInfo라는 View를 만드세요 해당 VIEW는 actor테이블에서 first_name과 last_name컬럼을 포함하고 있어야 합니다 
#actor_id가 50미만인 배우만 포함해야 합니다. 
#셀프 문제풀이 
CREATE OR REPLACE VIEW myview AS
SELECT * FROM  actor
WHERE actor_id < 50;

#선생님 문제풀이 
CREATE OR REPLACE VIEW ActorInfo AS 
SELECT
	first_name,
    last_name
From actor 
WHERE actor_id < 50;

SELECT * FROM ActorINfo;

#film테이블에서 렌탈비용이 2달러보다 높은 영화에대한 view를 만들어주세요. 
#해당 view의 이름은 ExpensiveFilms이고, title, rental_rate컬럼만 포함해야 합니다. 
#self문제풀이
CREATE OR REPLACE VIEW ExpensiveFilms AS
SELECT
	title,
    rental_rate
FROM film;
WHERE rental_rate > 2;

#선생님 문제풀이 
-- rentalrate가 실수형 소수점 두자리 구조 확인 
CREATE OR REPLACE VIEW ExpensiveFilms AS
SELECT
	title, 
    rental_rate
FROM film
WHERE rental_rate > 2.00;

-- ExpensiveFilms테이블 확인 
SELECT * FROM ExpensiveFilms;

-- 테이블명 변경 
RENAME TABLE ExpensiveFilms To Expensive;
-- 변경 테이블명 확인 
SELECT * FROM Expensive;

#수업예제1)
#이미 만든 VIEW인 ActorInfo를 수정하며 actor_id가 100 미만인 배우만 포함하도록 해주세요 
CREATE OR REPLACE VIEW ActorInfo AS
SELECT
	first_name, 
    last_name
FROM actor
WHERE actor_id < 100;

-- 앞서 만든 테이블 제거 
SELECT COUNT(*) FROM ActorInfo;
DROP VIEW ActorInfo;
DROP VIEW Expensive;


-- inventory 데이터 베이스의 전체값
SELECT
	*
FROM inventory;


-- film데이터 베이스의 전체값
SELECT
	*
FROM film;

-- film_id, title 두개 필드값 찾아오기 
-- F. film_id : film테이블 의 film_id필드 / DISTINCT : 중복되지 않게 쓰겠다 
 -- F.film_id = I.film_id 공통 컬럼으로 테이블 inventory와 film조인 
-- WITH FIlmInventory : FIlmInventory라는 가상테이블 생성 
WITH FIlmInventory AS (
	SELECT DISTINCT film_id FROM inventory
)
SELECT
	F.film_id, F.title
FROM film AS F
JOIN  FIlmInventory FI ON F.film_id = FI.film_id; 

-- view의 경우에는 어떤 raw데이터(*원본)를 가지고 있는 테이블이 존재하는데, 
-- 해당 테이블에서 주로 자주사용하는 데이터와 거의 사용하지 않는 데이터가 공존하는 경우, 
-- 굳이 해당 테이블을 가져올때마다 자주 사용하는 데이터만 추출해서 가져오는 것이 비효율적인 경우 

-- WITH의 경우에는 서로 다른 복수의 테이블간 교차하는 컬럼 데이터를 기준으로 값을 
-- 찾아와야 하는 경우에 임시로 복수의 테이블 내 필요한 데이터만 가지고있는 테이블을 
-- 생성해 놓으면 복잡한 구문이 상대적으로 간소화 될 수 있고, 코드의 가독성도 좋아짐  

