db.comments.aggregate([
  {
     $lookup: 
         {
             from: "movies",   //movies와 join하고 싶음 -이게 sub //
             localField: "movie_id", //여기서는 comments테이블 
             foreignField: "_id", //여기서는 movies테이블 칼럼 
             as : "movie" //생성할 필드명
         }
  }
])


db.users.find().limit(1)
db.comments.find().limit(1) 

//두개 합쳐서 데이터 끌어옴 
db.users.aggregate([
    {
        $lookup: //특정 요소를 찾아옴 & join
            {
                from: "comments",//JOIN할 서브 테이블 
                localField: "email", //users의 join대상 
                foreignField: "email", //comments
                as: "user_comments"
            }
    }
])

// lookup : 서로 다른 컬렉션을 연결한다는 장점이 존재 
// 프로그램이 실행되는 측면에서 보면 그렇게 환영받을 만한 코드 X
// 컬렉션 + 컬렉션 => 새로운 필드 가져와 
// 로컬 컴퓨터의 사양이 좋지 못하거나, 클라우드 컴퓨팅 서버의 용량, 자원이 불충분한 경우 
// 사양이 좀 된 컴퓨터 (6년 이상, 10만개 + 30만개 => X) 


//100분 이상의 값을 $match로 찾아옴 
db.movies.aggregate([
   {$match: {runtime: {$gte: 100}}}
])


//100분 이상의 값을 $match로 찾아옴 , 그런데 내림차순 정렬후 상위 5개값 뛰어넘기고 보기
db.movies.aggregate([
   {$match: {runtime: {$gte: 100}}},
   {$sort: {year: -1}},
   {$skip: 5} 
])


//100분 이상의 값을 $match로 찾아옴 , 그런데 내림차순 정렬후 상위 5개값 뛰어넘기고 보기 - 3개만 제한 
//아래처럼 쓰는게 관례적인 순서임 - s/s/l
db.movies.aggregate([
   {$match: {runtime: {$gte: 100}}},
   {$sort: {year: -1}},
   {$skip: 5}, 
   {$limit: 3}
])

//단 이 값은 배열식으로 찾아와서 타고타고 가야해서 데이터 형식보려면 json view가 나을수 있음 
//연도별 max rating/ count를 따로 개별로 만듬 -> 두개의 그룹이 상관관계가 없어서 
db.movies.aggregate([
  {$facet:{
       movieCountByYear: [
         {$group: {_id: "$year", count: {$sum: 1}}}
       ],
       maxRatingByYear: [
           {$group: {_id: "$year", maxRating: {$max: "$imdb.rating"}}}
       ]
      }  
    }
])


//$redact, $cond 문 -> 복수 파이프라인
db.movies.aggregate([
    {
        $redact: {
            $cond: {
                if: {$gte: ["$imdb.rating", 7]},  //조건식 안에는 무조건 []로 연산함 -> 이건 문법 
                then: "$$KEEP",   //조건식 참 => '시용자 정의 변수를 활용하고자 함' 실행if/then-> convertkit 구문 분법 특이함 / "$$KEEP" 로컬컴퓨터 메모리 공간내에 변수 만들어놓고 keep한다 
                else: "$$PRUNE"  //조건식이 거짓 - if조건식 아니면 
            }
        }
    }
])



db.movies.aggregate([
    {$match: {year: {$gte: 2010}}} //movies컬렉션에 year필드에 2010보다 큰게 있으면, 여기서 찾아오라
])



//문제 : 각 영화의 제목과 해당 영화에 달린 댓글을 출력해주세요 -> lookup
db.movies.find() //title영화제목  id/movie_id 
db.comments.find()//text 

//셀프문제풀이 - 값0나옴 
db.movies.aggregate([
    {
        $lookup: //특정 요소를 찾아옴 & join
            {
                from: "comments",//JOIN할 서브 테이블 
                localField: "id", //users의 join대상 
                foreignField: "movie_id", //comments
                as: "movielist"
            }
    },
    {
        $match: {comment: {$eq: ""}}
    } 
])



