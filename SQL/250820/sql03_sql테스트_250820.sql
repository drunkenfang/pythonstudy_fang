#1. category테이블에서 Comedy,Sports, Family category_id와 카테고리명을 출력해주세요 
SELECT * FROM category;
-- 셀프문제풀이
SELECT category_id, name FROM category
WHERE Comedy, Sports, Family
GROUP BY name;

-- 선생님문제풀이 : 논리연산자 출제 
-- 1. category테이블의 필드별 조건 확인 
SELECT 
	category_id,
    name
FROM category;

-- 2. 세부조건 답1) or 연산자
SELECT 
	category_id,
    name
FROM category
WHERE
	name = "Comedy" OR
	name = "Sports" OR
	name = "Family";
    
-- 답1) where in  
SELECT 
	category_id, name
FROM category
WHERE
	name in ("Comedy", "Sports", "Family");
    

-- 예제2. film_category테이블에서 카테고리 ID별 영화 갯수 확인 및 출력 
-- 셀프문제풀이
SELECT 
    category_id, count(category_id) as count
FROM film_category
GROUP BY category_id;

-- 선생님문제풀이
-- ~별 -> group by 수세기 -> count(*) 전체연산 
SELECT category_id, count(*)
from film_category
group by category_id;

-- 예제3. 카테고리가 Comedy인 영화갯수 확인 및 출력(*join)으로 작성
select * from category;
select * from film_category;

-- 셀프문제풀이=>문자열 틀림..
SELECT C.name, C.count(name) AS count
FROM category AS C
JOIN film_category FC ON FC.category_id = C.category_id
WHERE C.name = Comedy;

-- 셀프문제풀이2
SELECT C.name, C.count(name) AS count
FROM category AS C
JOIN film_category FC ON FC.category_id = C.category_id
WHERE C.name = "Comedy";

-- 선생님문제풀이 
-- 1.카테고리 테이블 C라 명명, 데이터 다 찾아오기 
SELECT
	*
FROM category C;
    
-- 2.category_id를 기준으로 같이 join, 이에 대한 것 중 Comedy기준 
SELECT
	count(*)
FROM category C
JOIN film_category F USING(category_id)
WHERE C.name = "Comedy";



-- 예제4. 카테고리가 Comedy인 영화갯수 확인 및 출력(subquery)로 작성 
SELECT
	count(*)
FROM category C
JOIN film_category F USING(category_id)
WHERE C.name = "Comedy";


#문제9 address테이블에는 address_id가 있지만 customer테이블에는 없는 데이터 갯수 출력 (innerjoin//right join)
use sakila;
select * from address; #테이블확인
select * from customer; 
select count(*) from address; #address테이블의 값갯수 
select * from customer;  #서로 다른 테이블의 연결고리 확인 address_id

#innerjoin방식 연산 - 구문끼리의 연산 
SELECT 
	count(A.address_id)
FROM address A
JOIN customer C using(address_id); #customer테이블과 join되는 adress테이블의 address_id 필드값의 갯수

SELECT COUNT(*) FROM address; #이거 자체가 피 연산자  ex) 사칙연산식 1(피연산자) +(연산자) 2 = 3 -> 구문끼리 연산 가능 

SELECT
	(SELECT COUNT(*) FROM address) -
	(SELECT 
		count(A.address_id)
	FROM address A
	JOIN customer C using(address_id)) AS no_customer_address; # address없는 고객의 수로 필드명 변경 no_customer_address
    
    
#rightjoin
SELECT count(*) AS no_costomer_address #AS no_costomer_address : 필드값 변경
FROM customer C 
RIGHT OUTER JOIN address A
ON A.address_id = C.address_id
WHERE customer_id IS NULL; #서로다른 두개의 테이블 붙이는데 null값을 카운트값으로 계수 

-- 문제10. 캐나다 고객에게 이메일 마케팅 캠페인을 진행하고자 합니다. 
-- 캐나다 고객의 이름과 이메일주소 리스트를 출력해주세요 

select * from customer; #customer_id/store_id/address_id/first,last_name/
select * from country; #country_id
select * from city; #country_id/ city_id
select * from store; #store_id/address_id/
select * from address; #ciry_id, address/id 
-- country + city + address + customer
-- customer + address + city + country -> 선생님이 채택한 순서 

-- 셀프문제풀이
SELECT first_name, last_name, email FROM customer;

-- 선생님 문제풀이
-- 1. 이름+이메일값 먼저 필요 
SELECT
	country_id
	first_name,
    last_name,
    email
