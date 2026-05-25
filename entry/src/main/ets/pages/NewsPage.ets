import { NewsItemView } from '../Components/NewsItemView';
import { ALL_NEWS } from '../data/SmartCityData';
import { NewsItem } from '../model/Types';

@Component
export struct NewsPage {
  private newsList: NewsItem[] = ALL_NEWS;

  build() {
    Scroll() {
      Column() {
        Text('城市新闻')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')
          .width('100%')
          .margin({ top: 18, bottom: 6 })

        Text('关注城市运行与民生服务动态')
          .fontSize(14)
          .fontColor('#667085')
          .width('100%')
          .margin({ bottom: 18 })

        ForEach(this.newsList, (item: NewsItem) => {
          NewsItemView({ item: item });
        }, (item: NewsItem) => item.id.toString())
      }
      .width('90%')
      .alignItems(HorizontalAlign.Start)
      .margin({ left: '5%', right: '5%', bottom: 18 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
    .scrollBar(BarState.Off)
  }
}