//선생님 문제풀이 
db.movies.aggregate([ //테이블 합쳐졌을때 보여지는 구조 자체를 이해를 못하는거 같은데..;; 상상이 안됨 
   {
       $lookup: {
           from: "comments",
           localField: "_id",
           foreignField: "movie_id",
           as: "movie_comments"
       }
   },
   {
       $project: {
           _id: 0, //id는 안잦아오고 title은 찾아오고
           title: 1,
//           movie_comment:
        movie_comments: {
               $map: {
                  input: "$movie_comments",
                  as: "comment", //배열안에 있는 값을 꺼내온 값을 담는 변수
                  in: "$$comment.text"//무조건 배열출력 속성 
              }
           }
       }
   }
])


// 평점이 가장 높은 영화의 제목과 평점을 출력해주세요.
//선생님 문제풀이 -. 이렇게 하면 공백값이 맨 앞으로옴 
db.movies.aggregate([
   {$sort: {"imdb.rating": -1}}, //내림차순 정렬
   {$limit: 1}, 
   {$project: {_id:0, title: 1, "imdb.rating": 1}} 
])


//match값 
db.movies.aggregate([
   {$match: {"imdb.rating": {$ne: ""}}}, //내림차순 정렬
   {$sort: {"imdb.rating": -1}}, //내림차순 정렬
   {$limit: 1}, 
   {$project: {_id:0, title: 1, "imdb.rating": 1}} 
])

// 각 장르별로 평균평점이 가장 높은 장르와 평균 평점을 출력해주세요 
//셀프문제풀이 -> 오류뜸 
db.movies.aggregate([
   {$group: "genre"}, //
   {$avg: {"genre": 1}, $max: {"rating":1}} 
])


//선생님 문제풀이 
//장르를 가지고 있는 콜렉션 찾아오기
db.movies.find().limit(5)


//본격 문제풀이 
db.movies.aggregate([
    {$unwind: "$genres"}, //하나의 묶음으로 엮인 데이터값 덩어리를 쪼개서 해체 
    {$group: {_id: "genres", avgRating: {$avg: "$imdb.rating"}}}, //group문법에 맞게 기준값!-> _id문법 틀리지 말것 
    {$sort: {avgRating: -1}}, //avgRating기준으로 내림차순 정렬 
    {$limit: 1} //한개만 출력 
])


//개봉 연도별(*year) 평균 러닝타임이 가장 짧은 영화의 개봉년도와 평균 러닝타임을 출력해주세요. 
//셀프문제풀이 ->   "errmsg" : "A pipeline stage specification object must contain exactly one field.",
db.movies.aggregate([ //하나의 묶음으로 엮인 데이터값 덩어리를 쪼개서 해체 
    {$unwind: "$year"},
    {$group: {_id: "year"}, avgRuntime: {$avg: "$runtime"}}, //group문법에 맞게 기준값!-> _id문법 틀리지 말것 
    {$sort: {avgRuntime: 1}}, //avgRating기준으로 내림차순 정렬 
    {$project: {_id: 0, year: 1, avgRuntime: 1}},
    {$limit: 1} //한개만 출력 
])


db.movies.find()


//선생님문제풀이 
db.movies.aggregate([
   {$group: {_id: "$year", avgRuntime: {$avg: "$runtime"}}},
   {$sort: {avgRuntime: 1}}, //avgRuntime 기준 오름차순 정렬 
   {$limit: 1}
])


//국가별로 가장 많은 영화를 제작한 감독과 그 감독의 영화수를 출력해주세요. 
//셀프 문제풀이 - A syntax error was detected at the runtime. Please consider using a higher shell version or use the syntax supported by your current shell.
db.movies.aggregate([
   {$unwind: "$countries"},
   {$unsined: "$directors"},
   {$group: {id: "$countries",  mostdirectors: {$max: "$directors"}, moviecount: {$sum: "$directors"}}},
   {$sort: {moviecount: 1}},
   {$limit: 1},
   {$project: {_id:0, mostdirectors: 1, "directors": 1, moviecount: 1}} 
])