FROM customer CU
-- 2. 단서 : customer => address_id
-- address => address_id & city_id
-- ciry => city_id & country_id
-- country => country_id
-- 앞자리 대부분 C로 시작하니 두글자로 as
JOIN address AD using(address_id)
JOIN city CI using(city_id)
JOIN country CO using(country_id)
WHERE CO.country = "Canada";    


-- 문제11 신혼부부 타겟고객 매출 저조 가족영화 홍보대상. 가족 영화로 분류된 모든 영화 리스트 출력 
select * from category; #name -> 장르 family/ category_id : 8 
select * from film_category ;#category_id, film_id
select * from film; #film_id, #title,

-- 셀프 문제풀이
SELECT 
	C.name,
	F.title 
FROM film F
JOIN film_category FC using(film_id)
JOIN category C using(category_id)
WHERE C.name = "Comedy";


-- 선생님 문제풀이
SELECT F.TITLE
FROM film F
JOIN film_category FC USING(film_id)
JOIN category CA USING(category_id)
WHERE CA.name = "Family";


-- 문제12 가장 자주 대여하는 영화 리스트를 참고로 보고싶습니다. 
-- 가장 자주 대여하는 영화 순으로 100개만 뽑아주세요 
-- 영화 제목과 렌탈횟수!!
-- 셀프문제풀이
select * from film; #film_id, #title,
select * from film_text; #film_id, title 
select * from rental; #customer_id, rental_id 별 갯수 

 SELECT
	F.title,;
    
-- 선생님 문제풀이
-- 영화제목과 렌탈횟수-> 다른 테이블에서 찾아오기 
-- film-> title//film_id 
-- inventory -> film, inventory_id
-- rental=> inventory_id 
-- 질문 rental -> inventory_id ???? 왜 inventory id 가 렌탈횟수????-과거에 메인본사 매입후 뿌려주던 배경이 합쳐짐 
-- 매장마다 보유 갯수가 달라서 inventory id로 제어 / 해당타이틀 여러가지 갖고 있을수도 -> inventory_id : 매장 id 

SELECT F.title, count(*) AS Rentals #title필드의 갯수를 별도의 컬럼으로 보여줌 
FROM film F
JOIN inventory I USING(film_id)
JOIN rental R USING(inventory_id)
-- 중복되어지는 값 없이 전체 영화당 카운트 갯수를 세어야 명확하게 값이 나옴 -> film_id가 그룹화
group by F.film_id #이부분 이해안됨
order by Rentals DESC
LIMIT 100;

# 문제13. 각 스토어별로 매출을 확인하고 싶습니다. 관련 데이터를 출력해주세요. 
-- 관련 데이터는 다음과 같습니다. 
-- 도시, 국가 // store id // 스토어별 총 매출 
-- 셀프문제풀이
select * from payment; -- *횟수 payment_id/staff_id 
select * from rental;--  rental_id/staff_id
select * from store; -- store id
select * from customer; -- store id, address_id 
select * from adress; -- city_id, address_id
select * from city; -- city_id, country_id  

-- 셀프문제풀이
-- payment테이블 -> 매출 건수 자체는 payment id/ 고객식별은 customer id/ 건당매출 amount -> 지역과 직결 -> staff
select * from staff; -- staff_id & store_id있음 
select * from store; -- store_id & address_id -> address = 주소정보 
select * from address;  -- address_id& city_id 
select * from city; -- city_id, country_id  
select * from country; -- country_id  
-- 기준 store_id

-- using 구문 
SELECT
	CONCAT(CI.city, ", ", CO.country) AS "Store", -- 복수의 문자열 concat으로 연결 
    STO.store_id AS Store_ID,
	SUM(P.amount) AS Total_sales
FROM payment P
JOIN staff STA USING(staff_id) #STA로 테이블 명명 협업에서는 ON더 많이쓰니 주의 
JOIN store STO USING(store_id) #기준이 store -> group by
JOIN address A ON A.address_id = STO.address_id 
JOIN city CI USING(city_id) 
JOIN country CO USING(country_id) 
GROUP BY STO.store_id;

-- on구문화
SELECT
	CONCAT(CI.city, ", ", CO.country) AS "Store", -- 복수의 문자열 concat으로 연결 "," 문자열  사이 구분자
    STO.store_id AS Store_ID,
	SUM(P.amount) AS Total_sales
