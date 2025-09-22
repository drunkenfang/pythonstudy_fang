#오늘 윈도우함수까지 끝내면 no sql까지 나갈 예정 
USE sakila;
SHOW TABLES; #전체 데이터 테이블 조회
DESC actor; #각각 테이블 조회-필드값
SELECT * FROM actor LIMIT 1;

-- 각 고객이 어떤 영화 카테고리를 가장 자주 대여하는지 알고싶습니다. 
-- 각 고객별로 가장 많이 대여한 카테고리와 해당 카테고리 에서의 총 대여횟수, 해당 고객 이름을 조회 할 수 있는 SQL쿼리문을 작성해주세요

-- 선생님 문제풀이 

-- A고객 ; 액션, 드라마, 패밀리
-- A - 액션 : 2
-- A - 드라마 : 1
-- A - 패밀리 : 3
-- ...
-- Z
-- 1000건 렌탈 대여 건수 전체 렌탈 대여 건수 가운데-고객별 카운트 (group by)-각 고객 기준 

-- A - 액션 / 드라마 / 패밀리 중 가장 렌탈한 횟수가 많은 카테고리를 1번 더 서칭 
-- customer_id, 
-- 세부 문제풀이 

SELECT * FROM customer;
SELECT * FROM rental; #rentalid -> auto incredient 일정 규칙이라 ㄴ - > 고유한 값 inventory id 조회 
SELECT * FROM inventory;
SELECT * FROM category; 

#이상태에서는 단순 사용자 기준 렌탈 카운트 
SELECT #총 대여횟수 & 고객 이름 
	C.first_name,
    C.last_name,
    COUNT(*) 
FROM customer C #테이블 구성 살펴보기 -> 렌탈 횟수는 여러개로 바꿔야함 
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
JOIN film_category FC USING(film_id)
JOIN category CAT USING(category_id)
GROUP BY C.customer_id; #사용자 기준 

#그룹 하나더 필요, 카테고리의 사용자별 수, 기준 추가 
SELECT #총 대여횟수 & 고객 이름 + 카테고리의 이름 '필드'추가
	C.first_name,
    C.last_name,
    CAT.name,
    COUNT(*) 
FROM customer C #테이블 구성 살펴보기 -> 렌탈 횟수는 여러개로 바꿔야함 
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
JOIN film_category FC USING(film_id)
JOIN category CAT USING(category_id)
GROUP BY C.customer_id, CAT.name; #그룹은 여러개 주는것도 가능 -> 카테고리 내 '네임'피드

#사용자별로 제일 많이 빌린것 -> 조건절 Having필요 조건의 대상 count/사용자에 따른 장르별 카운트수에 따른 정렬 
SELECT #총 대여횟수 & 고객 이름 + 카테고리의 이름 '필드'추가
	C.first_name,
    C.last_name,
    CAT.name,
    COUNT(*) 
FROM customer C #테이블 구성 살펴보기 -> 렌탈 횟수는 여러개로 바꿔야함 
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
JOIN film_category FC USING(film_id)
JOIN category CAT USING(category_id)
GROUP BY C.customer_id, CAT.name
HAVING COUNT(*) = ( --  Having절 부터는 위의 구문화 전혀 다른 체계이니 집중해서 볼것 
	SELECT COUNT(*) FROM rental R2 #위에서 rental사용한 목적은 해당 고객이 실제로 카테고리별로 얼마만큼 이지만 having절은 사용자에 '대한' 건수/ 위의 구문과 다른 rental-> 다른 as값 설정 필요 새로운 구문 필요 
	JOIN inventory I2 USING(inventory_id)
	JOIN film_category FC2 USING(film_id)
    WHERE R2.customer_id = C.customer_id
    GROUP BY FC2.category_id
    ORDER BY COUNT(*) DESC
    LIMIT 1 #가장 많은 수의 값을 가지고 있는 1개 
);