//선생님 문제풀이
//1. 테이블 파악 -> 배열?or X배열 
db.movies.aggregate([
    {$group: {_id: "$countries"}}
])


//배열 풀어주기 - 국가별 디렉터 테이블 
//기준 _id 2개 설정 
//감독도, 나라도 배열 (감독은 2중 배열)
db.movies.aggregate([
    {$unwind: "$countries"},
    {$unwind: "$directors"},
    {$group: {_id: {coutry: "$countries", director: "$directors" }}} // _id 값으로 잡은 필드의 표기명을 좌항처럼 변경 -> 추후 구문에도 변경 표기명으로 
])


//배열 풀어주기 - 국가별 디렉터 테이블 - 가장 많은 영화를 제작한 사람 찾아오기 => 집계  
//기준 _id 2개 설정 
//감독도, 나라도 배열 (감독은 2중 배열)
db.movies.aggregate([
    {$unwind: "$countries"},
    {$unwind: "$directors"},
    {$group: {_id: {country: "$countries", director: "$directors"}, count: {$sum: 1}}}, // _id 값으로 잡은 필드의 표기명을 좌항처럼 변경 -> 추후 구문에도 변경 표기명으로 
    {$sort: {count: -1}},
    {$group: {_id: "$_id.country", topDirector: {$first: "$_id.director"}, movieCount: {$first: "$count"}}} //country 필드가 _id내에 있기 때문에
])

//다른방법으로 구하는 구문 
db.movies.aggregate([
   {$group: {_id: {country: "$countries", director: "$directors"}}}
])
//배열 풀어헤치기 
db.movies.aggregate([
    {$unwind: "$countries"},
    {$unwind: "$directors"},
    {$group: {_id: {country: "$countries", director: "$directors"},  count: {$sum: 1}}},
    {$group: 
       {
           _id: "$_id,country", //국가기준 
           top: {
               $topN: { //누산기(누적계산)
                   n: 1,
                   sortBy: {count: -1},
                   output: {director: "$_id.director", movieCount: "$count"}
           }
        } 
      }
    },
    {
        $project: {
            _id: 0, 
            country: "$_id",
            topDirector: {$first: "$top.director"}, //top파이프라인 내에 director필드 
            movieCount: {$first: "$top.movieCount"} //top파이프라인 내에 director필드 
        }
    }
])

//각 연도별로 가장 많은 평점을 받은 / 영화의 제목과 평점을 출력하세요 
//셀프문제풀이 
//null 나오다가 쿼리 오류-> 평점이 들어있는 테이블의 array구조 잘못파악...
db.movies.aggregate([
    {$group: {_id: {yearly: "$year"},  maxRating: {$max: {$toInt: "$rating"}}}},
    {$sort: {count: -1}},
    {$project: {id: 0, maxRating:1, title: 1}},
    {$limit: -1}
 ])
 
//선생님문제풀이
db.movies.aggregate([
    {$sort: {"year": 1, "imdb.rating": -1}}, //imdb : rating들어있는 필드 ////movies콜렉션의 데이터를 연도와 imdb의 rating기준으로 먼저 sort함 -> 평점이 높은 순으로 이미 잡아벌임 
    {$group: {_id: "$year", title: {$first: "$title"}, maxRating: {$first: "$imdb.rating"}}}, //위 해당 문서 상에서 가장 많은 영화의 제목평점 출력  
    {$project: {_id: 0, year: "$_id", title: 1, maxRating: 1}}
])

