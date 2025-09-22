CREATE DATABASE IF NOT EXISTS musinsa_db_v3_2;
USE musinsa_db_v3_2;
# 고객테이블 
CREATE TABLE IF NOT EXISTS customers (
	customer_id INT primary key,
    name varchar(40),
	age int, #나이는 항상 정수
    gender varchar(10),
    address TEXT, #2바이트의 메모리값을 고정 값으로 가져갈 수 있는 타입-> 장문에 주로 씀
    phone varchar(50),
    email varchar(100),
    grade varchar(20)
    );
#상품테이블
CREATE TABLE IF NOT EXISTS products (
	product_id INT primary key,
    product_name varchar(100),
	stock int, #재고는 항상 정수
    main_category varchar(50),
	sub_category varchar(50),
    price INT,
    discount_price INT,
    discount_rate INT
    );
#주문테이블
CREATE TABLE IF NOT EXISTS orders (
	order_id INT primary key,
    customer_id int, #customer테이블 참조값
	product_id int, #재고는 항상 정수
    quantity int,
	order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


#리뷰테이블 
CREATE TABLE IF NOT EXISTS reviews(
	review_id INT primary key,
    customer_id int, #customer테이블 참조값
	product_id int, #재고는 항상 정수
    rating int,
	review_text TEXT,
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM reviews;
/* 데이터 분석 마케터 
- 자사 매출 증대를 목표 -> 마케팅
- 회원들의 등급을 파악하고 해당 등급에 따른 차별화 된 CRM마케팅을 해야겠다는 생각
- 회원등급별 인원수 -> 가장 많은 등급에 속해있는 사용자들을 분석해서 페르소나화 해야겠다
- 결론 : 회원등급별 인원수 출력 
*/

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM reviews;
#1. 셀프 문제풀이
SELECT name, count(*) FROM customers
where max(garde) order by grade;
#2. 셀프 문제풀이
SELECT name, count(*) FROM customers
where max(garde) order by grade;
#3. 선생님 문제풀이 
SELECT grade, count(*) FROM customers
GROUP BY grade;

/* 데이터 분석 마케터 
- 자사몰에서 상품을 판매중 -> 꾸준하게 잘 판매되고 있는 상품과 그렇지 않은 상품을 구분
- 잘 판매되고 있는 상품은 지속적으로 신규고객 및 충성고객 확보를 목표
- 판매 실적이 좋지 않은 상품은 단종 \\ 리뉴얼 재고 관리
- 결론 :  상품별 평균평점 출력 
*/

#1.셀프문제풀이 
#평균평점 avg -> 리뷰테이블 + product테이블 조인 -> 상품로 갯수세기 
#손못댐 

#2.선생님 문제풀이 
# product테이블에서 product_name테이블 가져오기 
SELECT product_name FROM products P
JOIN reviews R 
ON P.product_id = R.product_id
group by product_name; #프로덕트 네임 컬럼값만 그룹화  

SELECT product_name, AVG(rating) RT
FROM products P
JOIN reviews R 
ON P.product_id = R.product_id
group by product_name #프로덕트 네임 컬럼값만 그룹화 
order by RT DESC;

/* 데이터 분석 마케터 
- OKR, KPI, NSM
- NSM지표 의거해서 월별 주문건수가 00건 이하로 나오면 위기 // 000건 이상이 나오면 긍정
- 현재 시점을 기준으로 최근 1개월 간 전체 주문건수를 확인
- 결론 : 최근 30일 이내에 주문된 전체 총 건수 출력 
*/
#셀프문제풀이 1. 주문건수 테이블 -칼럼 찾기 / sum으로 전부 합치기  -> 주문 일자 테이블 -> 칼럼 찾기 -> 조건을 오늘 - 주문일 <= 30일 / 문법오류 1064
SELECT * FROM orders LIMIT 1;

SELECT order_id, count(*) FROM orders
WHERE TODAY date - order_date <= 30;

SELECT count(*) recent_order_count
FROM orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY; #오늘 함수 : curdate / 오늘부터 orderdate간의 차이 n날 간극 : interval 30 day

CREATE DATABASE IF NOT EXISTS musinsa_db_v3_2;
USE musinsa_db_v3_2;

#상품별 최근 한달간 주문건수를 구하세요! -> ~별 ; 특정 그룹이 필요하다 
#orders테이블 구조 파악=> order_id를 통해 주문건 파악 
#product테이블 => product_id가 orders테이블과 연결  
SELECT * FROM orders LIMIT 1;
SELECT * FROM products LIMIT 1;

SELECT orders.product_id, products.product_name, count(*) AS recent_order_count #AS recent_order_count : 컬럼명 변경 orders.product_id : 두 테이블 모두에 있기 때문에 하나로 지정해줘야 함 
FROM orders
JOIN products #테이블간 조인 
ON orders.product_id = products.product_id
group by product_id #상품별 
order by recent_order_count desc;

SELECT O.product_id, P.product_name, count(*) AS recent_order_count #AS recent_order_count : 컬럼명 변경 orders.product_id : 두 테이블 모두에 있기 때문에 하나로 지정해줘야 함 
FROM orders O
JOIN products P #테이블간 조인 
ON O.product_id = P.product_id
WHERE O. order_date >= curdate() - INTERVAL 30 DAY
group by product_id #상품별 
order by recent_order_count desc;

#고객별 총 구매건수와 구매 수량을 출력해주세요 
#셀프 문제풀이 1. 고객 구매건수 테이블 찾기 2. 구매수량 테이블 찾기 3. 고객별 -> 고객 아이디 등을 group화 -> customer_id 로 두개 조인 - 1055에러
SELECT * FROM customers LIMIT 1;
SELECT * FROM orders LIMIT 1;

SELECT  C.customer_id, O.order_date, count(*) AS recent_order_count #AS recent_order_count : 컬럼명 변경 orders.product_id : 두 테이블 모두에 있기 때문에 하나로 지정해줘야 함 
FROM customers C
JOIN orders O #테이블간 조인 
ON C.customer_id = O.customer_id
WHERE O. order_date >= curdate() - INTERVAL 30 DAY
group by customer_id #상품별 
order by order_date desc;

#선생님문제풀이 - 출력대상 구매건수/구매수량 
SELECT * FROM orders LIMIT 1; 

SELECT 
	O.customer_id, #첫번째 찾아와야할 대상 
    C.name, #두번째 찾아올값 
    COUNT(*) order_count, #정의할때 ,주의
	SUM(O.quantity) total_quantity
FROM orders O
JOIN customers C ON O.customer_id = C.customer_id #customer_id에 맞는 이름 
GROUP BY O.customer_id
ORDER BY order_count DESC;
#orders테이블에서 구매자id와 수량 찾아오기 

#고객별 총 구매금액(할인가)을 계산 후 출력해주세요!!! 
#셀프문제풀이 1. 구매금액 있는 테이블 확인 2. 고객별은 order by 
#읭 discount 프라이스의 정의가 할인된가격인지 할인해서 빼주는 가격인지 어케아나... 
SELECT * FROM orders LIMIT 1; 
SELECT * FROM customers LIMIT 1;  
SELECT * FROM products LIMIT 1; 

#셀프문제풀이 1. order데이터와 customer데이터 product데이터 조인 2. quantity* 프로덕트 id값에 맞는 제품 가격 곱하기 3. 고객별로 정렬 
SELECT 
	O.customer_id, #첫번째 찾아와야할 대상 
    C.name, #두번째 찾아올값 
    COUNT(*) order_count, #정의할때 ,주의
	SUM(O.quantity) total_quantity
FROM orders O
JOIN customers C ON O.customer_id = C.customer_id #customer_id에 맞는 이름 
JOIN products P ON P.product_id = O.product_id ;
GROUP BY O.customer_id
ORDER BY order_count DESC;

#선생님 문제풀이 / 고객아이디, 고객이름, 고객구매수량, 고객구매 물품 아이디 
#1. 고객 id부터 찾아오기 
SELECT 
	O.customer_id,
    C.name,
    SUM(P.discount_price * O.quantity) AS total_spent
FROM orders O
JOIN customers C ON O.customer_id = C.customer_id
JOIN products P ON O.product_id = P.product_id
GROUP BY O.customer_id
ORDER BY total_spent DESC;

#지금까지 가장 많이 판매된 상품(판매수량) top5를 출력해주세요 
#셀프문제풀이 1. 출력대상은 판매상품 id별 수량 - 2. 판매정보와 상품 테이블 조인  3. desc로 정렬 
SELECT * FROM orders LIMIT 1; 
SELECT * FROM customers LIMIT 1;  
SELECT * FROM products LIMIT 1; 

SELECT 
	O.product_id, count(*) 
FROM orders O
JOIN customers C ON O.customer_id = C.customer_id;

#선생님 문제풀이 

SELECT P.product_name, sum(O.quantity) total_sold
FROM orders O
JOIN products P ON O.product_id = P.product_id
GROUP BY O.product_id
order BY total_sold DESC
LIMIT 5;

#평균 평점이 4.5이상인 상품명과 평점 출력 (*인기상품)
#셀프문제풀이 0. 테이블 조인  1. 상품명과 평점 출력 2. 조건식으로 4.5이상 평점 
SELECT * FROM orders LIMIT 1; 
SELECT * FROM customers LIMIT 1;  
SELECT * FROM products LIMIT 1; 
SELECT * FROM reviews LIMIT 1; 
SELECT P.product_name, AVG(O.quantity) review_count
FROM orders O
JOIN products P ON O.product_id = P.product_id
GROUP BY O.product_id
order BY total_sold DESC
LIMIT 5;


#선생님 문제풀이 
#평점은 review테이블의 rating에 있음 
SELECT * FROM reviews LIMIT1; 

#rating컬럼 값 찾아오기
SELECT rating FROM reviews LIMIT 1; #rating컬럼 값 찾아오기

#기준은 상품, 상품만을 기준으로 잡음 
#review를 R로 규정하고 R의 rating만 찾아오기 
SELECT AVG(R.rating)
FROM reviews R
GROUP BY R.product_id;

SELECT P.product_name, AVG(R.rating) avg_rating
FROM reviews R
JOIN products P ON R.product_id = P.product_id
GROUP BY R.product_id
HAVING avg_rating >= 4.5 #GROUP BY 나올때 조건은 HAVING
ORDER BY avg_rating DESC;
