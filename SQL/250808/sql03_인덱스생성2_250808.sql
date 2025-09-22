CREATE DATABASE IF NOT EXISTS index_demo_v1;
USE index_demo_v1;

SHOW VARIABLES LIKE 'default_storage_engine'; #현재 설치된 엔진버전 체크

#customers라는 테이블 생성 
CREATE TABLE customers(
	id INT AUTO_INCREMENT PRIMARY KEY,#id라는 필드 생성/정수값/프라이머리키주기 - AUTO_INCREMENT자동생성해라 
    name VARCHAR(100), #name필드 문자열 
    email VARCHAR(100), #email필드 문자열 
    age INT,  #나이값 정수
    city VARCHAR(100)); #CITY필드 문자열 
)ENGINE = InnoDB;

#클러스터형 인덱스, 보조형 인덱스가 다른 필드값에 있는 요소들을 사용할 때 보다 연산처리 속도가 빠르다는 것을 확인!!! 
#우선, 여러분들의 MySQL안에 설정 및 설치되어 있는 스토리지 엔진(Storage Engine)
#ENGINE = InnoDB -> 엔진을 극도로 효율화해서 쓰려면 이렇게 지정하는게 정석 
#MySQL 8.0이상 버전 부터는 기본값으로 
#MyISAM 엔진 

INSERT INTO customers (name, email, age, city) VALUES ();

#RAND : 0부터 1미만의 실수형의 '난수'로 반환 / 정해지지 않은 형태로 값을 배출 단 1은 못넘음
#floor : 소수점 값을 버린다는 뜻 <-> ceil
#SELECT는 완성된 테이블 안의 쿼리값 가져오는것 그러나
#LPAD : 왼쪽에 숫자를 준다(??) 5: 자리수 /'0'없다면 0 채워라
#'@test.com' 좌측 이메일 도메인을 바꿔치기 해라
INSERT INTO customers (name, email, age, city) 
SELECT
	CONCAT('User', LPAD(FLOOR(RAND() * 100000), 5, '0')), 
    CONCAT('user', FLOOR(RAND() * 100000), 5, '0'), '@test.com'), 
    FLOOR(18 + (RAND() * 50)),
    ELT((FLOOR(1 + RAND() * 5)), 'Seoul', 'Busan', 'Incheon', 'Daegu', 'Daejeon') #맨앞 인자값에 입력한 순서에 따라 값이 들어옴/소수점 털고 +1 
FROM information_schema.tables LIMIT 1000; 

INSERT INTO customers (name, email, age, city) 
SELECT
  CONCAT('User', LPAD(FLOOR(RAND() * 100000), 5, '0')), 
  CONCAT('user', FLOOR(RAND() * 100000), 5, '0', '@test.com'), 
  FLOOR(18 + (RAND() * 50)),
  ELT((FLOOR(1 + RAND() * 5)), 'Seoul', 'Busan', 'Incheon', 'Daegu', 'Daejeon')  #맨앞 인자값에 입력한 순서...
FROM information_schema.tables
LIMIT 1000;

 #SELECT는 완성된 테이블 안의 쿼리값 가져오는것 그러나

#information_schema.tables
# 현재 내가 사용하고 있는 MySQL 워크벤치안에 있는 전체 테이블 정보값을 가지고 있는 시스템 테이블 = 메타테이블
# MySQL 워크벤치 -> 대략적인 테이블수의 정보를 기준으로  

SELECT COUNT(*) FROM customers;
SELECT * FROM customers;

SHOW INDEX FROM customers;
CREATE INDEX idx_email ON customers(email);
CREATE INDEX idx_age ON customers(age);

SELECT * FROM customers;
EXPLAIN SELECT * FROM customers; #ALL 381

EXPLAIN SELECT * FROM customers WHERE id =300; #const 1  개념 1번만에 찾아왔다 

EXPLAIN SELECT * FROM customers WHERE email = 'user95976@test.com'; #ref  1

EXPLAIN SELECT * FROM customers WHERE city = 'Busan'; #All 381 -  전체 394번 -> 빅데이터에서 중요  