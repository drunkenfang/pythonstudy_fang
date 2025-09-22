#1. 각 고객별 결제 금액에 따른 순위를 출력해주세요.
#고객ID, 렌탈ID, 고객의 결제 금액에 따른 순위
#순위를 출력할때 동일한 값이 있을 경우 순위를 부여하고, 다음 순위는 건너 뛰지 않습니다. dense rank
-- 셀프문제풀이
select
	cusotmer_id,
    rental_id,
    
    dense_rank() as ranking  
from rental
join payment;


-- 선생님문제풀이
select
	customer_id, rental_id, amount,
    DENSE_RANK() OVER
		(PARTITION BY customer_id ORDER BY amount DESC) AS amount_rank
from payment;

-- 2. 고객별 대여 날짜 시간 순(*오름차순)으로 정렬 후 아래 내용을 출력해주세요.
-- 고객id, 렌탈id, 대여날짜 시간, 해당 대여 날짜 시간을 기준으로 다음 대여날짜 시간 
-- 셀프문제풀이 -> 문제에서 다음대여날짜 시간을잘못 파악
select
	customer_id,
    rental_id,
    rental_date,
    DENSE_RANK() OVER (partition by  customer_id  order by rental_date asc) as customer_rental_rank
from customer C
join rental R using(customer_id);


-- 선생님문제풀이
SELECT
	customer_id, rental_id, rental_date,
    LEAD(rental_date) OVER #다음행의 값 Lead윈도우 함수로 파악 
		(PARTITION BY customer_id ORDER BY rental_date) AS next_rental_date
FROM rental;


-- 3.각 등급별로 대여기간이 가장 긴 영화의 제목을 출력하세요
-- 셀프문제풀이
SELECT
	title,
	DISTINCT rating (PARTITION BY rating ORDER BY rating) AS renral_duration_rating
FROM film; 

-- 선생님 문제풀이
-- 등급을 부분집합으로 잡고 rental_duration을 정렬 기준으로 - 내림차순 
SELECT
	DISTINCT rating, #중복값 제거
	first_value(title) OVER
		(partition BY rating ORDER BY rental_duration DESC) #내림차순 정렬 ORDER BY rental_duration DESC
        AS longest_rental_movie
FROM film;

-- 4. 각 고객을 (활동상태가 높은 순으로 정렬)하고, 이를 기준으로 (3개의 그룹)으로 나누세요
-- 그룹 내 고객의 순서를 customer_id가 낮은 순으로 정렬해주세요.
-- ★정렬후 행번호를 매겨주세요
-- customer_id, first_name, last_name, active, active_group, group_row_number
use sakila;

SELECT
	customer_id,
    first_name,
    last_name,
    active(partition by customer_id order by active DESC),
    ntile(3) over (partition by customer_id order by active DESC) as active_group,
	ROW_NUMBER() OVER (PARTITION customer_id ORDER BY active_group) AS row_numbersas group_row_number
FROM customer;


-- 선생님 문제풀이
-- 서브쿼리/파티션 -> 문제와 문장을 보면 ~가 되어져있는 거에서 ~를 하고 다시 ~할거야 라는 구조? / 두개중 하나 !! 

WITH RankedCustoemrs AS ( -- 임시테이블 생성
	SELECT
		customer_id, first_name, last_name, active, 	-- active 그룹화 되어야할 대상 
		NTILE(3) OVER (ORDER BY active DESC) AS active_group     -- 정렬조건은 order by active
FROM customer
) 
SELECT
	customer_id, first_name, last_name, active, active_group, 	-- active 그룹화 되어야할 대상 
    ROW_NUMBER() OVER (PARTITION BY active_group ORDER BY customer_id) #그룹속에서 어떤 넘버를 기준으로 만들꺼냐 
						AS group_row_number
FROM RankedCustomers;
    
 
 #5. 영화 대여 내역에서 고객별 대여순서 출력, 이전 대여와의 간격 (Day단위 기준) 정보 출력, 첫 번째 대여 일시 출력 
 # 위 3가지를 포함한 내용을 출력해주세요 
 # customer_id, rental_id, rental_date, prev_rental_gap, first_rental_date
