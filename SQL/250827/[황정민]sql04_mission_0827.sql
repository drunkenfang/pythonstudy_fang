-- 오늘의 미션 
-- Sakila DB를 참고해서, 가장 많은 영화를 대여한 고객
-- (*단,  가장 많은 영화의 기준 -> 동일한 영화를 반복해서 대여한 경우의 수는 제외, 
-- 오직 서로 다른 영화를 대여했다는 기준으로만) 을 찾아내고, 해당 고객이 대여한 영화 갯수를 찾아주세요. 
-- 또한 해당 고객이 대여한 영화가 가장 많이 속한 카테고리
-- (*단, 이때에는 동일한 영화를 반복해서 대여한 경우의 수도 포함)도 찾아주세요


USE sakila;
SELECT * FROM customer; #customer_id, #first_name+last 
SELECT * FROM rental; #customer_id, rental_id, inventory, rentaldate, rental id
SELECT * FROM inventory; #film_id, inventory_id
SELECT * FROM film; 
SELECT * FROM film_category; 
SELECT * FROM category; #category_id/name


-- 답안1 가장 많은 영화를 대여한 고객/customer table-customer_id/ 매출 payment - payment_id / customer_id

SELECT 
    concat(C.first_name, " ", C.last_name) customer_name,
    COUNT(DISTINCT F.title)  rental_frequency,
    max(CA.name) max_categroy
FROM customer C
JOIN rental R USING(customer_id)
JOIN inventory I USING(inventory_id)
JOIN film F USING(film_id)
JOIN film_category FC USING(film_id)
JOIN category CA USING(category_id)
GROUP BY C.customer_id, C.first_name, C.last_name
ORDER BY rental_frequency DESC, C.customer_id DESC
LIMIT 1;
