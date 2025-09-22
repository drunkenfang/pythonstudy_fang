# 여러분들은 모두 나이키 브랜드의 데이터 마케팅 담당자 
# 어떤 데이터가 존재 -> 최근 1년간 월별 제품별 평균 매출을 계산해야하는 미션!!! 
# 데이터베이스 => 테이블 => 필드 정의 => 최근 1년 월별 제품별 평균매출!!!

#셀프문제풀이
#필드에 판매일시 제품 분류 제품세분류 제품명 설정 
#제품 대분류 별로 복수 테이블 출력 

CREATE DATABASE IF NOT EXISTS nike;
USE nike;

-- #테이블1 신발
-- CREATE TABLE IF NOT EXISTS shoes(
-- 	id INT auto_increment PRIMARY KEY, #프라이머리 키 없었으므로 설정 했었어야함 
--     modelname VARCHAR(50) NOT NULL, #not null필수값
--     sales_time DATETIME DEFAULT CURRENT_TIMESTAMP, #'YYYY-MM-DD HH:MM:SS' datetime이나 date는 이거 자체가 형태
-- 	price DECIMAL(20, 2), #10진수라는 뜻 /실수 자료형의 형태는 띄게 함/최대 10자리 
-- 	salesvolume DECIMAL(20, 2)
-- );

-- DESC shoes;

-- #테이블2 옷 
-- CREATE TABLE IF NOT EXISTS cloethes(

-- #테이블3 용품  
-- CREATE TABLE IF NOT EXISTS products(

#선생님 문제풀이
CREATE DATABASE IF NOT EXISTS nike_db_v1;
USE nike_db_v1;

CREATE TABLE IF NOT EXISTS sales (
	sales_id INT PRIMARY KEY,
    product_id INT,
    sales_date DATE,
    amount INT
);

DESC sales;

INSERT INTO sales (sales_id, product_id, sales_date, amount) VALUES #괄호 순서데로 데이터를 테이블에 넣겠다 
(201, 100, "2025-07-15", 200),
(202, 100, "2025-07-20", 180),
(203, 200, "2025-06-05", 150),
(204, 100, "2025-06-10", 210),
(205, 200, "2025-05-11", 160),
(206, 300, "2025-05-20", 240),
(207, 100, "2025-04-01", 200),
(208, 300, "2025-04-15", 220),
(209, 200, "2025-03-05", 130);

#데이터 잘 들어갔나 확인하기 
SELECT * FROM sales;

SELECT 
	product_id, 
	DATE_FORMAT(sales_date, '%Y-%m') AS sales_month,
    AVG(amount) AS avg_monthly_sales #특정 아이디의 값을 기주능로 한 합계 
FROM sales
WHERE sales_date >= CURDATE() - INTERVAL 1 YEAR #월만 알고싶을때 date타임 형식을 TO_CHAR 지정한 문자열 형식으로바꿔줌 CURDATE():현시점 날짜 
GROUP BY product_id, sales_month
ORDER BY product_id, sales_month;