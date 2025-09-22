use mission01

//MongoDB > NoSQL, Aggregation => 집합 | 집계 
//Aggregation => 프레임워크 -> 기존문법과 다르다 
//$push <-> 배열이 아닌 요소들을 하나의 배열의 자료구조 형태로 만들어주는 기능 전체배열 내에 값을 집어넣는 함수
//프레임워크 || 라이브러리 : 기존의 문법을 활용하는 것 
//기존에 학습했던 find()의 상위호환 버전이라고 생각해도 무방!!!
//Linux 운영체제 -> pipeline 개념을 벤치마킹 -> 함수의 기능이 구현 -> 기능 
//shard : 샤드 => A(*1번 샤드) => B(*2번 샤드)

use sample_mflix

db.movies.find()
db.comments.find()



