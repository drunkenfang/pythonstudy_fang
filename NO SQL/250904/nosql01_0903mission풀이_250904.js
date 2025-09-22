db.createCollection("reviews")
use  mission01

db.reviews.insertMany(
   [
      {
         customer_name: "김민지",
         product: "여름원피스",
         rating: 5,
         comment: "가볍고 시원해여", 
         date: ISODate("2024-07-15")
      },
      {
         customer_name: "이준",
         product: "여름원피스",
         rating: 3,
         comment: "디자인은 좋은데 늦게와요" ,
         date: ISODate("2024-06-20")
      },      
      {
         customer_name: "박서연",
         product: "남성 반팔 티셔츠",
         rating: 4.5,
         comment: "세탁후에도 형태가 잘 유지되서 좋아요" ,
         date: ISODate("2024-08-05")
      },      
      {
         customer_name: "이정재",
         product: "스니커즈",
         rating: 2,
         comment: "사이즈가 작게 나와서 교환했어요" ,
         date: ISODate("2023-09-10")
      },      
      {
         customer_name: "최유리",
         product: "스니커즈",
         rating: 5,
         comment: "가볍고 편해서 매일신어요" ,
         date: ISODate("2024-08-18")
      },
   ]
)

db.reviews.find()

db.reviews.find( //평점 4점 이상만 찾아옴 
  {rating: {$gte: 4}}
)

db.reviews.find(
    {product: {$eq: "스니커즈"}} //$eq생략 가능은함 
)

db.reviews.updateOne(
    {customer_name: "이준"},
    {$set: {comment: "배송이 빨라서 만족합니다. "}}
)

db.reviews.deleteMany(
    {date: {$lt: ISODate("2023-10-01")}} //ISODate : 형변환 함수
)

db.reviews.updateMany(
  {product: "여름원피스"},
  {$inc: {rating: 1}} //평점이 하나씩 증가됨 
)