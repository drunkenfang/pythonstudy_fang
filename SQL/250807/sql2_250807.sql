DESC ranking;
DESC items;

SELECT * COUNT(*) FROM items; #10201
SELECT * FROM ranking
LIMIT 1000;

SELECT * FROM items
INNER JOIN ranking ON ranking.item_code = items.item_code  #on전치사 
WHERE ranking.main_category = "ALL"; #groupby쓴적 없어서 쓸수 있음 

#에러가 발생하는 주요원인 => ON뒤에 어떤 테이블에서 값을 찾아왔는가!!!
SELECT * FROM items
JOIN ranking 
ON item_code = item_code  #on전치사 
WHERE ranking.main_category = "ALL";

#만약 조건절에서 설정한 데이터값이 특정 테이블에서만 사용하는 경우, 테이블 언급 생략 
SELECT * FROM items AS A #items=>A로 대체
JOIN ranking AS B #ranking=>B로 대체
ON B.item_code = A.item_code  #on전치사 
WHERE B.main_category = "ALL"; #groupby쓴적 없어서 쓸수 있음 

#관습적으로 특정 테이블을 생략해서 키워드를 입력 => 해당 테이블의 첫단어를 사용!! ex)item->i
SELECT * FROM items IT #items=>A로 대체
JOIN ranking RA 
JOIN idol ID
ON RA.item_code = IT.item_code  #on전치사 
WHERE main_category = "ALL"; #groupby쓴적 없어서 쓸수 있음 어차피 main_category라는 값은 item테이블에만 있어서 생략해도 됨 

SELECT title FROM items I#items=>A로 대체
JOIN ranking R 
ON R.item_code = I.item_code  #on전치사 
WHERE main_category = "ALL"; #groupby쓴적 없어서 쓸수 있음 어차피 main_category라는 값은 item테이블에만 있어서 생략해도 됨 

#메인카테고리 ALL에서 판매자별 베스트상품 갯수를 출력해주세요 
#1.출력대상 찾아보기 -> 메인카테고리 판매자별(조건) 베스트상품/갯수 
#셀프 문제풀이 
DESC items;
DESC ranking;

SELECT item_code COUNT(*) FROM item
JOIN ranking 
WHERE main_category = "ALL" AND max(item_ranking) 
ORDER BY; 

#선생님 문제풀이
#출력의 대상이 누구인가? '판매자' - provider-item 
#item에서 provider조건 
SELECT provider FROM items
#랭킹과 조인 
JOIN ranking
ON ranking.item_code = items.item_code #ranking, items테이블 내 없는 칼럼 조인- 랭킹테이블에ㅓㅅ 갖고 와야하기 때문에 하나의 테이블로 연결
WHERE ranking.main_category = "ALL" #메인카테고리가 all과 같아야한다는 조건 
GROUP BY provider
ORDER BY count(*) DESC;

SELECT provider, COUNT(*) FROM items
JOIN ranking R 
ON R.item_code = I.item_code #ranking, items테이블 내 없는 칼럼 조인- 랭킹테이블에ㅓㅅ 갖고 와야하기 때문에 하나의 테이블로 연결
WHERE R.main_category = "ALL" #메인카테고리가 all과 같아야한다는 조건 
GROUP BY provider
ORDER BY count(*) DESC;

# 메인 카테고리가 "패션의류"
# 패션의류 전체 베스트상품에서 판매자별 베스트상품 갯수가 5이상인 판매자와 
# 베스트상품 갯수가 5이상인 판매자와 해당 베스트상품 갯수 출력!! -> 이 문제 전제조건임 베스트상품이
# 셀프 문제풀이
# 판매자 -> items 메인카테고리 -> ranking / item 베스트상품 
DESC items;
DESC ranking;

#선생님문제풀이
#1. 메인카테고리 확인 - 랭킹 내 메인 카테고리 값 전부 확인 
SELECT main_category FROM ranking; 
#1.1 중복된값 제거하고 항목만 
SELECT DISTINCT main_category FROM ranking; 
#2. 판매자 / 메인카테고리 전제조건 -> 테이블 합치기 
SELECT provider, COUNT(*) FROM items 
JOIN ranking
ON ranking.item_code = items.item_code
#3. 메인카테고리가 패션의류와 같다는 전제조건 하에서 
WHERE main_category = "패션의류"
#판매자리스트
GROUP BY provider 
#베스트상품 갯수 5이상 판매자
HAVING COUNT(*) >= 5
#내림차순 
ORDER BY COUNT(*) DESC;

# 메인 카테고리가 신발/잡화 
# 판매자별 상품갯수가 10개 이상인 판매자명 & 상품갯수 출력!! 
SELECT DISTINCT main_category FROM ranking; 
#셀프문제풀이
SELECT provider, COUNT(*) FROM items 
JOIN ranking
ON ranking.item_code = items.item_code
WHERE main_category = "신발/잡화"
#판매자명
GROUP BY provider 
#판매 갯수 10이상 판매자
HAVING COUNT(*) >= 10
#내림차순 
ORDER BY COUNT(*) DESC;

#선생님 문제풀이 -> O
SELECT provider, COUNT(*) FROM items 
JOIN ranking
ON ranking.item_code = items.item_code
#3. 메인카테고리가 패션의류와 같다는 전제조건 하에서 
WHERE main_category = "신발/잡화"
#판매자리스트
GROUP BY provider 
#베스트상품 갯수 5이상 판매자
HAVING COUNT(*) >= 10
#내림차순 
ORDER BY COUNT(*) DESC;

#메인 카테고리가 화장품/헤어
#해당 카테고리 내 평균, 퇴대, 최소 할인 가격을 출력해주세요 
#셀프문제풀이 1. 화장품/헤어 카테고리내 상품리스트 -> 조건으로 평균/최대/최소 할인 가격 뽑는데 가격은 item에 있으니 합쳐줄것 
SELECT title, COUNT(*) FROM items
JOIN ranking
ON ranking.title = items.title;


#선생님 문제풀이
#카테고리 기준의 값 출력 inner join
#FROM items: items테이블의 데이터 출력 / 
#AVG(dis_price)상품가격의평균 MAX(dis_price)상품가격 최대  MIN(dis_price)상품가격 최소
SELECT 
	AVG(dis_price),
    MAX(dis_price),
    MIN(dis_price)
FROM items
JOIN ranking #랭킹 테이블과 합쳐라 
ON items.item_code = ranking.item_code #공통의 컬럼 기준으로 
WHERE main_category = "화장품/헤어"; #추출하는 범위의 조건

#66걸즈 마케터 혹은 MD
#지그재그 -> 리뷰 크롤링 -> #가성비 #저렴 #경제적 
#크롤링 -> 지그재그 -> 주요인기상품 및 카테고리 상품명 & 상품가격 & 할인가격 크롤링 
#MySQL -> 평균//할인//최대할인  
