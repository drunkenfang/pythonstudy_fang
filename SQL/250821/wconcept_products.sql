-- 8월 21일 미션 
-- 3.Cash COW 상품 도출
-- 리뷰 수 상위 10%이면서 평균 평점 ≥ 4.3인 상품을 Cash COW로 정의하고, 카테고리별 상위 5개 상품을 추출해주세요.
-- 4.카테고리 벤치마크 뷰 생성
-- VIEW를 활용해 카테고리별 평점, 리뷰 수, Cash COW 수, 대표 코멘트, 대표 상품명을 종합한 가상 테이블을 만들어주세요.


CREATE DATABASE IF NOT EXISTS wconcept
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE wconcept;

  
DROP TABLE IF EXISTS wconcept_life_raw5;

CREATE TABLE wconcept_life_raw5 (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  category VARCHAR(100),
  brand    VARCHAR(200),
  name     VARCHAR(300),
  orgin_price      INT,
  final_price      INT,
  rate_average     DECIMAL(4,2),
  review_count      INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


LOAD DATA LOCAL INFILE 'C:\\Users\\user\\PythonBasic_v1\\SQL\\250820\\황정민_mission_products_wconcept5.csv'
INTO TABLE wconcept_life_raw5
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY '\\'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(category, brand, name, orgin_price, final_price , rate_average, creview_count);

-- 만약 줄바꿈이 \n 로 저장되었다면 위의 LINES 절을 다음처럼 바꾸세요:
-- LINES TERMINATED BY '\n'


SHOW VARIABLES LIKE 'local_infile';
SELECT @@local_infile;
SHOW VARIABLES LIKE 'secure_file_priv';