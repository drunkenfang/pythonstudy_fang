use sample_mflix

db.movies.find()

//2. 문제
//데이터 선별
//movies 컬렉션에서 영화 제작(*year)이 2010년 이상이고, 장르에 "Action"이 포함된 영화의 title, year, genres를 조회하세요.
db.movies.aggregate([
  { $match: 
      { year: 
          { $gte: 2010 }, genres: "Action" } 
      },
      { $project: 
          { _id: 0, title: 1, year: 1, genres: 1 } 
      }
])


//고객 데이터 추가
//새로운 고객 "홍길동"을 users 컬렉션에 추가하세요.
//이메일은 "hong@test.com", 관심 장르는 ["Action", "Comedy"]입니다.
db.users.insertOne({
  name: "홍길동",
  email: "hong@test.com",
  interests: ["Action", "Comedy"]
})

db.users.find()

//댓글 등록 및 수정
//comments 컬렉션에 "홍길동"이 "Action 영화 최고!"라는 댓글을 삽입하세요.
//이후 "홍길동"의 댓글 내용을 "Action 영화 진짜 재밌다!"로 수정하세요.
db.comments.find()

//truthy하다고 나오는데 테이블에서 해당 데이터가 안보입니다 ㅠ
db.comments.insertOne({
  name: "홍길동",
  text: "Action 영화 최고!"
})


//장르별 인기 분석
//movies 컬렉션에서 장르별 영화 수를 집계하고, 가장 많은 3개 장르를 출력하세요.
db.movies.aggregate([
  { $unwind: "$genres" },
  { $group: { _id: "$genres", count: { $sum: 1 } } },
  { $sort: { count: -1 } },
  { $limit: 3 }
])


//평점 기준 상위 영화
//movies 컬렉션에서 평점이 8.5 이상인 영화의 title, imdb.rating, year를 출력하고, 최신 영화 순으로 정렬하세요.
db.movies.aggregate([
  { $match: { "imdb.rating": { $gte: 8.5 } } },
  { $project: { _id: 0, title: 1, year: 1, "imdb.rating": 1 } },
  { $sort: { year: -1, "imdb.rating": -1, title: 1 } }
])


// 6.  사용자별 댓글 활동 분석
// comments에서 *사용자(email 기준)*별 총 댓글 수, 댓글 평균 길이를 집계하고, 
//총 댓글 수 내림차순 → 평균 길이 내림차순으로 정렬하여 상위 5명을 출력하세요. (편집됨) 
db.comments.find()

db.comments.aggregate([
  {
    $group: {
      _id: "$email",                           
      name: { $first: "$user" },               
      totalComments: { $sum: 1 },              
      avgLength: { $avg: { $strLenCP: "$text" } } 
    }
  },
  { $sort: { totalComments: -1, avgLength: -1 } }, 
  { $limit: 5 },                                       
  { $project: { _id: 0, email: "$_id", name: 1, totalComments: 1, avgCommentLength: 1 } }
])



//선생님 문제풀이 0904mission
use sample_mflix
//데이터 선별
//movies 컬렉션에서 영화 제작(*year)이 2010년 이상이고, 장르에 "Action"이 포함된 영화의 title, year, genres를 조회하세요.
//컬렉션조회
db.movies.find().limit(1)
db.users.find().limit(1)


db.movies.find(
    {year: {$gte: 2010}, genres: "Action"}, //year의 결과값 
    {_id: 0, title: 1, year: 1, genre: 1} //title, year, genre필드 찾아옴-> 내가하면 genre가 안나오는데??
)


db.movies.aggregate([  //aggregate문법 2010년 이상해에 있던 action장르 -> 비동기방식이라 aggregate가 속도면에서 우월하긴함 
    {$match: {year: {$gte: 2010}, genres: "Action"}}, //$match: 어떤 조건에 대한 값을 찾아올때! 
    {$project: {_id: 0, title: 1, year:1, genres: 1}} //$project: 출력하고 싶은 필드 지정  / 0으로 지정하면 안나옴 
])


//고객 데이터 추가
//새로운 고객 "홍길동"을 users 컬렉션에 추가하세요.
//이메일은 "hong@test.com", 관심 장르는 ["Action", "Comedy"]입니다.
//복수의 데이터 - 배열 아니면 객체 -> 설명필요없는 장르는 배열
db.users.insertOne({  //문서가 기준인가? 값이 기준인가? many와 one의 차이 
    name: "홍길동",  
    email: "hong@test.com",
    password: "test123",
    preference: ["Action", "Comedy"], //원래 지문에 없던 필드임 참고!! 
    createdAt: new Date(), //new 예약어 -> 객체지향 언어라 사용 가능 ->회원가입을 하는 그 시점이 찍힘 
})


db.users.aggregate([
    {$documents: [
        { 
        name: "홍길동1",  
        email: "hong@test.com",
        password: "test123",
        preference: ["Action", "Comedy"], 
        createdAt: new Date(),         
        }
     ]},
     {$merge: {into: "users"}}
])

