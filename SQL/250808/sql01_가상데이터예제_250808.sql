use bestproducts;

#메인카테고리와 서브카테고리별 평균 할인가격과 할인율을 출력해주세요 
#셀프문제풀이 
#평균 할인가격과 할인율/ 카테고리 메인/서브 테이블 두개 - 
#ranking 카테고리에서 main sub 갖고오기 

SELECT I.dis_price and I.discount_percent* FROM bestproducts
JOIN items I ON I.item_code = R.item_code; 


/*
SELECT P.product_name, AVG(R.rating) avg_rating
FROM reviews R
JOIN products P ON R.product_id = P.product_id
GROUP BY R.product_id
HAVING avg_rating >= 4.5 #GROUP BY 나올때 조건은 HAVING
ORDER BY avg_rating DESC;
*/


#선생님문제풀이 
#1.메인카테고리와 서브 카테고리별 평균 할인가격과 평균 할인률을 출력해주세요.
SELECT * FROM items LIMIT 1;
SELECT dis_price, discount_percent 
FROM items I #items을 I로 바꿈 
JOIN ranking R #ranking을 R로 바꿈 
ON I.item_code = R.item_code
GROUP BY R.main_category, R.sub_category;

SELECT AVG(dis_price), AVG(discount_percent) #카테고리별 평균 할인가격, 평균할인율
FROM items I #items을 I로 바꿈 
JOIN ranking R #ranking을 R로 바꿈 
ON I.item_code = R.item_code
GROUP BY R.main_category, R.sub_category #,로 다중 그룹 연결 가능
ORDER BY AVG(discount_percent) DESC; 

#2.판매자별 베스트 상품 갯수와 평균 할인가격, 평균 할인률을 내림차순으로 출력해주세요. 
#-상품 갯수 순으로 
#order by에 집계함수 - 평균 할인가격, 할인률 group by로 다중연결 count에서 상품 갯수  
#셀프 문제풀이 
SELECT AVG(dis_price), AVG(discount_percent) #카테고리별 평균 할인가격, 평균할인율
FROM items I #items을 I로 바꿈 
JOIN ranking R #ranking을 R로 바꿈 
ON I.item_code = R.item_code
GROUP BY R.main_category, R.sub_category #,로 다중 그룹 연결 가능
HAVING 
ORDER BY AVG(discount_percent), AVG(dis_price) DESC; 

#선생님 문제풀이 
#1. 할인가와 할인률 평균 먼저 내기 
SELECT 
	AVG(dis_price), AVG(discount_percent)
FROM items;

#2. 
SELECT 
	provider, 
    COUNT(*) count, 
    AVG(dis_price) dis_price, 
    AVG(discount_percent) dis_percent
FROM items
GROUP BY provider #프로바이더 기준으로 데이터 정렬 
ORDER BY count DESC;

#3. 메인 카테고리별 베스트 상품 갯수가 20개 이상인 판매자의 판매자별 평균할인가격, 
#평균 할인률, 베스트 상품 갯수를 출력해주세요. 
#셀프문제풀이 - 1. 출력값 평균할인가격/평균할인률 / 상품의 갯수 2. 판매자별 groupby 3. 조건 _ 상품갯수 20개 이상 
SELECT 
	provider, 
    COUNT(*) count >= 20, 
    AVG(dis_price) dis_price, 
    AVG(discount_percent) dis_percent
FROM items
GROUP BY provider #프로바이더 기준으로 데이터 정렬 
ORDER BY count DESC;


#선생님 문제풀이 기준값 : group / 출력값 select
SELECT 
	R.main_category,
	I.provider, #판매자별 
    COUNT(*) count, #계수 
	AVG(dis_price) dis_price, #할인가
    AVG(discount_percent) discount_percent#할인율 
FROM items I #추출 테이블
JOIN ranking R ON I.item_code = R.item_code #랭킹 테이블과 조인 
WHERE provider IS NOT NULL AND provider != ''
GROUP BY I.provider, R.main_category #메인카테고리별 판매자의
ORDER BY count DESC; #내림차순 정렬 


#items테이블에서 dis_price가 5만원 이상인 상품들 중 
#main_category별 dis_price와 discount_percent
#셀프문제풀이 1. 출력대상은 상품 / 2. 기준은 5만원 이상 / 분류는 main 카테고리 - 두개 테이블 조인 필요  -> 1055에러 
SELECT 
	I.title, #판매자별 
	dis_price, #할인가
    discount_percent #할인율 
FROM items I #추출 테이블
JOIN ranking R ON I.item_code = R.item_code #랭킹 테이블과 조인 
WHERE dis_price >= 50000
GROUP BY R.main_category; #메인카테고리별 판매자의
 #내림차순 정렬 
 
 
 #선생님 문제풀이
 #1. 이렇게 하면 오류 -> 찾아올 값이 두개인데 하나만 그룹바이로 집계 
 #items에서 disprice를 찾아오라 
 SELECT
	ranking.main_category
	dis_price
 FROM items
 #테이블 조인 
 JOIN rainking ON items.item_code = ranking.item_code
 WHERE dist_price >= 50000
 GROUP BY ranking.main_category; #랭킹테이블 내에 메인 카테고리별 
 
 
  SELECT
	main_category,
	AVG(dis_price) dis_price,
    AVG(discount_percent) discount_percent,
 FROM items I
 JOIN ranking R ON I.item_code = R.item_code #테이블 조인 
 WHERE dis_price >= 50000
 GROUP BY main_category; #랭킹테이블 내에 메인 카테고리별 