-- 2006-02-14를 기준으로(rental_date) / 2006-01-15부터 2006-02-14까지(조건) 영화를 대여하지 않은 고객을 찾아주세요 
SELECT * FROM customer; #customer id, first_name, last_name
SELECT * FROM rental; #customer_id, rental date -조건 

-- 셀프문제풀이
select 
	first_name,
    last_name,
    rental_date,
    count(*)
from customer C
JOIN rental R using(customer_id);
GROUP BY ;

-- 선생님 문제풀이
SELECT 
	C.first_name, C.last_name
FROM customer C LEFT OUTER JOIN rental R 
ON C.customer_id = R.customer_id AND
TIMESTAMPDIFF(DAY, R.rental_date, "2006-02-14") <= 30 #TIMESTAMPDIFF시간간격의 차이
WHERE R.rental_id IS NULL #NULL없는값 찾기)
;

-- 가장 최근에 영화를 반납한 상위 10명의 고객 이름과 
-- 해당 고객들이 대여한 영화의 이름, 그리고 대여 기간을 출력해주세요!

-- 1.셀프문제풀이
-- desc 상위 10명 반납 / 이름, 대여기간(timestampdiffer)
-- rental customer, returndate
-- film테이블을 join안함 -> 
SELECT
	C.first_name, 
    C.last_name,
	timestampdiff
FROM customer C 
JOIN rental R using(customer_id)
GROUP BY customer_id AND timestampdiff(R.return_date - R.rental_date)
ORDER BY COUNT(customer_id) DESC LIMIT 10;


-- 선생님 문제풀이
-- 고객이름 찾아오기 & 영화 반납의 정보 -> rental테이블 customer_id 
SELECT 
	C.first_name, C.last_name
FROM customer C;

-- 테이블 연결 / return데이트기준 내림차순 
SELECT 
	C.first_name, C.last_name,
    F.title,
    TIMESTAMPDIFF(DAY, R.rental_date, R.return_date) #문법 주의 
FROM customer C
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
JOIN film F USING(film_id)
ORDER BY R.return_date DESC
LIMIT 10;

-- 각 직원의 매출을 찾고 각 직원의 매출이 회사 전체 매출 중 어느 정도 비율을 
-- 차지하는지 출력해주세요. 출력 결과물은 직원 ID, 직원 이름, 직원 매출, 
-- 회사 전체 매출 기준 직원 매출의 비율까지 출력!!!

-- 매출 : 직원id(staff_id.S), 직원이름(first,lastname_staff, Rentalid R ), payment 합계 by/직원(amount.P, rental_idR , 부분합/전체 sum

-- 셀프문제풀이
SELECT
	S.staff_id,
    S.first_name,
    S.last_name,
    R.amount,
    sum(P.amount) GROUP BY S.staff_id/sum(P.amount)
FROM staff S  
JOIN rental R USING(staff_id)
JOIN payment P USING(rental_id)
GROUP BY S.staff_id 
ORDER BY P. amount DESC LIMIT 10;

-- 선생님문제풀이
-- 1.직원 테이블 및 정보 조회
SELECT
	S.staff_id,
    S.first_name, S.last_name
FROM staff S;

-- 2. 필요한 데이터 필드 조합을 윟나 테이블 조인 , staff별로 나온 매출 
SELECT
	S.staff_id,
    S.first_name, S.last_name,
    SUM(P.amount) staff_revenue
FROM staff S
JOIN payment P USING(staff_id)
GROUP BY S.staff_id; 

-- 3.직원 매출 전체 대비 비율 계산 추가 
SELECT
	S.staff_id,
    S.first_name, S.last_name,
    SUM(P.amount) staff_revenue,
	(SUM(P.amount) / (SELECT SUM(amount) FROM payment) * 100) revenue_percentage
FROM staff S
JOIN payment P USING(staff_id)
GROUP BY S.staff_id; 





