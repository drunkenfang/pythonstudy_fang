SHOW TABLES;
SELECT COUNT(*) FROM film;

SELECT * FROM film
LIMIT 10;#LIMIT n : n이 표시해야하는 데이터 숫자

SELECT DISTINCT rating FROM film;

#film 테이블에 존재하는 영화 연도를 출력해주세요 
SELECT DISTINCT release_year FROM film;
#렌탈 테이블의 값 10개 
SELECT * FROM rental
LIMIT 10; 

#렌털 테이블에서 인벤토리 아이디값이 367인 값만 출력한다면?
SELECT * FROM rental
WHERE inventory_id = 367; #where= 조건 

#고객관련 데이터를 찾아보고 싶다! 
SELECT COUNT(*) FROM customer; #고객 데이터 갯수 
SELECT * FROM customer
LIMIT 5; #customer테이블에서 5명만 불러와라

SELECT COUNT(*) FROM payment; #테이블 내 값의 갯수 
SELECT * FROM payment
LIMIT 5;

SELECT SUM(amount) FROM payment; #amount컬럼의 값합계
SELECT * FROM payment
LIMIT 5;
#sum&avg값 마케팅에서는 소비자 행동데이터에 많이 씀 
#amount칼럼 내의 조건값 추출
SELECT
	SUM(amount), AVG(amount), 
    MAX(amount), MIN(amount)
FROM payment;

#Rental테이블에서 inventory_id가 367이고, staff_id가 1인 값을 찾아오세요
#staff_id가 1인값을 찾아오세요. 

SELECT COUNT(*) FROM rental;
SELECT * FROM rental LIMIT 1;

SELECT * FROM rental 
WHERE inventory_id = 367 AND staff_id = 1;