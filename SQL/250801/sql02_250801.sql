DESC students;
SELECT * FROM students;

#아래 구문은 students라는 테이블 내 모든 데이터의 name값을 변경! 
UPDATE students SET name = 'David';

UPDATE students SET name = '윤대협' 
WHERE id = 1;

UPDATE students SET age = '16세', grade = '9학년' 
WHERE id = 1;

UPDATE students SET age = '16세', grade = '9학년' 
WHERE name = '서태웅'; #where는 조건절 -> 조건절 매칭이 된다면 부합되는걸 찾아오고 값을 바꿔줌 #데이터는 ctrl + z로 못돌림 진짜 조심할것 

#아래구문은 students라는 테이블 내 모든 데이터를 Delete하겠다는 뜻! 
DELETE FROM students; 

DELETE FROM students
WHERE name = '서태웅'; #프라이머리키가 아니라 안먹음

DELETE FROM students
WHERE id = 2;

INSERT INTO students (name, age, grade)
VALUES("서태웅", "15세", "8학년");

DELETE FROM students
WHERE id = 4;

DELETE FROM students
WHERE id = 5;

DELETE FROM students
WHERE id = 9;

DELETE FROM students
WHERE id = 10;

#만약 ID값을 새롭게 재정렬을 하고싶다면? -> auto increment적용시 자동증가 기능이 있으나 이러면 id값 재정렬이 불가 
ALTER TABLE students AUTO_INCREMENT = 1;
#이런 경우는 아래처럼 수동으로 재정렬 하는 방식으로 해결. 따라서 auto increment 주의 해서 사용 
INSERT INTO students VALUES(2, "강백호", "15세", "8학년");