//장르별 인기 분석
//movies 컬렉션에서 장르별 영화 수를 집계하고, 가장 많은 3개 장르를 출력하세요.
db.movies.aggregate([
    {$unwind: "$genres"}, //문자열로 끄집어낸 값을 하나로 합침-> 무슨말이지.. 집계에 꼭 필요 
    {$group: {_id: "$genres", count: {$sum: 1} }}, //_id필드 내에 장르가 그룹화되어서 들어옴 - 조건
    {$sort: {count: -1}}, //분류
    {$limit: 3}
])

//find문 
db.movies.find(
    {"imdb.rating": {$gte: 8.5}}, //imdb(부모)->rating(자식)
    {_id:0, title:1, year:1, "imdb.rating": 1}
).sort({year: -1}) //year기준으로 내림차순 정렬 

//aggregation
db.movies.aggregate([
    {$match: {"imdb.rating": {$gte: 8.5}}}, //해당 조건에 해당되는 값을 찾아옴 
    {$project: {_id:0, title:1, year:1, "imdb.rating": 1}},
    {$sort: {year: -1}}
]) //year기준으로 내림차순 정렬 


//댓글 등록 및 수정
//comments 컬렉션에 "홍길동"이 "Action 영화 최고!"라는 댓글을 삽입하세요.
//이후 "홍길동"의 댓글 내용을 "Action 영화 진짜 재밌다!"로 수정하세요.
db.comments.find().limit(5) //comments컬렉션 테이블 구조 파악 -> 홍길동 없음 / 댓글내용 : text
db.movies.find().limit(5) //영화 id 573a1390f29313caabcd4135 -> 댓글 하나 추가 

db.comments.insertOne({
    name: "홍길동1",  
    email: "hong@test.com",
    movie_id: " 573a1390f29313caabcd4135",
    text: "Action 영화 최고", 
    date: new Date()             
})


db.comments.find({name: "홍길동1"}) //추가된 문서값 확인하기->특정 필드의 값으로

// Javascript => 변수 선언할때 const, let, var
// const => 재선언, 재할당 불가 // 엄격한 변수 
// let => 재선언불가, 재할당 가능(만들어진 변수 값 바꾸기 가능!) // 상대적으로 덜 엄격한 변수 
// var => 재선언, 재할당 가능 

const m = db.movies.findOne( //최초의 값 하나만 m이라는 변수안에 = 우항의 조건으로 담아라 
    {year: {$gte: 2010}, genres: "Action"},
    {_id: 1, title: 1}
)

m //이거 실행하면 위의 조건에 맞는 테이블이 나옴 

db.comments.updateOne(
    {email: "hong@test.com", movie_id: m.id},
    {$set: {text: "Action 영화 진짜 재밌다!", editedAt: new Date()}} //$set : 값을 교체 
)


db.comments.find({id: "홍길동1"})

m._id // .온점 표기법 -> 객체 세트 안에 있는 _id

db.comments.insertOne({
    name: "홍길동",  
    email: "hong@test.com",
    movie_id: m._id,//id대신 객체로 가져옴 
    text: "Action 영화 최고", 
    date: new Date()             
})

db.comments.find({name: "홍길동"})

//평점 기준 상위 영화
//movies 컬렉션에서 평점이 8.5 이상인 영화의 title, imdb.rating, year를 출력하고, 최신 영화 순으로 정렬하세요.
db.comments.aggregate([  //'문자열'을 찾아와야 '문자열'에 대한 길이를 찾아옴 
    {
        $addFields: {
            textStr: {   //textStr내에 아래 값을 담아라
               $convert: { //문자열로 교체
                   input: "$text", 
                   to: "string",
                   onError : "", //에러가 나오면 ""으로 표기 
                   onNull: "" // null값도 ""로 표기해라 
               }
            }
        } 
    },
    {
        $addFields: {
            textLen: {$strLenCP: "$textStr"} //문자열로 교체된 값의 갯수 찾아와라 
        }
    },
    {
        $group: {
            _id: "$email", 
            totalComments: {$sum: 1}, //필드 선언 값 집계 
            avgTextLenth: {$avg: "$textLen"}  //그룹내에 집계 
        }
    },
    {   //파이프라인추가, 정렬
        $sort: {totalComments: -1, avgTextLength: -1} //totalCommments와 avgTextLength를 기준으로 내림차순, 순위별 top5만 
     },
     {
         $limit: 5
     }
])






db.comments.aggregate([  //addFields 1개만 쓰는 버전 -> ifnull문법은 첫번째 조건이 아니면 그다음 조건으로 찾아옴 
    {
        $addFields: {
            textLen: {$strLenCP: {$ifNull: ["$text", ""]}}, //필드 추가, 해당 필드 이용 구해옴 -> ifnull연산자 문법 사용 / null형태는 싹다 ""로 치환 그게 아니면 찾아와서 textSafe에 값 담음 
//문자열로 교체된 값의 갯수 찾아와라 -
        }
    },
    {
        $group: {
            _id: "$email", 
            totalComments: {$sum: 1}, //필드 선언 값 집계 
            avgTextLenth: {$avg: "$textLen"}  //그룹내에 집계 
        }
    },
    {   //파이프라인추가, 정렬
        $sort: {totalComments: -1, avgTextLength: -1} //totalCommments와 avgTextLength를 기준으로 내림차순, 순위별 top5만 
     },
     {
         $limit: 5
     }
])

