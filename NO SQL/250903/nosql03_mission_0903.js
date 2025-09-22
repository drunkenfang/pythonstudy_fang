use funcoding
db.createCollection("mission_0903")

/*미션 
2) 과제 단계
데이터 삽입 (Insert)
고객 리뷰 10개를 reviews 컬렉션에 저장하세요.각 리뷰 문서는 customer_name, product, rating, comment, date 필드를 포함해야 합니다.

데이터 조회 (Find)
별점(rating)이 4점 이상인 리뷰만 조회하세요.
특정 제품(product)의 리뷰만 필터링하세요.

데이터 수정 (Update)
한 고객의 리뷰 코멘트를 "배송이 빨라서 만족합니다"로 수정하세요.
특정 제품의 리뷰 별점을 일괄적으로 +1 해보세요.

데이터 삭제 (Delete)
오래된 리뷰(date 기준 1년 이상 지난 것)를 삭제하세요.
3) 10개의 raw data는 임의로 생성하시되, 위 문제를 해결할 수 있도록 생성해주세요!!
*/

//데이터 삽입
//3) 10개의 raw data는 임의로 생성하시되, 위 문제를 해결할 수 있도록 생성해주세요!!
db.mission_0903.find()

db.mission_0903.insertMany(
    [
        { customer_name: "피카츄", product: "와인", rating: 5, comment: "조아용", date: "2025-08-01" },
        { customer_name: "라이츄", product: "맥주", rating: 3, comment: "그냥그래용", date: "2024-08-02" },
        { customer_name: "파이리", product: "소주", rating: 1, comment: "별루에용", date: "2024-08-03" },
        { customer_name: "꼬부기", product: "맥주", rating: 1, comment: "별루에용", date: "2024-08-04" },
        { customer_name: "버터풀", product: "막걸리", rating: 4, comment: "조아용", date: "2025-08-05" },
        { customer_name: "야도란", product: "와인", rating: 3.5, comment: "젛아용", date: "2025-08-06" },
        { customer_name: "고라파덕", product: "맥주", rating: 3, comment: "그냥그래용", date: "2025-08-07" },
        { customer_name: "잠만보", product: "소주", rating: 5, comment: "조아용", date: "2025-08-08" },
        { customer_name: "우츠동", product: "소주", rating: 5, comment: "조아용", date: "2025-08-09" },
        { customer_name: "메타몽", product: "맥주", rating: 4, comment: "조아용", date: "2025-08-10" }
       
    ]
)


//데이터 조회 - 별점(rating)이 4점 이상인 리뷰만 조회하세요.
db.getCollection("mission_0903").find(
    {rating: {$gte: 4}}
)

//데이터 조회 - 특정 제품(product)의 리뷰만 필터링하세요.
db.getCollection("mission_0903").find(
    {product: {$eq: "맥주"}}
)

//데이터 수정 (Update) 한 고객의 리뷰 코멘트를 "배송이 빨라서 만족합니다"로 수정하세요.
db.mission_0903.updateOne(
  {customer_name: "야도란"},
  {$set: {comment: "배송이 빨라서 만족합니다"}} 
)
//특정 제품의 리뷰 별점을 일괄적으로 +1 해보세요.
db.mission_0903.updateMany(
  {product: "와인"},
  {$inc: {rating: 1}} 
)

//데이터 삭제 (Delete) 오래된 리뷰(date 기준 1년 이상 지난 것)를 삭제하세요.
db.mission_0903.deleteOne(
  {comment : ""},
  {date: {$lt: ISODate("2024-09-03")}}
)
