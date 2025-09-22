USE sqlDB_v1;

DESC userTbl;
#클러스터형 인덱스 : userID

DESC buyTbl;
#클러스터형 인덱스 : num

SHOW INDEX FROM buyTbl;
SHOW INDEX FROM userTbl;

ALTER TABLE userTbl ADD constraint TESTDate 
UNIQUE(mDate); #constraint 규격화, 제약화-> 이름을 정한다 mdate컬럼의 데이터를 unique값으로 지정한다

CREATE INDEX idx_birth ON userTbl(birthYear);

ALTER TABLE userTbl ADD INDEX idx_addr(addr);

ALTER TABLE userTbl DROP INDEX idx_addr; #생성한 보조 인덱스 버리기