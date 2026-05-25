import { ALL_NEWS } from '../data/SmartCityData';
import { NewsItem } from '../model/Types';

// NewsItemView 是新闻列表项组件。
// 它只负责展示单条新闻内容，不关心数据从哪里来，因此可以被首页和新闻页复用。
@Component
export struct NewsItemView {
  // 父组件通过 item 属性传入一条新闻数据。
  // 给 item 设置默认值，可以避免组件单独预览或误用时出现空数据问题。
  item: NewsItem = ALL_NEWS[0];

  build() {
    Row() {
      // 左侧新闻配图。
      Image(this.item.image)
        .width(96)
        .height(76)
        .borderRadius(10)
        .objectFit(ImageFit.Cover)
        .margin({ right: 12 })

      Column() {
        // 第一行展示分类标签和发布时间。
        Row() {
          Text(this.item.tag)
            .fontSize(11)
            .fontColor('#0A6BFF')
            .backgroundColor('#EAF2FF')
            .borderRadius(10)
            .padding({ left: 8, right: 8, top: 3, bottom: 3 })

          Blank()

          Text(this.item.date)
            .fontSize(12)
            .fontColor('#8A94A6')
        }
        .width('100%')
        .margin({ bottom: 8 })

        // 新闻标题，超出一行时使用省略号，保证列表布局整齐。
        Text(this.item.title)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#17233D')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ bottom: 6 })

        // 新闻摘要，最多显示两行。
        Text(this.item.content)
          .fontSize(13)
          .fontColor('#667085')
          .lineHeight(19)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(12)
    .margin({ bottom: 12 })
    .backgroundColor('#FEFEFF')
    .borderRadius(14)
  }
}
