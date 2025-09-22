#OUTER JOIN
USE sakila;

SELECT * FROM address
LIMIT 1;

SELECT * FROM customer
LIMIT 1;

#address에는 없고 customer에 있는 값 찾기
SELECT COUNT(*) count FROM customer C
RIGHT OUTER JOIN address A
ON C.customer_id = A.address_id
WHERE customer_id IS NULL;

#서브 카테고리가 "여성신발"인 상품의 타이틀만 가져오기 
USE bestproducts;
#join으로 갖고오기 
SELECT title FROM items #items테이블 내의 title칼럼 갖고오기
JOIN ranking #랭킹 테이블을 조인한다
ON items.item_code = ranking.item_code #각각의 item_code컬럼 
WHERE ranking.sub_category = "여성신발"; #서브카테고리 여성신발 조건 

#서브쿼리 구문을 활용해서 서로 다른 두개의 테이블을 연결해서 값으르 찾아온다면?! 
#연결고리item_code컬럼값 찾기 
SELECT item_code FROM items
LIMIT 3;

#상품명이 메인 -> 어떤 원리로 굴러가는지 테스트 
SELECT title FROM items
WHERE
	item_code = "102425348" OR 
    item_code = "104914497" OR 
	item_code = "106332300" ;
    
#구문 좀더 간결하게 쓰기 
SELECT title FROM items
WHERE item_code IN #공통요소를 앞으로 떼어넣고(column) 값을 나열 
	("102425348", "104914497", "106332300");
    
#서브쿼리 문법 적용 
SELECT title FROM items
WHERE item_code IN
	(SELECT item_code FROM ranking
    WHERE sub_category = "여성신발");
    
USE sakila;

SELECT * FROM category;

SELECT category_id, COUNT(*)
FROM film_category
WHERE film_category.category_id > 
	(SELECT category.category_id FROM category
    WHERE category.name = "Comedy")
GROUP BY film_category.category_id;

#bestproducts > 메인 카테고리별로 할인되어진 가격이 10만원 이상 

USE bestproducts;

DESC items;
DESC ranking;

SELECT main_category
FROM ranking
on ranking.item_code = items.item_code
WHERE ;
#셀프 문제풀이 - 문법에러 
SELECT titles, count(*) FROM items
JOIN ranking #랭킹 테이블을 조인한다
ON items.item_code = ranking.item_code #각각의 item_code컬럼 
GROUP by main_category
HAVING >= 100000;

#선생님 문제풀이 
#items테이블에 title칼럼을 찾기 
#items 테이블값 구조 조회 
SELECT * FROM items
LIMIT 1;

#2. 두가지 테이블 조인 
SELECT main_category, count(*) FROM items
JOIN ranking
ON items.item_code = ranking.item_code
#item_code기준으로 조인 
WHERE items.dis_price >= 100000
GROUP BY main_category
ORDER BY count(*) DESC;

#방금 작성했던 코드를 서브쿼리로 구현하기 
#셀프 문제풀이- 1054오류 field 리스트 
SELECT main_category, count(*)FROM items
WHERE item_code IN
	(SELECT item_code FROM ranking
    WHERE items.dis_price >= 100000 
    GROUP BY main_category
    ORDER BY count(*) DESC);
    
SELECT main_category, count(*)FROM items
WHERE item_code IN
	(SELECT item_code FROM ranking
    WHERE items.dis_price >= 100000)
GROUP BY main_category
ORDER BY count(*) DESC;

SELECT main_category, count(*) FROM ranking
WHERE item_code in
	(SELECT item_code FROM items
    WHERE dis_price >= 100000)
GROUP BY main_category
ORDER BY count(*) DESC;

#dis_price가 20만원 이상인 아이템들의 서브 카테고리별 상품 갯수를 출력해주세요 
#1. 셀프문제풀이 - 서브쿼리
SELECT sub_category, count(*) FROM ranking
WHERE item_code in
	(SELECT item_code FROM items
    WHERE dis_price >= 200000)
GROUP BY sub_category
ORDER BY count(*) DESC;

#2. 셀프문제풀이 - join 
SELECT sub_category, count(*) FROM items
JOIN ranking
ON items.item_code = ranking.item_code
#item_code기준으로 조인 
WHERE items.dis_price >= 200000
GROUP BY sub_category
ORDER BY count(*) DESC;

#선생님 문제풀이 
SELECT sub_category FROM ranking LIMIT 1;
#1. join문 
SELECT sub_category, COUNT(*)
FROM ranking
JOIN items
ON ranking.item_code = items.item_code
WHERE dis_price >= 200000
GROUP BY sub_category
ORDER BY COUNT(*) DESC;

#2. 서브쿼리
SELECT sub_category, COUNT(*)
FROM ranking
WHERE item_code in
	(SELECT item_code FROM items
    WHERE dis_price >= 200000)
GROUP BY sub_category
ORDER BY COUNT(*) DESC;
