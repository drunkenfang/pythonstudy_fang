//로컬 컴퓨터 내 db목록 확인
show dbs

//특정 db에 접속 
use funcoding
use nosql01 //github명령어 - 레포지토리 

//특정 db안에 컬렉션을 보고자할 때 
show collections

//특정 컬렉션안에 데이터를 확인하고자 할 때 
db.test.find()

//특정db의 상태정보를 확인할때 
db.stats()

//특정db를 삭제하고자 할 때 => 주의해야할 사항 
//db가 삭제된다는 것은 당연히 db안에 있는 컬렉션도 삭제된다는 의미 
db.dropDatabase()

use funcoding

//특정 db > 컬렉션 삭제
db.test.drop()

//컬렉션 생성 -> CLI방식 vs GUI방식 
db.createCollection("test")

use funcoding

//컬렉션을 생성하는 두가지 방식 
/*
1) 특정 옵션 없이 단순 컬렉션 생성방식 
2) 별도의 옵션을 설정해서 컬렉션 생성 방식
- capped : true / false  true => 고정된 크기의컬렉션을 갖도록 하겠다는 의미 
- size : byte의 단위로 입력하게끔 되어있음 
- 2진수로 데이터를 처리 => 2진법 => 데이터 처리 저장 단위 최소 단위
- bit
- 1byte = 8bit
- 1kb = 2^10 = 1024
1 x 1000
- 1mb = 1 x 1024 x 1024 = 1,048,576 bytes
- 5mb = 1 x 1024 x 1024 = 5,242,880 bytes

- max : 해당 컬렉션 안에 저장할 수 있는 데이터 (*= 문서), 몇개의 문서를 허용할 것인가
- autoIndexId : true => 모든 문서를 생성할 때마다 _id필드에 대한 값을 자동으로 설정할 것인가
*/

db.createCollection("log", {
    capped: true,
    size: 5242880,
    max: 5000
})

db.createCollection("test", )

db.log.isCapped()
db.test.isCapped()

//이미 생성된 컬렉션 이름을 수정하고자 할 때 
db.log.renameCollection("test01")

//db > collection > document
/*
SQL : 
INSERT INTO tablename(field name) VALUES (value);

NoSQL : 
db.collectionname.insertOne(
    {
        name: "David",
        age: 20,
        status: "pending"
    }
)

db.collectionname.insertMany(
    [
        {subject: "coffee", author: "abc", views" 50},
        {subect : "shopping", author : "def", views:100}
    ]
)
*/

db.createCollection("users")

db.users.insertOne(
    { subject: "coding", author: "funcoding", views: 50 }
)

//해당 컬렉션 내부에 있는 값을 확인하고자 할 때 
db.users.find()

// 해당 컬렉션 내부에 여러개 문서를 동시에 입력 
db.users.insertMany(
    [
        { subject: "coffee", author: "xyz", views: 50 },
        { subject: "Coffee Shopping", author: "efg", views: 5 },
        { subject: "baking a cake", author: "abc", views: 90 },
        { subject: "baking", author: "xyz", views: 90 },
        { subject: "coffe", author: "xyz", views: 100 },
    ]
)


//No-SQL구문/문법은 SQL대비 상대적으로 유연한 문법체계를 가지고 있음
//{subject: "coffe", author: 123, views: "zyt"}

//SQL내 Schema를 정의했던 것 처럼, NoSQL에서도 사전에 Schema Validation유효성 기능 설정 
db.createCollection("users2", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["subject", "author", "views"],
            properties: {
                subject: {
                    bsonType: "string",
                    description: "must be a string and is reqired"
                },
                author: {
                    bsonType: "string",
                    description: "must be a string and is reqired"
                },
                views: {
                    bsonType: "int",
                    description: "must be a string and is reqired"
                },
            }
        }
    },
    validationAction: "error"
})


db.users.drop()


//users컬렉션 생성
//다음과 같은데이터를 삽입
/*
컬렉션 내 size는 100000로 생성 
name, age, address키 
david, 45, "서울"
dave 25, "경기도
Andy 50, "골프", "경기도"
kate, 35, "수원시"
Brown, 8
*/

//users생성
//셀프문제풀이
db.createCollection("users")

//데이터 생성 
db.users.insertMany(
    [
        { name: "David", age: 45, adress: "서울" },
        { name: "Andy", age: 50, adress: "경기도", hobby: "골프" },
        { name: "Kate", age: 35, adress: "" },
        { name: "Brown", age: 8 },

    ]
)

db.users.find()
//선생님문제풀이
db.createCollection("users-teacher", {
    capped: true, size: 100000
})


