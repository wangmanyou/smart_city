import { PageHeader } from '../Components/PageHeader';

@Entry
@Component
struct MetroPage {
  private lines: string[] = ['1号线：森林公园 -> 科教城', '2号线：高铁新城 -> 青枫公园', '3号线：大学城 -> 市民广场'];

  build() {
    Column() {
      PageHeader({
        title: '城市地铁',
        subtitle: '查询线路、站点与换乘方案'
      })

      Column() {
        Text('线路查询')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')
          .width('100%')
          .margin({ bottom: 12 })

        ForEach(this.lines, (item: string) => {
          Row() {
            Text(item)
              .fontSize(15)
              .fontColor('#344054')
              .layoutWeight(1)

            Button('查看')
              .fontSize(13)
              .height(32)
              .fontColor('#0A6BFF')
              .backgroundColor('#EAF2FF')
              .borderRadius(16)
              .stateEffect(false)
          }
          .width('100%')
          .padding({ top: 14, bottom: 14 })
        }, (item: string) => item)
      }
      .width('90%')
      .padding(16)
      .margin({ top: 12 })
      .backgroundColor('#FEFEFF')
      .borderRadius(16)

      Text('本页用于演示城市地铁服务入口，后续可扩展站点查询、首末班车和换乘方案。')
        .fontSize(13)
        .fontColor('#667085')
        .lineHeight(20)
        .width('90%')
        .margin({ top: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
