import { AllServicesPage } from './AllServicesPage';
import { HomePage } from './HomePage';
import { NewsPage } from './NewsPage';
import { ProfilePage } from './ProfilePage';

// Index.ets 是本案例的入口页面。
// 页面采用 Tabs 组件实现底部导航，包含：首页、服务、新闻、我的四个页面。
@Entry
@Component
struct SmartCityHome {
  @State currentIndex: number = 0;

  private controller: TabsController = new TabsController();

  private handleJump(targetIndex: number): void {
    this.currentIndex = targetIndex;
    this.controller.changeIndex(targetIndex);
  }

  @Builder
  TabBuilder(title: string, index: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === index ? selectedImg : normalImg)
        .width(24)
        .height(24)
        .objectFit(ImageFit.Contain)
        .margin({ bottom: 4 })
        .fillColor(this.currentIndex === index ? '#0A6BFF' : '#98A2B3')

      Text(title)
        .fontSize(12)
        .fontColor(this.currentIndex === index ? '#0A6BFF' : '#98A2B3')
    }
    .width('100%')
    .height(58)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.handleJump(index);
    })
  }

  build() {
    Column() {
      Tabs({
        barPosition: BarPosition.End,
        controller: this.controller
      }) {
        TabContent() {
          HomePage({
            onJump: (index: number): void => {
              this.handleJump(index);
            }
          })
        }
        .tabBar(this.TabBuilder('首页', 0, $r('app.media.home_filled'), $r('app.media.home')))

        TabContent() {
          AllServicesPage()
        }
        .tabBar(this.TabBuilder('服务', 1, $r('app.media.grid_filled'), $r('app.media.grid')))

        TabContent() {
          NewsPage()
        }
        .tabBar(this.TabBuilder('新闻', 2, $r('app.media.news_filled'), $r('app.media.news')))

        TabContent() {
          ProfilePage()
        }
        .tabBar(this.TabBuilder('我的', 3, $r('app.media.user_filled'), $r('app.media.user')))
      }
      .barHeight(62)
      .barBackgroundColor('#FEFEFF')
      .scrollable(false)
      .animationDuration(180)
      .onChange((index: number) => {
        this.currentIndex = index;
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