db.users.insertMany(
    [
        { name: "david", age: 45, adress: "서울" },
        { name: "dave", age: 25, adress: "경기" },
        { name: "andy", age: 50, hobby: "골프", adress: "경기" },
        { name: "kate", age: 35, adress: "수원시" },
        { name: "brown", age: 8 },

    ]
)


//find() : 해당 컬렉션 안에 있는 모든 데이터를 읽기 위한 목적함
db.users.find()

/*
만약, 특정 조건에 해당되는 값을 찾아오고 싶다면? 

SQL : SELECT * FROM users;
NoSQL : db.users.find()

SQL : SELECT _id, name, address FROM users
NoSQL : db.users.find({}, {name: 1, addrsss: 1, _id: 1})
> truthy, falsy : python => 0/1
> {} : 직접입력 삽입한 값 뿐만 아니라 자동적으로 내장되어있는 값까지 모두 찾아온다는 의미 = all
> {특정값을 입력} : 조건

SQL : SELECT name, address FROM users
NoSQL : db.users.find({}, {name:1, address: 1, _id: 0})

SQL : SELECT * FROM users WHERE address = "서울";
NoSQL : db.users.find({address: "서울"})

*/

// findOne() :  매칭되어지는 한 개의 document문서를 검색해서 찾아온다 <-> find() : full

// 어떤 쿼리의 조건을 의미하는 명칭 : query criteria (*기준) 

/*

db.users.find(
  {age: {$gt: 18}}, -> query criteria / 조건 혹은 모든값 
  {name: 1, address: 1} -> projection / 필드
).limit(5) -> cursor

*/


// users Collection에서 Dave인 문서의 name, age, adress, _id 출력한다면?
//셀프문제풀이
//db.users.find(
//  {age: {}, name{}, adress{}, _id{}}, 
//).limit(1)

//선생님문제풀이
//dave라는 문서가 필요 -> 아까 name에 만든 
db.users.find(
    { name: "Dave" }, //조건
    { name: 1, age: 1, adress: 1 }
)

db.users.find(
    { name: "Kate" },
    { name: 1, age: 1, _id: 0 }
)

//비교연산자
/*
$eq : = 동일
$gt : > 초과
$gte : >= 이상 
$lt : <
$lte : <= 이하 
$nin :  해당요소가 내부에 들어가는가 (X)
$in : 특정 값을 갖고있다 => 포함하고 있다  (*배열의 자료형태->복수의 값을 기준으로 검색)

SELECT * FROM users WHERE age > 25;
db.users.find({age: {$gt : 25}}) 

SELECT * FROM users WHERE age < 25;
db.users.find({age: {$lt : 25}}) 

SELECT * FROM users WHERE age > 25 AND age <= 50;
db.users.find({age: {$lte : 50, $gt: 25}}) 

*/

use users-teacher
db.users-teacher.find()
db.getCollection("users-teacher").find()

db.getCollection("users-teacher").find(
    { age: { $lt: 25 } }
)

db.getCollection("users-teacher").find(
    {age: {$gt: 25, $lte: 50}}
)

db.getCollection("users-teacher").find(
    {age: {$in:[45, 50]}}
)


db.getCollectionNames()    

use funcoding
//age가 20보다 큰 문서의 name 만출력 
//age가 50이고 address가 경기도인 문서 namespace
//age가 30보다 작은 문서의 name과 age출력 

db.getCollection("users-teacher").find({})
use users-teacher
db.getCollection("users-teacher").find(
    { age: { $gt: 20 } }
)

db.createCollection("users-teacher", {
    capped: true, size: 100000
})


db.users.insertMany(
    [
        { name: "david", age: 45, adress: "서울" },
        { name: "dave", age: 25, adress: "경기" },
        { name: "andy", age: 50, hobby: "골프", adress: "경기" },
        { name: "kate", age: 35, adress: "수원시" },
        { name: "brown", age: 8 },

    ]
)

db.users.find(
    { age: { $gt: 20 } }
)

db.users.find(
    { age: { $eq: 50 }, address: "경기도", name: 1}
)

//선생님 문제풀이
db.users.find(
    {age: {$gt: 20}},
    {name: 1, _id: 0}
)

db.users.find(
    {age: {$eq: 50}, address: "경기도"},
    {name: 1, _id: 0}
)

db.users.find(
    {age: 50, address: "경기도"},
    {name: 1, _id: 0}
)


db.users.find(
    {age: {$lt: 30}},
    {name: 1, age: 1, _id: 0}
)

//논리연산 문법 
/*

SQL : SELECT * FROM users WHERE address = "서울" AND age = 45;
NoSQL:
db.users.find(
   {$and: [{address: "서울"}, {age: 45}]}
   
SQL : SELECT * FROM users WHERE address = "경기도" OR age = 45;
NoSQL:
db.users.find(
   {$or: [{address: "경기도"}, {age: 45}]}
)

SQL : SELECT * FROM users WHERE address = "경기도" OR age = 45;
NoSQL:
db.users.find({age: {$not: {$eq: 45}}})-> eq생략 불가
db.users.find({age: {$ne: 45}})   -> ne생략 가능 
 
*/

