CREATE DATABASE IF NOT EXISTS mission;
USE mission;

CREATE TABLE mission(
	id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL, 
	registration DATE UNSIGNED,
    birthday DATE UNSIGNED
    point INT UNSIGNED, 
    gender VARCHAR(50)
);

CREATE TABLE mission(
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, -- 회원번호
  name VARCHAR(50) NOT NULL,                           -- 이름
  email VARCHAR(100) NOT NULL,                         -- 이메일
  birthday DATE,                                       -- 생년월일
  registration DATETIME,                               -- 가입일시
  point INT UNSIGNED DEFAULT 0,                        -- 포인트
  gender VARCHAR(10)                                   -- 성별
);

DESC mission;

INSERT INTO students (id, name, email, birthday, registration, point, gender)VALUES
	(1, "김똘똘", "1111@gmail.com", 00-01-23, 25-08-01, 100, "male"), ->이렇게 하면 문장 반복하지 않아도 여러개 조건 넣을 수있음 
	(2, "김누누", "2222@naver.com", 99-01-23, 25-08-01, 1000, "male"),
    (3, "김디디", "1111@gmail.com", 98-01-23, 25-08-01, 500, "female");
    

DROP TABLE mission;

CREATE DATABASE IF NOT EXISTS mission;
USE mission;

#셀프문제풀이
CREATE TABLE mission(
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, -- 회원번호
  name VARCHAR(50) NOT NULL,                           -- 이름
  email VARCHAR(100) NOT NULL,                         -- 이메일
  birthday DATE,                                       -- 생년월일
  registration DATETIME,                               -- 가입일시
  point INT UNSIGNED DEFAULT 0,                        -- 포인트
  gender VARCHAR(10)                                   -- 성별
);

DESC mission;

DROP mission;

#선생님 문제풀이
CREATE DATABASE if not exists membership_mision_250801;
USE membership;

CREATE TABLE IF NOT EXISTS members(
	id INT auto_increment PRIMARY KEY, #프라이머리 키 없었으므로 설정 했었어야함 
    name VARCHAR(50) NOT NULL, #not null필수값
    email VARCHAR(100) NOT NULL UNIQUE,
    birth_date DATE, #날짜는 무조건 DATE 형태를 띄어야함/ '0000-00-00'
    signup_time DATETIME DEFAULT CURRENT_TIMESTAMP, #'YYYY-MM-DD HH:MM:SS' datetime이나 date는 이거 자체가 형태
	points DECIMAL(10, 2), #10진수라는 뜻 /실수 자료형의 형태는 띄게 함/최대 10자리 
    gender ENUM("남","여") NOT NULL 
);


USE membership_mision_250801;

CREATE TABLE IF NOT EXISTS members(
	id INT auto_increment PRIMARY KEY, #프라이머리 키 없었으므로 설정 했었어야함 
    name VARCHAR(50) NOT NULL, #not null필수값
    email VARCHAR(100) NOT NULL UNIQUE,
    birth_date DATE, #날짜는 무조건 DATE 형태를 띄어야함/ '0000-00-00'
    signup_time DATETIME DEFAULT CURRENT_TIMESTAMP, #'YYYY-MM-DD HH:MM:SS' datetime이나 date는 이거 자체가 형태 디폹트로 넣기 때문에 밸류값에 굳이 안넣어도 찍힘 
	points DECIMAL(10, 2), #10진수라는 뜻 /실수 자료형의 형태는 띄게 함/최대 10자리 
    gender ENUM('남','여') NOT NULL 
);

DESC members;
#선생님 문제풀이
INSERT INTO MEMBERS (name, email, birth_date, points, gender) #signup타임은 실시간 찍힐꺼라 필요 없음 
VALUES
('마동석', 'dong@google.com', '1990-01-01', 1000.50, '남'),
('장첸', 'jang@naver.com', '1992-05-11', 3500.75, '남'),
('정마담', 'jung@google.com', '1998-11-22', 120.10, '여');

SELECT * FROM members;
#1000점 이상 포인트
SELECT name, points FROM members
WHERE points >= 1000;

#이메일 주소 google.com만 
SELECT name, email FROM members
WHERE email Like '%@google.com'; #%앞에 들어오는 글자 갯수(0 아니면 1 이상)

#아이디 순서대로 정렬 
SELECT name, birth_date FROM members;  

#생년월일 순으로 특정 정렬 DESC:내림차순 ASC:오름차순 
SELECT name, birth_date FROM members
ORDER BY birth_date DESC; 

SELECT name, birth_date FROM members
ORDER BY birth_date ASC; 
