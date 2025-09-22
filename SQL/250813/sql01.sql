USE sakila;

SHOW TABLES;

SELECT * FROM actor LIMIT 10;

SELECT title FROM film LIMIT 10;

#문자열 함수 - 문자 길이 Length 
SELECT 
	title, length(title) title_length
FROM film LIMIT 10;

#문자열 함수 - 테이블값 대문자-> 소문자로 환 
SELECT 
	title, 
    LOWER(title) AS lowercased_title, 
	UPPER(title) AS uppercased_title, #함수내의 함수, 콜백함수 가능 
    length(title) AS title_length
FROM film LIMIT 10;

 #함수내의 함수, 콜백함수 가능 
SELECT 
	title, 
    LOWER(UPPER(title)) AS speceal_title, #틀린 함수가 아닌 구조, 맞는 문법인데 잘은 안씀 
    length(title) AS title_length
FROM film LIMIT 10;

SELECT 
	title, 
    length(LOWER(UPPER(title))) AS speceal_title, #틀린 함수가 아닌 구조, 맞는 문법인데 잘은 안씀 
    length(title) AS title_length
FROM film LIMIT 10;


#복수의 문자열을 하나로 연결하는 함수 CONCAT(string1, string2, ...)
# CONCAT(first_name, " ", last_name) : " " 공백 부여하면 인자값 사이에 공백이들어가서 띄어쓰기가됨 
SELECT 
	CONCAT(first_name, " ", last_name),
	first_name,
    last_name
FROM actor LIMIT 10;

#SUBSTRING() : 문자열에서 일부 문자만 추출해주는 함수 
SELECT 
	description, 
    SUBSTRING(description,  1, 10) AS Short_Descripton  #1번 index부터 시작해서 10개의 row 찾아옴)
FROM film LIMIT 10;

SELECT 
	description, 
    SUBSTRING(description, 3, 10) AS Short_Descripton  #1번 index부터 시작해서 10개의 row 찾아옴)
FROM film LIMIT 10;

#film테이블에 가서 영화제목이 15자인 영화를 출력해주세요 -1 ! 
#셀프문제풀이1
SELECT 
	description,
    SUBSTRING(description, 1, 15) AS Short_Descripton
FROM film

#film테이블에 가서 영화제목이 15자인 영화를 출력해주세요 -2 ! 
#셀프문제풀이2
SELECT 
	title, length(title) title_length = 15
FROM film ;

#film테이블에 가서 영화제목이 15자인 영화를 출력해주세요 -2 ! 
#선생님 문제풀이 
SELECT * FROM film #필름에서 전체 찾아와라 
WHERE LENGTH(title) = #15; 조건절 제목이 15글자인 

#actor 테이블에서 첫번째 이름이 소문자로 john인 배우들의 전체 이름을 대문자로 출력해서 찾아오세요 
#셀프문제풀이 1
SELECT actor FROM film #필름에서 전체 찾아와라 
WHERE UPPER(actor = john); #조건절 배우이름 john 

#선생님 문제풀이 
SELECT * FROM actor
WHERE LOWER(first_name) = "john"; #firstname이 john인 배우들 

SELECT 
	UPPER(CONCAT(first_name, " ", last_name)) #성과 이름 합치고 공백 넣고
FROM actor #배우중에 
WHERE LOWER(first_name) = "john"; #firstname이 john인 배우들 

#필드명 깔끔하게 as로 변경 
SELECT 
	UPPER(CONCAT(first_name, " ", last_name)) AS full_name, #성과 이름 합치고 공백 넣고
    first_name,
    last_name
FROM actor #배우중에 
WHERE LOWER(first_name) = "john"; #firstname이 john인 배우들 

#film테이블에서 description의 3번째 글짜부터 6글자가 "Action"인 영화의 제목을 찾아서 출력해주세요 
#셀프문제풀이 1.
SELECT title
FROM film
WHERE describtion = "action";

SELECT * FROM film limit 5;

SELECT title, description
FROM film 
WHERE SUBSTRING(description, 3, 6) = "Action";

SELECT NOW() ; #날짜, 시간 모두를 반환 
SELECT CURDATE();
SELECT CURTIME();

SHOW TABLES;

SELECT * FROM rental LIMIT 5;

