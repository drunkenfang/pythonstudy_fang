USE mysql;

SELECT host, user FROM user; #host와 user속성 찾아옴 

#localhost => 127.0.0.1 => DNS 우리의 컴퓨터를 통해서 디폴트 유저사용자는 root / 패스워드는 우리가 선택한것 

CREATE USER 'david7'@'localhost' #'david7'@'localhost' @ 앞의 명칭으로 서브 유저 키를 만들겠다 
IDENTIFIED BY 'david1234';

CREATE USER 'david8'@'%' #전역에서 접속 가능하게 허용 
IDENTIFIED BY 'david1234';

SET PASSWORD FOR 'david7'@'localhost' = 'david5678'; #사용자의 비밀번호

DROP USER 'david7'@'localhost';

DROP USER 'david8'@'%';

SHOW GRANTS FOR 'root'@'localhost';
SHOW GRANTS FOR 'david7'@'localhost';

GRANT SELECT ON school.students TO 'david7'@'localhost'; #로컬호스트인 david7안에 school 이라는 db안에 student테이블만 접근권한 줌
GRANT ALL ON school.*TO 'david7'@'localhost'; #로컬호스트인 david7에게 school 이라는 db모두 권한을 줍니다 