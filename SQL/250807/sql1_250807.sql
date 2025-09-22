CREATE DATABASE IF NOT EXISTS bestproducts;
USE bestproducts;

DESC items;

SELECT COUNT(*) FROM items; # * 전체선택자 

SELECT * FROM items
LIMIT 10;

SELECT provider FROM items #이것만 쓰면 값이 무한으로 나옴 빅데이터에서는 
GROUP BY provider;
# 가설 : 베스트 랭킹에 등록되어 있는 약 1만개 이상의 업체들 가운데 
# 진짜 베스트 오브 베스트 업체라고 한다면, 베스트 랭킹 안에 약 
# 100개 정도의 자사 혹은 위탁상품을 가지고 운영하고 있지 않을까?

#count함수 + Where절 + group by사용 -> group by에 쓰면 이렇게 에러가 나옴 잘못된 예시 
SELECT provider FROM items 
WHERE COUNT(*) >= 100
GROUP BY provider;

#sum, max, min, avg, count등과 같은 집게 함수들은 절대 
#group by와 함께 WHERE절로는 사용 불가 
#해당 상황이 바로 HAVING절을 사용해야 하는 상황!! 
#결론 : GROUP BY와 집계함수는 WHERE절로는 절대 사용불가!!! 
#HAVING절의 위치는 반드시 GROUP BY뒤에 오면 됨!!!
SELECT provider, COUNT(*) FROM items 
GROUP BY provider HAVING COUNT(*) >= 100;

#GROUP BY설정을 했다고 해서 집계함수를 아예 사용 불가한건 X 
#WHERE절 안에 집게함수(sum, max, min, avg, count)를 사용하고자 할 떄에만 불가!!!

SELECT provider, COUNT(*) FROM items
WHERE
	provider != "스마일배송" AND #a != :좌항이 아니라면
    provider != ""
GROUP BY provider 
HAVING COUNT(*) >= 100 # 조건 HAVIG절은 자식개념/ 그룹뒤 오더앞
ORDER BY COUNT(*) DESC; #내림차순 정렬 