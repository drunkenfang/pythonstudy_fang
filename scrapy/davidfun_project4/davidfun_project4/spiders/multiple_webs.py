import scrapy
from davidfun_project4.items import DavidfunProject4Item

class MultipleWebsSpider(scrapy.Spider):
    name = "multiple_webs"
    allowed_domains = ["davelee-fun.github.io"]
    start_urls = ["https://davelee-fun.github.io"]

    def start_requests(self): #내장함수. 타이핑 안해도 됨 #크롤링 사이트 주소 스펠링 꼭 잘 체크할것 
        urls = ["https://davelee-fun.github.io"]
        urls.extend([f"https://davelee-fun.github.io/page{i}/" for i in range(2, 7)])

        for url in urls : #리스트형태로 값 들어갈것
            yield scrapy.Request(url, self.parse)

    def parse(self, response):  #list comprehention = 리스트 컴프리핸션 구문 
        titles = response.css("h4.card-text::text").getall()
         #파싱되어진 결과값에서 무언가를 하겠다 #return문 : 반환 -> 함수에서 가져다 쓰려고 씀./ yield문 -> iterable의 하위개념 generate와 연계 -> 그 다음에 나온 명령을 실행하라
         #iteratorabl
        for title in titles :
            item = DavidfunProject4Item() 
            item["title"] = title
            yield item