FROM payment P
JOIN staff STA ON STA.staff_id = P.staff_id #STA로 테이블 명명 협업에서는 ON더 많이쓰니 주의 
JOIN store STO ON STO.store_id = STA.store_id #기준이 store -> group by
JOIN address A ON A.address_id = STO.address_id 
JOIN city CI ON CI.city_id = A.city_id 
JOIN country CO ON CO.country_id = CI.country_id
GROUP BY STO.store_id;


-- 문제14 가장 렌탈 비용을 많이 지불한 상위 10명의 vip고객에게 선물을 배송하고자 합니다. 
-- 해당 vip고객들의 주소와 이메일 그리고 각 고객별 총지불 비용을 출력해주세요 
-- 셀프문제풀이
-- customer테이블 필드/ having 렌탈비용 기준 연산자 10% / 비용amount sum / group by customer

select *
from customer; -- customer_id, first_name, last_name, email


select *
from payment; -- --customer_id, amount

-- 셀프문제풀이
select 
	CONCAT(C.first_name, " " , C.last_name) AS customer_name,
    C.email AS email,
    sum(P.amount) AS customer_sales
from customer C  
JOIN  ;

-- 선생님문제풀이
-- 비용 -> payment + 고객기준 합계 
SELECT
	C.first_name, C.last_name,
    A.address, C.email,
	SUM(P.amount) AS total_amount
FROM payment P
JOIN customer C using(customer_id)
JOIN address A using(address_id)
GROUP BY P.customer_id
ORDER BY total_amount DESC
LIMIT 10; -- 상위 10인 내림차순으로 

-- 문제15. actor테이블의 배우 이름을 first_name과 last_name의 조합으로 출력해주세요 
-- 단, 소문자로 출력해주세요
-- Actor_Name이라는 필드명으로 출력 
-- 셀프문제풀이
SELECT 
	A.first_name, A. last_name AS Actor_Name
 from actor A
 WHERE LOWER(Actor_name);
 
 -- 선생님문제풀이1
SELECT
	LOWER(concat(first_name , " " , last_name)) Actor_Name -- firstname+lastname조합
FROM actor; 

 -- 선생님문제풀이2
 SELECT
--   UPPER(LEFT(first_name, 1)): first_name의 첫번째만 대문자
-- LOWER(SUBSTRING(first_name,2)) : 첫번째 문자열의 인자값에서 두번째부터 끝까지 싹다 소문자 
	CONCAT(
    UPPER(LEFT(first_name, 1)), 
    LOWER(SUBSTRING(first_name,2)),
    "",
    UPPER(LEFT(last_name, 1)),
    LOWER(SUBSTRING(last_name, 2))
    ) AS Actor_Name
FROM actor;


-- 문제16. 언어가 영어인 영화 중 영화타이틀이 K와 Q로 시작하는 영화의 타이틀만 출력!!!
-- 그리고 서브쿼리로 가져오세요!!
-- WHERE절 밑에 또다른 구문 연결 

select * from film; -- title, language_id
select * from language; -- language_id, name

-- 선생님문제풀이
SELECT title
FROM film
WHERE language_id IN(  -- WHERE language_id IN : language가 english인 경우만 
	SELECT language_id FROM language
    WHERE name = "English"
) AND (title LIKE "K%" OR TITLE LIKE "Q%"); #TITLE LIKE "0%" 타이틀 필드값이 Q로 시작된다(%연산자)

-- 문제17. Alone Trip에 나오는 배우 이름을 모두 출력하세요.
-- 단, 배우이름은 actor_name이라는 필드명으로 출력해주세요. 
-- 서브쿼리를 사용해주세요
-- 셀프문제풀이
-- title = alone -> where 배우이름 concat

select * from actor; -- actorid, first_name, last, name
select * from film_actor; -- actorid, filmid
select * from film_text; -- film_id title
select * from film; -- filmid title language_id