db.users.find(
  {$and: [{address: "서울"}, {age: 45}]}
)

// name이 brown이거나, age가 35인 모든 값 출력! 
// 셀프 문제풀이
db.users.find(
   {$or: [{name: "brown"}, {age: 35}]}
)

//선생님 문제풀이
db.users.find(
    {$or: [{name: "brown"}, {age: 35}]}
)

//이런 값은 없음
db.users.find(
    {name: "Da"}
)

///를 붙이면 포함된 값이 나옴 -> 
//정규표현식 -> 어떤 특정 문자열을 찾아오도록 설정 => 패턴 
//해당 패턴에 부가적으로 옵션 -> 플래그
//SELECT * FROM users WHERE name like "%Da%"
db.users.find(
    {name: /da/}
)

//$regex 정규표현식 -> 원래는 써주는게 정석
db.users.find(
    {name: {$regex:/da/}}
)

/*

name 키 (*필드명) > 값이 "Da"로 시작하는 모든 문서를 찾아라!!!
db.users.find(
    {name: {$regex: /^Da/ }} 대괄호 내에 ^가 들어가면 not이라는 의미
)

db.users.find(
    {name: /^Da/}
)

*/

// 정렬 (sort)

/*
SELECT * FROM users WHERE address = "경기도"
ORDER BY age ASC

db.users.find(
    {address: "경기도"}
).sort({age: 1})

db.users.find(
    {address: "경기도"}
).sort({age: -1})

*/

db.users.find(
    {address:"경기도"}
).sort({age: -1})

//현재 컬렉션 내 문서의 개수를 확인하고자 할 때 : count()
db.users.find().count() // 정석적인 구문
db.users.count()

//현재 컬렉션 내 필드 존재 여부로 문서 개수 확인하고자 할 때 : $exists => 속성 
//$가 붙어있다는 것은 NoSQL 문법에서 예약어로 사용되고 있다. 
//$가 붙어있는 예약어 중에서 연산자, 속성 

db.users.count(
   {address:{$exists:true}}
)


db.users.find({address:{$exists:true}}).count()
db.users.count({address:{$exists:false}}).count()

//중복제거 : distinct *sql문법과 동일 
/*
SQL: SELECT DISTINCT(address) FROM users;
No SQL: db.users.distinct("address")

결과값이 같은 비슷한 구문!!!
db.users.findOne()
db.users.find().limit(1)

*/
db.users.find()

db.users.distinct("adress")
db.users.find()


//이미 생성된 컬렉션 안에 신규값을 추가!!

db.users.insertMany( //복수의 값 추가- 배열의 형태로 줬기때문에 테이블이 값이 아니라 테이블 내에 별도로 확인해야하는 중첩테이블 생성 - 추가하는 데이터가 가변적으로 미정일때 필터링없이 받아줌
   [
     {name: "유진", age: 25, hobbies: ["독서", "영화", "요리"]},  //취미가 여러개인 사람 
     {name: "동현", age: 30, hobbies: ["축구", "음악", "영화"]},  
     {name: "혜진", age: 35, hobbies: ["요리", "여행", "독서"]}
   ]
)


// $all : 배열 자료구조를 갖고 있는 필드에서 조건에 충족되는 모든 값을 문서를 찾아옴
db.users.find(
    {hobbies: {$all: ["축구", "음악"]}}  //조건은 {}로 표현
)

//SQL : SELECT * FROM users WHERE hobbies LIKE "%축구%" AND "%음악%"

//Document 수정 
/*
1) updateOne(*정석)// update
- 매칭되는 1개의 문서를 업데이트 할 때 사용 

2) updateMany
- 매칭되는 모든 문서를 업데이트 할 때 사용 

db.users.updateMany(
  {age: {$gt: 25}}, -> 이 조건에 충족한다면 
  {$set: {address: "서울"}} -> address값을 서울로 세팅해라 
)

SQL : UPDATE users SET address = "서울" WHERE age > 25;

*/


//age가 40보다 큰 문서의 address를 "수원시"로 변경하기! 
//셀프문제풀이
db.users.updateMany(
  {age: {$gt: 40}},
  {$set: {address: "수원"}} 
)

//선생님문제풀이
db.users.updateMany(
    {age: {$gt: 40}},
    {$set: {address: "수원시"}}
)

db.users.find()

db.users.updateOne( //하나의 필드값만 변령 
    {name: "유진"},
    {$set: {age: 26}}
)

//특정조건에 부합하는 경우, 통으로 문서를 대체(*replace하는 구문