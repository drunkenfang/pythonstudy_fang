-- 미션 예제풀이 - 8월 28일 
/*
미션 0828
문제1. sakila DB의 “영화 대여 내역”을 바탕으로 다음 항목을 모두 출력하는 SQL 쿼리문을 작성해주세요.
고객별 대여 순위, 이전 대여와의 간격, 다음 대여와의 간격,고객별 첫 번째 및 마지막 대여 일자, 고객별 대여 건의 백분위 순위 및 누적분포, 고객별 대여 내역의 3개 그룹 분할, 분할된 그룹 내 대여날짜 기준 오름차순 정렬
위 항목들을 customer_id, rental_date와 함께 “모두 포함하여 출력”하는 SQL 쿼리를 작성해주세요.
*/


#내가찾아야할 값 
#영화 대여 내역-> rental
#고객별 대여순위 
#이전대여와의 간격 날짜 timediff(rental_date-lead(rentaldate))
#고갞별 첫번찌 대여일자 / 마지막 대여일자 first value/last value parition by customer id 
#고객별 대여 건의 백분위 순위 및 누적분포 percent rank / count(rental_id) parition by customer id as rentalrank
#고객별 대여 내역의 3개 그룹 분할, 분할된 그룹 내 대여날짜 기준 오름차순 정렬 ntile(3) partion(count(rental_id) rentalrank order by rentaldate asc


-- 선생님 문제풀이
-- 테이블 파악 - rental - 어지간한 필드값 다있음 
-- 1.어떤 고객이 며칠에 렌탈해갔나를 먼저 파악 
SELECT
	rental_id, 
	customer_id, 
    rental_date
FROM rental;


-- 2.'고객별' rental데이터 순 -> customer_id순 

WITH rental_data AS(
	SELECT
		rental_id, 
		customer_id, 
		rental_date,
		ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY rental_date) AS rental_rank, #고객별 렌탈 순위 - 윈도우 함수사용  
		LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS previous_rental_date, #이전 대여  lag 윈도우 함수 LAG(rental_date) -> 기준값 인자값 / 최초 데이터면 이전 데이터는null값 나옴 
		LEAD(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS next_rental_date, #다음 대여 
		FIRST_VALUE(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS first_rental_date, #첫번째 대여일자 
		LAST_VALUE(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date 
			ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_rental_date, #마지막 대여일자
		PERCENT_RANK() OVER (PARTITION BY customer_id ORDER BY rental_date) AS rental_percentile_rank,  #백분위순위 - 렌탈날짜 기준 오름차순
		CUME_DIST() OVER (PARTITION BY customer_id ORDER BY rental_date) AS rental_cumulative_dist, #누적분포 - 렌탈날짜 기준 오름차순
		NTILE(3) OVER (PARTITION BY customer_id ORDER BY rental_date) AS rental_group #그룹 3등분쪼개기- 렌탈날짜 기준 오름차순
	FROM rental
),
rental_intervals AS( #with절 데이터 참조해서 이전, 다음대여 간격 구하기  
	SELECT
		rental_id,
        customer_id, 
		rental_date,
        rental_rank,
        first_rental_date,
        last_rental_date,
        rental_percentile_rank,
        rental_cumulative_dist,
        rental_group,
        DATEDIFF(rental_date, previous_rental_date) AS previous_rental_gap,
		DATEDIFF(next_rental_date, rental_date) AS next_rental_gap
	FROM rental_data
),
grouped_rental_rank AS(
	SELECT
		rental_id,
        customer_id, 
        rental_date,
        rental_group,
        ROW_NUMBER() OVER (PARTITION BY customer_id, rental_group ORDER BY rental_date) AS group_rental_rank
    FROM rental_data
)
SELECT
	R.customer_id,
    R.rental_date,
    R.rental_rank,
    R.previous_rental_gap,
    R.next_rental_gap,
    R.first_rental_date,
    R.last_rental_date,
    R.rental_percentile_rank,
    R.rental_cumulative_dist,
    G.group_rental_rank
FROM rental_intervals R
JOIN grouped_rental_rank G USING(rental_id);
