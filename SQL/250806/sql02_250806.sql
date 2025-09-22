# 중급난이도 : Neflix Data 분석 마케터
# 특정 데이터 존재 = 사용자별 하루 시청시간
# A 사용자가 10일 5시간 30분 시청 
# B 사용자가 15일 3시간 시청 
# ... 

# STP => Segment => Target => Positioning => Persona  

# 실제 토스 면접 출제 문제 : ott담당자라고할때 상기 내용들을 어떻게 DB를 짜서 추출할것인가? 

# 하루시청시간/ott평균 이용시간/ott접속횟수/ott접속주기 /회당 접속 시청시간/최다 시청 장르/관심표시
# 성별/연령대/관심사/거주지역/직업 

-- #셀프문제풀이
-- CREATE DATABASE IF NOT EXISTS NEFLIX;
-- USE customerdb;

-- CREATE DATABASE IF NOT EXISTS NEFLIX;
-- 	id INT auto_increment PRIMARY KEY, #프라이머리 키 없었으므로 설정 했었어야함 
--     name VARCHAR(50) NOT NULL, #not null필수값
--     last_conneciton_period DATEIF, #날짜는 무조건 DATE 형태를 띄어야함/ '0000-00-00'
--     session_time_perday DATETIME DEFAULT CURRENT_TIMESTAMP, #'YYYY-MM-DD HH:MM:SS' datetime이나 date는 이거 자체가 형태
-- 	points DECIMAL(10, 2), #10진수라는 뜻 /실수 자료형의 형태는 띄게 함/최대 10자리 
--     gender ENUM("남","여") NOT NULL 
-- );

-- DESC performances;
-- SELECT * FROM performances; performances


#선생님문제풀이 
#DB먼저 생성 
CREATE DATABASE IF NOT EXISTS Neflixdata_v1;
#db내로 접속 
USE Neflixdata_v1;
#테이블 생성 
CREATE TABLE users(
	user_id INT PRIMARY KEY, 
    user_name VARCHAR(50) #사용자목록 내 이름 50글자 까지 
);

INSERT INTO users (user_id, user_name) 
VALUES (1, "Alice"), (2,"David"), (3,"Cathy");
#하나의 테이블 내에 너무 컬럼(정보값)을 많이 넣으면 배수가 높아지면 높아질수록 관리값이 너무 많아짐 
SELECT * FROM users; 

#테이블명은 직관적으로 사용자가 얼마나 시청했는가/프라이머리키 필요 
CREATE TABLE watch_history (
	watch_id INT PRIMARY KEY, 
    user_id INT, #user테이블의 userid 매칭 
    date_time DATE,
    hours_watched DECIMAL(4, 1), #DECIMAL 10진수의 정수, (a,b) a개 숫자를 쓰겠다 b 허용 소수 
    FOREIGN KEY(user_id) REFERENCES users(user_id)  #users테이블은 참조의 대상 - 부모테이블 자식요소는 이걸 빌려다 쓰려고 하는 것/ FOREIGN KEY~참조를 해오려는 값 REFERENCES : 참고의 대상 user_id외부 키 매칭 
);


#두개의 테이블이 생성되어야함 
DESC watch_history;

INSERT INTO watch_history (watch_id, user_id, date_time, hours_watched) #date_time: 접속날짜 
VALUES
(101, 1, "2025-07-10", 5.5),
(102, 1, "2025-07-15", 3.0),
(103, 2, "2025-07-20", 7.0),
(104, 3, "2025-07-30", 2.5),
(105, 2, "2025-07-15", 4.0),
(106, 3, "2025-07-12", 6.5),
(107, 1, "2025-06-25", 1.0),
(108, 2, "2025-07-30", 2.0);

SELECT * FROM watch_history;

#특정 사용자의 영상 시청시간 기준 내림차순 

SELECT u.user_id, u.user_name, SUM(w.hours _watched) AS total_hours #u. user에서 가져온다는뜻 
FROM users AS u #컬럼명이 너무 길면 AS로 축약어 설정 가능
JOIN watch_history AS w ON u.user_id = w.user_id
WHERE w.date_time >= CURDATE() - INTERVAL 1 MONTH
GROUP BY u.user_id, u.user_name
ORDER BY total_hours DESC
LIMIT 10;
#users테이블 안에 컬럼을 조인시켜라 