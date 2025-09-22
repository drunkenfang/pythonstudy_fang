//mission 9/5 (~주말까지)
//1) 사용자-댓글 매칭
//각 사용자users 문서에 commentsCount 필드를 추가하여 댓글 개수를 계산하세요.
//문제풀이 1. user & comment 조인 / 각 사용자- group & 댓글갯수계산  / 댓글계산 필드  commentsCount 추가 / projdect로 앞에 필드 출력
db.comments.find() //email, name
db.users.find()//email, name  
 
db.users.aggregate([
    {
        $lookup: {
            from: "comments",
            localField: "email",
            foreignField: "email", 
            as: "user_comment"
        }
    },
    {unwind : {path: "user_comment"}},
    {
       $addFields: {
        commentsCount: {$count: {$toInt:"$user_comment.text"}} //문자열로 교체된 값의 갯수 찾아와라              
       }    
    },
    {
       $group: {
           _id: "$name", commentsCount: {$sum: 1} 
       } 
    },
    {$project: {_id: 0, title: 1, users: "$user_comment.name", comments: "$user_comment.text", commentsCount:1}}
])




//2) 댓글 길이 조건 처리
//댓글(text) 길이를 기준으로
//100자 이상 → "LONG COMMENT"
//100자 미만 → "SHORT COMMENT"
//          라는 새 필드(commentType)를 $cond로 추가하세요.



//3) Facet 분석
//하나의 $facet으로 다음을 동시에 분석하세요.
//최신 영화 TOP 5: year 내림차순 정렬 후 상위 5개
//고평점 영화 개수: imdb.rating >= 8인 영화 수
//장르별 영화 분포: genres를 $unwind 후 장르별 영화 수 집계


