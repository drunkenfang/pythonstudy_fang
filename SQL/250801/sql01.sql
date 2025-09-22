USE school; #school이라는 폴더에 들어가라는 명령문
DESC students;
SELECT * FROM students; #My sql은 단축키가 없음 

ALTER TABLE students modify column
age VARCHAR(20);

UPDATE students SET age = "15세" WHERE id = 1;
UPDATE students SET grade = "8학년" WHERE id = 1;

UPDATE students SET age = "17세" WHERE id = 3;
UPDATE students SET age = "16세" WHERE id = 4;
UPDATE students SET age = "15세" WHERE id = 5;

SELECT name From students; #;도 연산자. 꼭 넣어줘야 해당 구문이 종결되어다고 뜸 
SELECT name, age From students; #name & age두개 속성값
SELECT * FROM students WHERE age = "16세"; #where 특정 조건에 부합한다
SELECT * FROM students WHERE age != "16세"; #!= where 특정 조건 부합하지 않는 조건
SELECT * FROM students WHERE age <> "16세";
SELECT * FROM students WHERE age > "16세";
SELECT * FROM students WHERE age <= "15세";
#문자연산자이지만 비교연산자 사용할 수 있는 이유-> 모든 문자열은 사실 정수로 치환가능 바이너리 코드로 인식하기 때문에 / 다만 형변환을 안하면 더하는 식의 연산은 가능한데 '세'상테에서 더하는건 어렵 

SELECT * FROM students WHERE grade != "10학년";

#WHERE절의 조건 두가지 이상 쓰는법 AND/ 가독성을 위해 중간에 엔터쳐서 개행해도 됨 
SELECT * FROM students WHERE age >= "15세" 
AND grade = "10학년"; 
#or연산자 -> 두 조건중 하나 이상이 참이면 성립 
SELECT * FROM students WHERE (age <= "16세") 
or (grade = "8학년"); 

SELECT * FROM students
WHERE name = "강백호"; 

SELECT * FROM students
WHERE name Like "%태%"; # %는 0개녀도 되고, 1개 여도 된다 / Like ~처럼/%태% 가운데 태만 있는 사람만 찾아오기 -> %는 변수. 정규표현식 같은 느낌  %는 0개녀도 되고, 1개 여도 된다 

SELECT * FROM students
WHERE name Like "_태__"; # %보다 엄격하게 일치하는 데이터를 찾아오고자 할 때. _ 는 무조건 _갯수만큼 글자가 나와야함  

SELECT * FROM students
WHERE name Like "___"; #이름 세글자인 사람 다 찾아오기