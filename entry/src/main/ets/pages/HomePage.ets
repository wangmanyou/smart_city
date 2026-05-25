import { NewsItemView } from '../Components/NewsItemView';
import { ALL_NEWS, ALL_SERVICES } from '../data/SmartCityData';
import { NewsItem, ServiceItem } from '../model/Types';

// HomePage 是应用首页，主要展示搜索框、轮播图、常用服务和新闻预览。
// 本页面只负责首页内容，底部导航由父组件 Index.ets 统一管理。
@Component
export struct HomePage {
  // 父组件传入的跳转回调。
  // 首页点击“更多”或头像时，通过该回调通知父组件切换 Tab。
  onJump: (index: number) => void = (index: number) => {};

  // 首页使用的服务和新闻数据。
  // 当前为静态数据，便于教学；实际项目可从接口获取后赋值给 @State 数据。
  private services: ServiceItem[] = ALL_SERVICES;
  private newsList: NewsItem[] = ALL_NEWS;

  private openService(item: ServiceItem): void {
    if (item.route !== undefined) {
      try {
        this.getUIContext().getRouter().pushUrl({
          url: item.route
        });
      } catch (error) {
        console.error('Open service failed.');
      }
      return;
    }

    this.onJump(1);
  }

  // 首页常用服务快捷入口。
  // 使用 @Builder 封装后，ForEach 中可以直接复用这段 UI。
  @Builder
  ServiceShortcut(item: ServiceItem) {
    Column() {
      Image(item.icon)
        .width(36)
        .height(36)
        .objectFit(ImageFit.Contain)
        .margin({ bottom: 8 })

      Text(item.name)
        .fontSize(12)
        .fontColor('#344054')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {
      this.openService(item);
    })
  }

  build() {
    Scroll() {
      Column() {
        // 顶部标题区域，展示应用名称和简短说明。
        Row() {
          Column() {
            Text('智慧城市')
              .fontSize(26)
              .fontWeight(FontWeight.Bold)
              .fontColor('#17233D')

            Text('让城市服务触手可及')
              .fontSize(14)
              .fontColor('#667085')
              .margin({ top: 4 })
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Image($r('app.media.user_filled'))
            .width(34)
            .height(34)
            .borderRadius(17)
            .onClick(() => {
              // 点击头像跳转到“我的”页面，对应底部导航下标 3。
              this.onJump(3);
            })
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 16, bottom: 12 })

        // Search 是 HarmonyOS 提供的搜索组件，适合做服务检索入口。
        Search({ placeholder: '搜索城市服务、新闻' })
          .height(42)
          .width('90%')
          .backgroundColor('#FEFEFF')
          .placeholderColor('#98A2B3')
          .textFont({ size: 14 })
          .borderRadius(22)
          .margin({ bottom: 16 })

        // Swiper 用于实现首页轮播图。
        // 这里使用 Stack 在图片上叠加标题文字，形成宣传横幅效果。
        Swiper() {
          Stack({ alignContent: Alignment.BottomStart }) {
            Image($r('app.media.home1'))
              .width('100%')
              .height('100%')
              .objectFit(ImageFit.Cover)

            Column() {
              Text('城市出行服务升级')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FEFEFF')

              Text('实时公交、地铁线路和换乘建议统一查询')
                .fontSize(13)
                .fontColor('#EAF2FF')
                .margin({ top: 6 })
            }
            .alignItems(HorizontalAlign.Start)
            .padding(18)
          }
          .width('100%')
          .height('100%')
          .borderRadius(18)
          .clip(true)

          Stack({ alignContent: Alignment.BottomStart }) {
            Image($r('app.media.home2'))
              .width('100%')
              .height('100%')
              .objectFit(ImageFit.Cover)

            Column() {
              Text('民生事项在线办理')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FEFEFF')

              Text('预约、缴费、查询，一屏完成')
                .fontSize(13)
                .fontColor('#EAF2FF')
                .margin({ top: 6 })
            }
            .alignItems(HorizontalAlign.Start)
            .padding(18)
          }
          .width('100%')
          .height('100%')
          .borderRadius(18)
          .clip(true)
        }
        .width('90%')
        .height(172)
        .autoPlay(true)
        .interval(3000)
        .indicator(
          Indicator.dot()
            .color('#D0D5DD')
            .selectedColor('#0A6BFF')
        )

        // 常用服务区域：展示前 4 个服务，再提供“更多”入口。
        Column() {
          Row() {
            ForEach(this.services.slice(0, 4), (item: ServiceItem) => {
              this.ServiceShortcut(item);
            }, (item: ServiceItem) => item.id.toString())

            // “更多”不是普通数据项，而是一个页面跳转入口，所以单独编写。
            Column() {
              Image($r('app.media.grid_filled'))
                .width(36)
                .height(36)
                .objectFit(ImageFit.Contain)
                .margin({ bottom: 8 })

              Text('更多')
                .fontSize(12)
                .fontColor('#344054')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Center)
            .onClick(() => {
              // 点击“更多”跳转到服务 Tab，对应下标 1。
              this.onJump(1);
            })
          }
          .width('100%')
        }
        .width('90%')
        .padding({ top: 18, bottom: 18, left: 10, right: 10 })
        .margin({ top: 18 })
        .backgroundColor('#FEFEFF')
        .borderRadius(16)

        // 新闻预览区域：首页只展示前三条，完整列表放在新闻页。
        Column() {
          Row() {
            Text('专题新闻')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#17233D')

            Blank()

            Text('更多')
              .fontSize(14)
              .fontColor('#0A6BFF')
              .onClick(() => {
                // 点击“更多”跳转到新闻 Tab，对应下标 2。
                this.onJump(2);
              })
          }
          .width('100%')
          .margin({ bottom: 12 })

          // 使用公共 NewsItemView 组件渲染新闻列表，避免重复编写 UI。
          ForEach(this.newsList.slice(0, 3), (item: NewsItem) => {
            NewsItemView({ item: item });
          }, (item: NewsItem) => item.id.toString())
        }
        .width('90%')
        .alignItems(HorizontalAlign.Start)
        .margin({ top: 22, bottom: 18 })
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
    .scrollBar(BarState.Off)
  }
}
