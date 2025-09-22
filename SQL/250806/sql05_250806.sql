SELECT rating FROM film 
GROUP BY rating;

#rating으로 그룹화된 데이터의 요소별 갯수가 궁금할때 
SELECT rating, COUNT(*) FROM film 
GROUP BY rating;

#등급에서 pg또는 g값만 찾아오고 싶을때 -> 조건절 
SELECT rating, COUNT(*) FROM film 
WHERE rating = "PG" OR rating = "G"
GROUP BY rating;

#필름 테이블에서 영화등급이 G등급인 영화 제목을 모두 출력해주세요! 

SELECT title, COUNT(*) FROM film 
WHERE rating = "G"
GROUP BY rating;

DESC film;

#셀프문제풀이 - Error code 1055
SELECT title, COUNT(*) FROM film 
WHERE rating = "G"
GROUP BY rating;

#선생님 문제풀이 #이건 타이틀이 아니라 전체 테이블 다나오는데 G조건으로 뭔지..?
SELECT title, rating FROM film 
where rating = "G" OR rating = "PG" #g조건절
group by rating; #rating은 그룹화 되었으나 title은 아님 전혀 관계 없이 독립적임 불가능  
--------------------------
#선생님 문제풀이2 - 타이틀은 그룹화가 안되어 무관한 존재. 에러나옴 
SELECT rating FROM film 
where rating = "G" OR rating = "PG" #g조건절
group by rating; #rating은 그룹화 되었으나 title은 아님 전혀 관계 없이 독립적임 불가능  
------------------------------------------------
#필름테이블에서 영화개봉 연도가 2006or 2007이고
#pg 또는 G등급인 영화 제목만 출력 
#셀프 문제풀이
#1. 테이블 내 자료형 파악 
SELECT * FROM film LIMIT 1; 
#2. 필름 테이블 내 조건에 맞는 타이틀 찾아오기 
SELECT title FROM film
WHERE release_year = 2006 or release_year = 2007, 
WHERE rating = PG or rating = G;

SELECT title FROM film
WHERE (release_year, rating) IN ((release_year = '2006' or '2007'),(rating = PG or G));

--------------------------
#선생님 문제풀이
#1. 테이블 내 자료형 파악 
SELECT * FROM film LIMIT 1; 
#2. 구문을 쪼개서 조건을 넣기 
SELECT title FROM film #from이 where보다 앞에 나와야함 
WHERE
	(release_year = 2006 OR release_year = 2007) AND #괄호 내의 조건끼리 전부 참이어야   
    (rating = "G" OR rating = "PG");
    

--------------------------
#미션 
#film 테이블에서 rating으로 그룹을 묶어서 각 등급별 영화 갯수와 등급
#각 그룹별 평균 rental_rate를 출력해주세요 

#셀프문제풀이
#1. 테이블 구조 확인 
SELECT * FROM film;

#2. rating 그룹 묶기 -> 등급 조건별 영화 갯수 추출 -> 그룹별 AVG 출력 
SELECT rating FROM film 
GROUP BY rating;
#2-1영화갯수 추출 -> 정상추출 
SELECT rating, COUNT(*) FROM film 
WHERE rating = "PG" OR rating = "G" OR rating = "NC-17" OR rating = "PG=13" OR rating = "R"
GROUP BY rating;
#그룹별 avg추출 -> 식안세워짐  
SELECT rental_rate FROM film 
WHERE select rating = "PG" OR rating = "G" OR rating = "NC-17" OR rating = "PG=13" OR rating = "R"
GROUP BY rating;

#선생님 문제풀이
#film테이블에서 찾아올 것이다 COUNT(*) 앞선 조건의 값 갯수를 세어라
#AVG(rental_rate):렌탈 레이트의 병균값을 구해라 
#GROUP BY -> 집계함수를 사용해서 들어오면, 해당 컬럼값이 실제 그룹핑과 관계가 없더라도 
#출력값으로 허용(*예외조항)
SELECT rating, 
COUNT(*), AVG(rental_rate) 
FROM film 
GROUP BY rating;
--------------------------
/*미션2 file테이블에서 rating으로 그룹을 묶어 각 등급별 영화 갯수와, 각 등급별 평균 렌탈비용을
출력하는데, 평균 평균렌탈비용이 높은 순으로 출력해주세요 
*/
#셀프문제풀이
SELECT rating, 
COUNT(*), AVG(rental_rate) 
FROM film 
GROUP BY rating
ORDER BY DESC;

#선생님문제풀이1
SELECT rating, 
COUNT(*), AVG(rental_rate) 
FROM film 
GROUP BY rating
ORDER BY AVG(rental_rate)  DESC;

#선생님문제풀이2 - 컬럼명 목적에 맞게 변경 
SELECT 
	rating, 
	COUNT(*), total_films, 
	AVG(rental_rate) AS avg_rental_rate
	FROM film 
	GROUP BY rating
	ORDER BY avg_rental_rate DESC;
    
--------------------------
/*
미션3 각 등급별 영화길이가 130분 이상인 영화의 갯수와 등급을 출력해보세요! 
*/
#셀프문제풀이 -> 각 요소별로 밖에 안됨. 합계가 안나옴 
#문제에 맞는 조건 칼럼 파악 -> leng에서 130분 이상 인값만 조건 식으로 갯수출력 
SELECT * FROM film;

SELECT length, COUNT(*) FROM film
WHERE length >= 130
GROUP BY length;

#선생님문제풀이 
#1.130분 이상 영화 리스트 추출 
SELECT * 
FROM film 
WHERE length >= 130;

/*2.130분 이상 영화 리스트의 갯수 -> 그룹 바이가 없으면 출력 안됨 / 
등급별 기준 rating이 되어 그룹화가 된걸 기준으로
filmcount로 갯수 세기 
*/
SELECT rating, COUNT(*) AS filmcount
FROM film 
WHERE length >= 130
GROUP BY rating
ORDER BY filmcount DESC;

