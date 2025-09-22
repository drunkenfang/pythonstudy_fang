//컬렉션 저장하기 (*특정 옵션설정)
db.createCollection(
    "log", {capped:true, size:5242880, max:5000}
)

/*
나는 주석이야 💃💃!!
중간에 복문으로 주석처리 하고 싶을때!! 
*/

// 구문이 종료되는 지점에서 ctrl + enter : 해당 구문 실행 
// 전체구문 실행 : ctrl + shift + enter

show collections

//capped여부 확인 공백주의, 공백도 문자임!!!스페이스바 주의 
db.log.isCapped()
db.log.renameCollection("test02") //이렇게 하면 test02로 collection 명변화 