#특정날짜 간격 추가 - 일단위
SELECT 
	rental_date,
    DATE_ADD(rental_date, INTERVAL 7 DAY)
FROM rental
LIMIT 10;

#특정값 추출해오고자 할때 EXTRACT(추출대상)
SELECT * FROM payment LIMIT 5;

SELECT
	payment_date,
    EXTRACT(YEAR FROM payment_date)
FROM payment;


#특정날짜 간격 추가 - 월단위로 값을 추가 
SELECT 
	rental_date,
    DATE_ADD(rental_date, INTERVAL 7 MONTH)
FROM rental
LIMIT 10;

#특정날짜 간격 추가 - 시간단위로 값을 추가 - hour함수 
SELECT 
	rental_date,
    DATE_ADD(rental_date, INTERVAL 9 HOUR)
FROM rental
LIMIT 10;


#특정날짜 간격 추가 - 분단위로 값을 추가 - hour함수 
SELECT 
	rental_date,
    DATE_ADD(rental_date, INTERVAL 8 MINUTE)
FROM rental
LIMIT 10;

#특정날짜 간격 추가 - 초단위로 값을 추가 - second함수 
SELECT 
	rental_date,
    DATE_ADD(rental_date, INTERVAL 8 SECOND)
FROM rental
LIMIT 10;

#초 단위 값을 당기기
SELECT 
	rental_date,
    DATE_SUB(rental_date, INTERVAL 8 SECOND)
FROM rental
LIMIT 10;


#특정값 추출해오고자 할때 EXTRACT(추출대상)
SELECT * FROM payment LIMIT 5;

SELECT
	payment_date,
    EXTRACT(YEAR FROM payment_date)
FROM payment;

#구체적으로 특정 년도에 해당되는 데이터값만 추출해서 찾아오고자 할때, 유용한 문법 
SELECT
	payment_date
FROM payment
WHERE EXTRACT(YEAR FROM payment_date) = 2006;

#구체적으로 특정 날짜 해당되는 데이터값만 추출해서 찾아오고자 할때, 유용한 문법 - 27일만
SELECT
	payment_date
FROM payment
WHERE EXTRACT(DAY FROM payment_date) = 27;

#렌털되고 있는 각 월마다의 빌려가는 횟수 등을 확인
SELECT * FROM payment LIMIT 10;
#옛날스타일 문법 
SELECT
	EXTRACT(MONTH FROM payment_date) AS payment_month, COUNT(*)
FROM payment
GROUP BY payment_month;
#해당 연월일만 추출 가능 
SELECT
	YEAR(payment_date) AS payment_year,
    MONTH(payment_date) AS payment_month,
    DAY(payment_date) AS payment_day,
    COUNT(*)
FROM payment
GROUP BY payment_year,  payment_month,  payment_day;

#DAYOFWEEK() : 특정 날짜의 요일을 반환 -> 1요일 : 일요일 //  7요일 : 토요일 
SELECT
	DAYOFWEEK(payment_date) AS payment_dayofweek, COUNT(*) #payment_date 요일값 반환
FROM payment 
GROUP BY payment_dayofweek;

#%W : weekdayname의 약자 + %형식연산자
SELECT
	# DATE_FORMAT(payment_date, '%W') AS payment_dayname,
	DATE_FORMAT(payment_date, '%a') AS payment_dayname,
    COUNT(*) AS total_count 
FROM payment
GROUP BY payment_dayname; 

SELECT
	CASE DAYOFWEEK(payment_date)
		WHEN 1 THEN '일요일'
		WHEN 2 THEN '월요일'
		WHEN 3 THEN '화요일'
        WHEN 4 THEN '수요일'
        WHEN 5 THEN '목요일'
        WHEN 6 THEN '금요일'
		WHEN 7 THEN '토요일'
	END AS payment_dayname,
    COUNT(*) AS total_count
FROM payment 
GROUP BY payment_dayname
ORDER BY total_count DESC;

SHOW TABLES;

SELECT 
	rental_date, 
    return_date,
	TIMESTAMPDIFF(DAY, rental_date, return_date) AS rental_days
FROM rental 
LIMIT 5;

SELECT 
	rental_date, 
    return_date,
	TIMESTAMPDIFF(week, rental_date, return_date) AS rental_days
FROM rental 
LIMIT 5;