SELECT * FROM film
WHERE language_id IN(  -- WHERE language_id IN : language가 english인 경우만 
	SELECT language_id FROM language
    WHERE name = "English";
 
-- 선생님문제풀이
SELECT
	CONCAT(first_name, " " , last_name) AS actor_name
FROM actor
WHERE actor_id IN (
	SELECT actor_id FROM film_actor WHERE film_id IN(
		SELECT film_id FROM film WHERE title = "Alone Trip")); 

-- 문제 18. 2005년 8월에 각 스태프 멤버가 올린 매출을 출력해주세요
-- 스태프 멤버 필드명은 Staff_Member로, 
-- 매출 필드명은 Total_Amount로 출력해주세요  
-- 셀프문제풀이
select * from payment; -- payment_date / staff_id -> staff id 조건별로 sum  
select * from staff; -- staff_id, firstname, lastname

select staff_id Staff_Member , sum(amount) AS Total_Amount
FROM payment WHERE staff_id IN(
	SELECT staff_id FROM staff)
GROUP BY staff_id;


-- 선생님문제풀이
SELECT
	CONCAT(S.first_name, " ", last_name) Staff_Member,
    SUM(P.amount) Total_Amount
FROM STAFF S
JOIN payment P USING(staff_id)
WHERE payment_date LIKE "2005-08%"  #2005년 8월 까지만이라는 조건
GROUP BY P.staff_id;

-- 선생님문제풀이2
SELECT
	CONCAT(S.first_name, " ", last_name) Staff_Member,
    SUM(P.amount) Total_Amount
FROM STAFF S
JOIN payment P USING(staff_id)
WHERE 
	EXTRACT(YEAR FROM payment_date) = 2005 AND 
    EXTRACT(MONTH FROM payment_date) = 8
GROUP BY P.staff_id;


-- 선생님문제풀이3
SELECT
	CONCAT(S.first_name, " ", last_name) Staff_Member,
    SUM(P.amount) Total_Amount
FROM STAFF S
JOIN payment P USING(staff_id)
WHERE 
	YEAR(payment_date) = 2005 AND 
    MONTH(payment_date) = 8
GROUP BY P.staff_id;



-- 문제20. 각 카테고리의 평균영화 러닝타임이 전체평균 러닝타임보다 큰 카테고리들의 카테고리명과 
-- 해당 카테고리의 평균 러닝타임을 출력하세요 

-- 셀프문제풀이
select * from category; -- category_id
select * from film; -- title, length, film_id
select * from film_category; -- category_id, film_id 

select 
	length AS runningtime, 
from film;

-- 선생님문제풀이 
-- join으로 테이블 묶기 
SELECT
	C.name,
	AVG(F.length) film_length
FROM film F
JOIN film_category FC USING(film_id)
JOIN category C USING(category_id)
GROUP BY C.name  -- C.name기준 그룹화했기 때문에 그냥 구하면 오류남  / 구하려는 값에 집계함수 쓰면 조건에 having절만 가능! 
HAVING AVG(F.length) > (
	SELECT AVG(length) FROM film 
);


-- 문제21. 각 카테고리별 평균 영화 대여 시간과 해당 카테고리명을 출력하세요
-- 단 영화대여시간 -> 영화대여 및 반납시간의 차이, hour를 단위로 사용하세요 

SELECT * FROM category; -- category
SELECT * FROM inventory; inventory id 
SELECT * FROM rental; -- returndate-rentaldate, rentalid, inventoryid

SELECT
	C.name,
	AVG(F.length) film_length
FROM categroy C
JOIN film_category FC USING(film_id)
JOIN category C USING(category_id)
GROUP BY C.name 
HAVING AVG(F.length) > (
	SELECT AVG(length) FROM film 
    
-- 선생님 문제풀이
-- 대여시간 rental-inventory_id
-- inventory : inventory_id & film_id
-- film_category : film_id & category_id
-- category : category_id
SELECT
	C.name,
    AVG(TIMESTAMPDIFF(HOUR, R.rental_date, R.return_date)) AS diff_time
FROM rental R
JOIN inventory I USING(inventory_id)
JOIN film_category F USING(film_id)
JOIN category C USING(category_id)
GROUP BY C.name;

-- 문제22. 새로운임원이 부임했습니다. 총 매출액 상위 5개 장르(*카테고리)의 매출액을 수시로 확인하고자 합니다. 
-- 각 장르별 총 매출액(Total Sales) 각 장르 이름(Genre)으로 해당 데이터를 수시로 확인할 수 있는 view를 생성해주세요. 
-- VIEW의 이름은 top5_genres로 만들어 주시고, 총 매출액 상위 5개 장르의 매출액이 출력될 수 있도록 해주세요 

-- 셀프문제풀이
-- view로 가상 테이블 / top5_genres limit
-- 카테고리로 group by
-- 총매출액 sum 
-- 총 매출액 상위 5개 장르의 매출액

SELECT * FROM payment; -- payment_id amount customer id, rental id
SELECT * FROM film; -- category_id
SELECT * FROM rental;--  customer_id, rental_id
SELECT * FROM category; -- category_id, name


SELECT
	sum(P.amount)
	
FROM payment P
JOIN rental R using(renatl_id)
JOIN category;


-- 선생님 문제풀이1
-- payment 테이블이 기준 - 
#동일한 이름의 view가 있으면 대체해라 일반 create view구문보다 오류가 없음 
CREATE OR REPLACE VIEW top5_genres AS 
	SELECT
		C.name AS Genre,
		SUM(P.amount) AS Total sales
	FROM payment P #rental_id
    JOIN rental R USING(rental_id) #inventory_id
    JOIN inventory I USING(inventory_id) #film_id
    JOIN film_category F USING(film_id) #category_id 
    JOIN category C USING(category_id)#category_id
    GROUP BY C.name #카테고리 이름을 기준으로 요소가 필요 
    ORDER BY sum(P.amount) DESC #내림차순 
    LIMIT 5;
    
-- 선생님 공유 코드
CREATE OR REPLACE VIEW top5_genres AS
	SELECT
		C.name AS Genre,
		SUM(P.amount) AS Total_Sales
	FROM payment P # rental_id
    JOIN rental R USING(rental_id) # inventory_id
    JOIN inventory I USING(inventory_id) # film_id
    JOIN film_category F USING(film_id) # category_id
    JOIN category C USING(category_id)
    GROUP BY C.name
    ORDER BY SUM(P.amount) DESC
    LIMIT 5;
    
    
    SELECT * FROM top5_genres;
    
DROP VIEW top5_genres; #만든 임시테이블 삭제


-- 문제23. 2005년 5월에 가장 많이 대여된 영화 3개를 찾아주세요. 영화 제목과 대여횟수를 출력 하면 됩니다. 
-- 셀프문제풀이
select * from rental; -- rentalid inventoryid rentaldate
select * from inventory; -- filmid, inbentoryid
select * from film;  -- filmid title , rentalrate, rentalduration

SELECT
	title, 
    count(rental_id)
FROM film F
JOIN inventory I USING(film_id)
JOIN rental R USING(inventory_id) 
GROUP BY film #필드값이 아님 
HAVING
	YEAR(payment_date) = 2005 AND #어느테이블 출처인지 적지 않음 
    MONTH(payment_date) = 5	
ORDER BY DESC LIMIT 3;


-- 선생님문제풀이 
SELECT
	COUNT(*) AS rental_count
FROM rental R #렌탈테이블 기준으로 먼저 합침 
JOIN inventory I USING(inventory_id)
JOIN film F USING(film_id)
WHERE
	MONTH(R.rental_date) = 5 AND 
	YEAR(R.rental_date) = 2005
GROUP BY F.film_id
ORDER BY rental_count DESC
LIMIT 3;
	
-- 문제24. 대여된 적이 없는 영화를 찾으세요
-- 셀프문제풀이
select
	title
from film #film-film_id/title , rental / rental_id, inventory_id, /inventory_id,filmid
JOIN inventory I USING(film_id)
JOIN rental R USING(inventory_id);
GROUP BY rental
WHERE TIMESTAMPDIFF(R.last_update-R.rental_update = 0);

-- 선생님문제풀이 
-- 한번도 언급이 된 적 없음 ->     
-- rental-> inventory_id 
-- inventory -> inventory_id & film_id 
-- film -> film_id    
-- 1. 영화 타이틀 먼저 찾기 
SELECT
	title
FROM film;

-- 2. 조건 붙이기 -> rental에서 한번도 언급되지 않은 + 연결하기 위해 intventory활용 조인 
SELECT
	title
FROM film
 #where절의 in은 우항 요소가 값이 '참'이면 가져옴. 즉 반대 -> NOT in 부합된적이 없음
WHERE film_id NOT IN (
	SELECT film_id FROM inventory I
	JOIN rental R USING(inventory_id)
);


-- 문제25. 각 고객의 총 지출 금액의 평균보다 총 지출 금액이 더 큰 고객리스트를 
-- 찾으세요. 그들의 이름과 그들이 지출한 총 금액을 보여주세요 
-- 셀프문제풀이 
-- 값  : 고객리스트 지출금액 > 고객리스트 '평균 지출금액' -> 이들의 이름(컬럼) 총액(sum) 

SELECT * FROM payment; #P. amount, p. customer_id -> 이거별로 sum의 avg
SELECT * FROM customer; #C.custormer_id 

-- 셀프문제풀이
SELECT 
	concat(first_name, " " ,  last_name) AS vip,
    sum(p.amount) AS sales
FROM customer C USING(customer_id)
JOIN payment P 
GROUP BY C.customer_id
HAVING sum(p.amount)> AVG(sum(p.amount)); 

-- 선생님 문제풀이
-- 문제를 쪼개서 살펴보기 
-- 1. 고객 총 지출금액의 평균 구하기  
-- 지출금액 amount/ 총 sum/ 고객 기준 payment테이블의 customer_id->그룹화


SELECT
	C.first_name, C.last_name,
    SUM(P.amount) #집계함수 ->where X  group밑에 having절 문법
FROM payment P
JOIN customer C USING(customer_id)
GROUP BY C.customer_id #고객당 
HAVING sum(P.amount) > ( -- Having절 구문 -> vip를 찾는 조건식 
-- 전체 총 고객에 대한 평균금액 -> vip를 찾아야함 payment테이블 
	SELECT
		AVG(sum_amount)
	-- 이값의 평균 필요함 상위 구문에서 구함 
	FROM(
		SELECT SUM(amount) AS sum_amount
		FROM payment
		GROUP BY customer_id
	) AS sub_query
);


-- 문제26. 가장 많은 결제건을 처리한 직원 count횟수 이 누구인지 찾아주세요 
select * from payment; #staff_id -> 가장많은 payment건수 처리 
select * from staff; #staff_id 

-- 셀프문제풀이
SELECT
	staff_id, S. first_name, S. last_name,
	count(payment_id)
FROM payment P
JOIN staff S USING(staff_id)
GROUP BY P.staff_id
ORDER BY count(P.payment_id) DESC LIMIT 1;


-- 선생님문제풀이
SELECT
	S.staff_id, S. first_name, S. last_name,
    COUNT(*) AS count_many
FROM staff S
JOIN payment P USING(staff_id)
GROUP BY S.staff_id
ORDER BY COUNT(*) DESC
LIMIT 1;


-- 문제27. "액션"카테고리에서 높은 영화 영상 등급을 받은 순으로, 상위 5개의 영화를 보여주세요 
-- *높은 영화 영상 등급 수능로으ㅢ 정렬은 order by DESC기준 
-- 셀프문제풀이-> film_category를 못찾음.. 인근에 보통 유사한 테이블 있으니 위아래를 보자 
SELECT
	F.title, F.rating	
FROM film F #film_id
JOIN 
ORDER BY F.rating DESC
LIMIT 5;

SELECT
	*
FROM inventory; #inventort, film_id 

-- 선생님 문제풀이 -> 이렇게 구하면 최고 내림차순 순서인 R등급이 안구해짐 
-- 이 문제에서 구하는 rating은 테이블 조회시 enum타입 -> 특정 문자열에 숫자값 줌 
SELECT
	F.title, F.rating	
FROM film F #film_id
JOIN film_category FC USING(film_id)
JOIN category C USING(category_id)
WHERE C.name = "Action"
ORDER BY rating DESC
LIMIT 5;

SELECT
	DISTINCT rating
FROM film;#중복값이 없게끔 찾아옴 


DESC film;
DESC rental;

-- 문제28. 영상등급을 기준으로, 영화별 대여 기간의 평균을 찾아주세요 
-- 선생님문제풀이 1. 등급구조 먼저 파악 & 영화 대여기간에 해당하는 필드명 및 필드값 확인 
SELECT rating, AVG(rental_duration) 
FROM film
GROUP BY rating;



-- 문제29. 매장 ID별 총 매출을 보여주는 View를 생성 -> 
-- 셀프문제풀이

DESC store; #store_id, address_id 
DESC staff; #staff_id address_id
DESC address; #address_id
DESC payment; #staff_id

SELECT
	ST.store_id, sum(P.amount) 
FROM payment P
JOIN staff S USING (staff_id)
JOIN store ST USING(address_id);

CREATE OR REPLACE VIEW store_sales AS
	SELECT 
		S.store_id,
		SUM(P.amount)
	FROM store S
	JOIN staff P USING(store_id)
	JOIN payment P USING(staff_id)
	GROUP BY S store_id;
    
-- 문제30. 가장 많은 고객이 있는 상위 5개 국가를 보여주세요. 
-- 셀프문제풀이 
-- 상위 5개 국가 - 고객 매칭 - id / desc


DESC city; #city, country
DESC country;
DESC address; -- address_id
DESC customer; -- customer_id


-- 선생님문제풀이
SELECT
	CO.country,
    count(*) customer_count
FROM country CO
JOIN city CI USING(country_id)
JOIN address USING(city_id)
JOIN customer C USING(address_id)
GROUP BY CO.country
order by customer_count DESC
LIMIT 5;