SELECT
	customer_id, rental_id, rental_date, 
	ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY rental_date)
						AS rental_order,
	datediff( 
		rental_date,
		LAG(rental_date) OVER (partition by customer_id order by rental_date
	) AS prev_rental_gap,
	first_value(rental_date) OVER (partition by customer_id order by rental_date)
									AS first_rental_date
FROM rental;


-- 6. 각 고객의 결제금액에 따른 순위 (결제금액이 높은 순으로 정렬) 만약 동일한 값이 존재하는 경우,
-- 같은 순위를 부여하지만, 다음 순위는 건너뛰지 않는다를 출력 해주시고, 백분위 순위(결제금액이 높은 순으로 정렬) 출력
-- 2개 출력 
-- 셀프문제풀이
SELECT
	DENSE_RANK(P.amount) OVER(partition by C.customer_id ORDER BY P.amount DESC),
	percent_rank(P.amount) OVER(partition by C.customer_id order by P.amount DESC)
from customer C
join payment P USING(customer_id);

-- 선생님문제풀이
WITH payment_info AS(
	SELECT
		customer_id, sum(amount) as total_amount
	FROM payment
    GROUP BY customer_id
)
SELECT
	customer_id, total_amount,
    DENSE_RANK() OVER (ORDER BY total_amount DESC) AS total_amount_rank,
    PERCENT_RANK() OVER (ORDER BY total_amount DESC) AS total_amount_pct_rank
from payment_info;

-- 7.각 등급별로 영화를 대여기간에 따라, 4개의 그룹으로 나누고 각 그룹 내에서 
-- rental_duration이 번호를 매겨서 높은 순으로 영화를 출력해주세요 asc
-- film_id, title, rating, rental_duration, rental_duration_group, group_row_number
-- 셀프문제풀이 -> 문제에서구해야할 값을 조건 하나 빼먹음 
WITH Rentaldurationgroup AS ( -- 임시테이블 생성
	SELECT
		film_id, title, rating, rental_duration, -- 
		NTILE(4) OVER (ORDER BY rental_duration asc) AS rental_duration_group    --
FROM film
) 
SELECT
	film_id, title, rating, rental_duration, rental_duration_group, 	
    ROW_NUMBER() OVER (PARTITION BY rental_duration_group ORDER BY rental_duration asc) #그룹속에서 어떤 넘버를 기준으로 만들꺼냐 
						AS  group_row_number
FROM Rentaldurationgroup;



-- 선생님문제풀이
WITH FilmGroups AS (
	SELECT
		film_id, title, rating, rental_duration, -- 4개 그룹 film_id, title, rating, rental_duration
		NTILE(4) OVER (PARTITION BY rating ORDER BY rental_duration) -- '각 등급별로' -> 조건 영화를 대여기간 -> 정렬 
						AS rental_duration_group
	FROM film
)
SELECT
		film_id, title, rating, rental_duration, rental_duration_group,
		 ROW_NUMBER() OVER (PARTITION BY rental_duration_group ORDER BY rental_duration) --         rental_duration_group 내에서의 순번 
							 AS group_row_number
FROM FilmGroups;


-- 각 배우의 출연영화 수에 따른 누적 분포를 다음 정보와함께 출력해주세요 
-- actor_id, first_name, last_name, film_count, film_count_cume_dist(누적분포)
-- 셀프문제풀이
SELECT
	A.actor_id, A.first_name, A.last_name, 
    count(F.film_id) as film_count,
FROM actor A 
group by A.actor_id
JOIN film_actor FC USING(actor_id)
JOIN film F USING(film_id);

  cume_dist() OVER (partition by ;
  
  -- 선생님문제풀이
  -- 배우정보는 actor테이블 
WITH actor_film AS(
	SELECT
		A.actor_id, first_name, last_name,
		COUNT(*) AS film_count #actor_기준 출연영화수 집계
	FROM actor A
	JOIN film_actor FA USING(actor_id) #이과정은 맞음 
	GROUP BY A.actor_id #배우당 출연영화수 그룹핑, - 집계함수필요 
)
SELECT 
	actor_id, first_name, last_name, film_count,
    CUME_DIST() OVER (ORDER BY film_count) AS film_count_cum_dist
FROM actor_film;

