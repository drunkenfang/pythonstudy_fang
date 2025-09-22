create database ecommerce_v1; #DB생성
use ecommerce_v1;
desc product;
select * from product;

create database ecommerce_v2; 
use ecommerce_v2;
#파이썬을통해 가져온 데이터 테이블 만들기

CREATE TABLE teddyproduct( 
	ID INT UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT, 
    #넣고자 하는 ID의 정수형 #ID를 프라이머리 키로 선언 = PRIMARY KEY(ID)
    TITLE VARCHAR(200) NOT NULL,
    CATEGORY VARCHAR(20) NOT NULL
);#만들고자 하는 테이블 이름 


DESC teddyproduct;

SELECT * FROM ecommerce_v2;