SELECT 
	rental_date, 
    return_date,
	TIMESTAMPDIFF(MONTH, rental_date, return_date) AS rental_days
FROM rental 
LIMIT 5;

SELECT 
	rental_date, 
    return_date,
	TIMESTAMPDIFF(HOUR, rental_date, return_date) AS rental_days
FROM rental 
LIMIT 5;

#'%Y'4자리 연도 %M 영문월 %D  접미사 
SELECT
	rental_id,
    rental_date,
    DATE_FORMAT(rental_date, '%Y-%M-%D') AS formatted_retal_date
FROM rental
LIMIT 5;

SELECT
	rental_id,
    rental_date,
    DATE_FORMAT(rental_date, '%y:%m:%d') AS formatted_retal_date
FROM rental
LIMIT 5;

#rental테이블에서 대여시작날짜가 from rental 2006년 1월 1일 이후인 모든 대여에 대해 where extract 
#예상 반납 날짜를 5일 뒤로 설정하여 출력해주세요!!! select * from EXTRACT(YEAR    FROM payment_date) = 27;
#셀프문제풀이 ▲
#선생님문제풀이 1. 모든 대여 추출
SELECT 
	rental_date
FROM rental #렌탈테이블에서
WHERE rental_date >= '2006-01-01'; #2006년 1월 1일보다 크거나 같다면 
#WHERE YEAR(rental_date) >= 2006;
#WHERE EXTRACT(YEAR FROM rental_date) >= 2006; #값추출 2006년 이후 렌탈데이트 

#선생님문제풀이 2. 렌탈일 기준 5일 기준 반납일자 전부 출력 
SELECT 
	rental_date,
	DATE_ADD(rental_date, INTERVAL 5 DAY) AS return_date
FROM rental 
WHERE rental_date >= "2006-01-01";

#amount필드 추출 
SELECT 
	amount
FROM payment
LIMIT 10; 

#amount필드 추출 -로
SELECT 
	-amount
FROM payment
LIMIT 10; 


#절대값 추출 
#amount필드 추출 -로
SELECT 
	-amount,
    ABS(-amount) AS absolute_amount,
    CEIL(amount) AS ceiling_amount
FROM payment
LIMIT 10; 


#floor 내림 함수 
SELECT 
	-amount,
    ABS(-amount) AS absolute_amount,
    CEIL(amount) AS ceiling_amount,
	FLOOR(amount) AS flooring_amount,
    ROUND(amount, 1),  #(amount, 1) 둘째자리 숫자가 최종반올림의 결과값 소수점 둘째자리에서 첫째자리로 올림 
    ROUND(amount) 
FROM payment
LIMIT 10; 


#round 
SELECT 
	-amount,
    ABS(-amount) AS absolute_amount,
    CEIL(amount) AS ceiling_amount,
	FLOOR(amount) AS flooring_amount,
    ROUND(amount) 
FROM payment
LIMIT 10; 

SELECT SQRT(4);

#payment테이블에서 결제금액(amount)이 
#5이하인 모든 결제에 대해 절대값을 계산하여 
#출력해주세요! 

#셀프문제풀이1. -> 성공 
#payment테이블에서 결제금액(amount)이 from payment
#5이하인 모든 결제에 대해 절대값을 계산(??정의가..?)하여 abs(number) <=5
#출력해주세요! 
SELECT amount FROM payment
WHERE ABS(amount) <= 5;

#선생님 문제풀이 
SELECT
	ABS(amount) as sum_of_amount
FROM payment
WHERE amount <=5;

#film테이블에서 영화길이가 120분 이상인 모든 영화에 대해 영화길이의 제곱근을 계산해주세요 
SELECT
	title, #타이틀필드
    SQRT(length) #제곱근 반환
FROM film #film테이블에서 영화길이가
WHERE length >= 120; #120분 이상인 모든 영화에 대해 

#payment테이블에서 결제금액을 소수점 첫번째자리에서 반올림하여 출력해주세요 
#셀프문제풀이1
#payment테이블에서 - from payment
# 결제금액을 amount
#소수점 첫번째자리에서 반올림하여 (round(1,0))

select amount, round(1,0)
from payment;

select * from payment;

#선생님문제풀이1
SELECT
	payment_id as customer_order,
	ROUND(amount, 0) as cost
FROM payment;


