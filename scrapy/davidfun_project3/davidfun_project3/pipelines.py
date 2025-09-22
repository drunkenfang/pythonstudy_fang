# Define your item pipelines here
#
# Don't forget to add your pipeline to the ITEM_PIPELINES setting
# See: https://docs.scrapy.org/en/latest/topics/item-pipeline.html
# python객체지향 : 반복문 /iterable한 객체에서만 사용 가능/1)list 2)tuple 3)dictionary = 문자로 되어있음 
# Get : iterable하게 나오는 프로토타입 객체 - Set : 1)태생적으로 그렇지 않은애를 만들어주는 기능 & 2)반복적인 기능을 허용하지 않는 기능
# useful for handling different item types with a single interface
from itemadapter import ItemAdapter
from scrapy.exceptions import DropItem
#무언가 데이터 제거하는 코드 : drop item
class CleanCategoryPipeline:
    def process_item(self, item, spider):
        item["category"] = item["category"].strip()
        return item
    
class SetPipeline:
    def __init__(self) :
        self.categories_seen = set()

    def process_item(self, item, spider) : #카테고리 설정 및 중복아이템 제거
        if item["category"] in self.categories_seen : 
            raise DropItem("Duplicate item found : %s" % item)
        else : 
            self.categories_seen.add(item["category"])
            return item

class RemovePhrasePipeline: #set안줘도됨 날려버리라는 명령 #관련상품 추천 텍스트 날려버리기
    def process_item(self, item, spider):
        item["category"] = item["category"].replace(" 관련 상품 추천", "") #문자열에서 특정값 찾아와서 대체하라는 명령
        return item