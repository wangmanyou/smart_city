import { PageHeader } from '../Components/PageHeader';

@Entry
@Component
struct BusPage {
  private buses: string[] = ['B1路：预计 3 分钟后到站', '302路：预计 8 分钟后到站', 'K5路：预计 12 分钟后到站'];

  build() {
    Column() {
      PageHeader({
        title: '智慧巴士',
        subtitle: '查询公交到站与提醒'
      })

      Column() {
        Text('附近公交')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')
          .width('100%')
          .margin({ bottom: 12 })

        ForEach(this.buses, (item: string) => {
          Row() {
            Text(item)
              .fontSize(15)
              .fontColor('#344054')
              .layoutWeight(1)

            Button('提醒')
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

      Text('本页用于演示智慧巴士服务入口，后续可扩展实时公交、到站提醒和换乘建议。')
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
