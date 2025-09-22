-- 문제 
-- 3.Cash COW 상품 도출
-- 리뷰 수 상위 10%이면서 평균 평점 ≥ 4.3인 상품을 Cash COW로 정의하고, 카테고리별 상위 5개 상품을 추출해주세요.

-- 4.카테고리 벤치마크 뷰 생성
-- VIEW를 활용해 카테고리별 평점, 리뷰 수, Cash COW 수, 대표 코멘트, 대표 상품명을 종합한 가상 테이블을 만들어주세요.

use mission_datebase;

desc wconcept_products;


SELECT category, brand, name, rate_average, review_count
FROM (
  SELECT
    category,
    brand,
    name,
    rate_average,
    review_count,
    ROW_NUMBER() OVER (PARTITION BY category ORDER BY review_count DESC) AS r,
    COUNT(*)    OVER (PARTITION BY category)                             AS n
  FROM wconcept_products
  WHERE rate_average >= 4.3
) x
WHERE r <= CEIL(n * 0.10)
ORDER BY category, r DESC
LIMIT 5;