//문제 : 각 장르별 가장 많은 영화를 출력하세요 
//셀프문제풀이 -> null로 뜸 
//genre덩어리를 배열 낱개로 풀어줘야함 
db.movies.aggregate([
    {$group: {_id: "$genre", title: {$first: "$title"}, maxRating: {$max: "$genre"}}}, 
    {$project: {_id: 0, genre: "$_id", title: 1, maxRating: 1}}
])

//선생님문제풀이
db.movies.aggregate([
    {$unwind: "$genres"}, //장르 테이블을 풀어 헤쳐줘야함 
    {$group: {_id: "$genres", count: {$sum: 1}}}, 
    {$sort: {count: -1}},
    {$project: {_id: 0, genre: "$_id", movieCount: "$count"}}
])


// 평균 평점이 가장 높은 감독과, 해당 감독의 평균평점을 출력해주세요 
//1. 감독찾고 -> 평점 출력 
//셀프문제풀이 - 소수점 겁나 많음 
db.movies.find()
db.movies.aggregate([
    {$unwind: "$directors"},   
    {$group: {_id: "$directors", avgrating: {$avg : "$imdb.rating"}}},
    {$sort: {count: -1}},
    {$project: {_id: 0, directors: "$_id", avgrating: 1}}
])


//선생님 문제풀이 
//감독은 배열 -> unwind로 문자열로 풀어주기  
db.movies.aggregate([
    {$unwind: "$directors"},   
    {$group: {_id: "$directors", avgRating: {$avg : "$imdb.rating"}}},
    {$sort: {avgRating: -1}}, //평점 기준 내림차순
    {$limit: 1}, //제일 높은 하나만 찾아오기 
    {$project: {_id: 0, directors: "$_id", avgrating: 1}}
])


//장르별 평균 러닝타임이 가장 긴 장르와 해당 장르의 평균타임을 출력해주세요 
//셀프문제풀이=> genres가 배열로 나오는데..?맞나?
//장르 그룹 - unwined/&runtime 내에 내림차순 
db.movies.find()
db.movies.aggregate([
    {$group: {_id: "$genres", maxRuntimegr: {$max : "$runtime"}, avgruntime: {$avg: "$runtime"}}},
    {$sort: {maxRuntimegr: -1}}, //평점 기준 내림차순
    {$limit: 1}, //제일 높은 하나만 찾아오기 
    {$project: {_id: 0, maxgenres: "$_id", maxRuntimegr: 1, avgruntime: 1}}
])


//선생님 문제출이 
db.movies.aggregate([
    {$unwind: "$genres"},
    {$group: {_id: "$genres", avgRuntime: {$avg: "runtime"}}},
    {$sort: {avgRuntime: -1}}, 
    {$limit: 1},
    {$project: {_id: 0, genres: "$_id", avgRuntime: 1}}
])

//각 영화의 제목과 해당 영화에 대해 댓글을 남긴 사용자들을 출력하세요 . 
//테이블 join먼저 필요 -> look up 
//셀프문제풀이 -> 문법오류 에러 
db.comments.aggregate()
db.movies.aggregate([
    {
           $lookup: {
           from: "comments",
           localField: "_id",
           foreignField: "movie_id",
           as: "movie_comments"
       }    
    },
    {   
            $unwined: "$movie_comments"
    },
    {    
           {$group: {_id: "$movie_comments.text", name: {$first: "$movie_comments.user"}, movie: {$first: "$title"}}},
           {$project: {_id: 0, name: 1, comment: "$_id", name: 1, movie: 1}}    
    }
])


// 각 영화의 제목과 해당 영화에 댓글을 남긴 사용자들을 출력하세요. 
//데이터 듬성듬성 보일거임 -> 실무에서 이런건 참여율이나 사용자가 저조한걸로 파악해야함 
db.movies.aggregate([
    {
        $lookup: {
            from: "comments",
            localField: "_id",
            foreignField: "movie_id", 
            as: "movie_comments"
        }
    },
    {$project: {_id: 0, title: 1, users: "$movie_comments.name", movie: "$title"}}
])
