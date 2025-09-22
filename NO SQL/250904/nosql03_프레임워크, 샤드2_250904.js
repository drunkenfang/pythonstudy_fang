db.movies.aggregate([
    { $limit: 5 }
])


db.movies.aggregate([
    { $project: { title: 1, year: 1, _id: 0 } },
    { $limit: 5 }
])

//새로운 필드 추가, 어떤 프로젝트의 값 출력 후 연산 
db.movies.aggregate([
    {
        $project: {
            title: 1,
            year: 1,
            _id: 0,
            releasedIn: { $concat: ["$title", "/", { $toString: "$year"}] } // releasedIn이라는 필드내에 title과 문자열화 한 year를 /로 합쳐라
        }
    },
    { $limit: 5 }
])