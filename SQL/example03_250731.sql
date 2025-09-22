CREATE DATABASE IF NOT EXISTS school;
USE school; 
#테이블 만드는 첫번째 방법 
-- CREATE TABLE students(
-- 	id INT UNSIGNED NOT NULL AUTO_INCREMENT
--     PRIMARY KEY(id)
-- );

#테이블 만드는 두번째 방법 
CREATE TABLE students(
	id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL, 
    age INT UNSIGNED, 
    grade VARCHAR(10)
);

DESC students;

-- INSERT INTO students VALUES(1, "강백호", 15, "8학년");

INSERT INTO students (name, age, grade) #뒤에 세미콜론 없으면 개행되도 연결되었다 생각함 
VALUES("서태웅" , 15, "8");

INSERT INTO students (grade, name, age) #순서를 우리가 바꿨기때문에 이렇게 넣어도 상관 없음 
VALUES("10", "채치수" , 17); 

SELECT * FROM students; #students에 들어가있는 값을 전체선택해와라 

INSERT INTO students (grade, name, age) #순서를 우리가 바꿨기때문에 이렇게 넣어도 상관 없음 
VALUES("9", "정대만" , 16);

INSERT INTO students (grade, name, age) #순서를 우리가 바꿨기때문에 이렇게 넣어도 상관 없음 
VALUES("8", "송태섭" , 15);

SELECT * FROM students;
SELECT name FROM students;
SELECT grade FROM students;
SELECT name, grade FROM students;

SELECT * FROM students WHERE age = 16; #= : 대입 연산자 age내에 16이라는 값을 대입  
SELECT * FROM students WHERE age != 15; #부정연산자1 16이라는 값 제외하고 주로 씀 
SELECT * FROM students WHERE age <> 15; #부정연산자2