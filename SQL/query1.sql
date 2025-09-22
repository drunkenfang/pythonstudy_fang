/*
현재 이 공간을 통해서 SQL언어를 작성할 예정!!! #를 달면 행주석처리 되는것은 똑같음
# 해당 공간에 한 줄씩 코드를 작성 -> 쿼리 (문)
# 하나의 쿼리가 종료되었다는 것을 정의 -> ; #파이썬이 없는거임 ; 있지 말것 
*/

#1. DB생성 : CREATE DATABASE dbname
#2. DB목록확인 : SHOW DATABASES
#3. DB접속 : USE dbname
#4. Table생성 
#5. Data삽입
#6. DB삭제 : DROP DATABASE IF EXISTS // DROP DATABASE

#CREATE DATABASE dbname; #데이터베이스 생성 명령어  - sakila라는 데이터베이스를 생성하겠다 -> 일부러 오류를 보기위한 목적 DB내에 접속을 해야 의미가 있음 
-- SHOW DATABASES; #CTRL + / => --형태의 주석
# USE dbname;

/*
CREATE TABLE mytable(  #mytable이라 되어있는 무언가를 만들겠다는 뜻 #파이썬과 다르게 속성의 특징도 타입정의 해야함 -> 정석
	id INT, name VARCHAR(50), PRIMARY #id INT-> INT 정수 / VARCHAR(50) ->문자열, 사용 가능한 문자열의 갯수
);
*/

#CREATE DATABASE FANG;
#USE FANG;
CREATE TABLE mytable (
	id TINYINT UNSIGNED,
    name VARCHAR(50), 
    PRIMARY KEY(id) #입력한 값중 하나를 프라이머리키로 지정 
);

CREATE DATABASE IF NOT EXISTS dave;
DROP TABLE IF EXISTS mytable;
USE dave;
CREATE TABLE model_info(
	id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL
    model_num VARCHAR(10) NOT NULL,
    model_type VARCHAR(10) NOT NULL,
    PRIMARY KEY(id)
);

