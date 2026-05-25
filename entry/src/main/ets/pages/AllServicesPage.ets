import { ALL_SERVICES } from '../data/SmartCityData';
import { ServiceItem } from '../model/Types';

@Component
export struct AllServicesPage {
  // 服务数据来自 data 层，真实项目中可替换为网络请求或数据库数据。
  private services: ServiceItem[] = ALL_SERVICES;

  private jumpToService(item: ServiceItem): void {
    if (item.route !== undefined) {
      try {
        this.getUIContext().getRouter().pushUrl({
          url: item.route
        });
      } catch (error) {
        console.error('Service route failed.');
      }
    }
  }

  @Builder
  ServiceCard(item: ServiceItem) {
    Row() {
      Image(item.icon)
        .width(42)
        .height(42)
        .objectFit(ImageFit.Contain)
        .margin({ right: 14 })

      Column() {
        Text(item.name)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#17233D')

        Text(item.description)
          .fontSize(13)
          .fontColor('#667085')
          .margin({ top: 6 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text('进入')
        .fontSize(13)
        .fontColor('#0A6BFF')
    }
    .width('100%')
    .padding(14)
    .margin({ bottom: 12 })
    .backgroundColor('#FEFEFF')
    .borderRadius(14)
    .onClick(() => {
      this.jumpToService(item);
    })
  }

  build() {
    Scroll() {
      Column() {
        Text('全部服务')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')
          .width('100%')
          .margin({ top: 18, bottom: 6 })

        Text('常用城市服务集中入口')
          .fontSize(14)
          .fontColor('#667085')
          .width('100%')
          .margin({ bottom: 18 })

        ForEach(this.services, (item: ServiceItem) => {
          this.ServiceCard(item);
        }, (item: ServiceItem) => item.id.toString())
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
