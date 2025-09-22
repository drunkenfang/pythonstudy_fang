db.createCollection("users") //users컬렉션 생성 

//만드는 document 자체가 하나의 행 -> 테이블이 없어서  cf sql DML문법 
db.users.insertOne( 
    {subject: "coding", author: "david", views: 50} //객체형태 -> acknowledged : 값들어갔다  insertedid : 들어간 데이터 
)//별도로 index창을 통해 데이터 볼수 있음 


//data find함수 ->  어떻게 데이터가 생겼지 확인 가능 
db.users.find()

//sql과 비교 - sql 최초 DB생성 -> Table -> 컬럼명 > 필드값 정의 
// no sql - document문서기반 -> json형태 NoSQL schema라는 개념이 없어서 필드값, 자료형 정의 안됨. 
//그래서 하나의 행 역할을 하는 애들을 '객체'의 형태로 넣음 즉 sql의 필드 = 딕셔너리 key값 
//객체 선언하고 no : "1" /title: "ABC", amount:"100" -> 원하는 형식으로 자료형 입력하면 자연스럽게 해당 형으로 인식 ex.date - 2025-08-29