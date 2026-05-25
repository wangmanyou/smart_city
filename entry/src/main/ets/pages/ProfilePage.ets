import { PROFILE_ACTIONS } from '../data/SmartCityData';
import { ProfileActionItem } from '../model/Types';

@Component
export struct ProfilePage {
  private actions: ProfileActionItem[] = PROFILE_ACTIONS;

  private jumpToAction(item: ProfileActionItem): void {
    if (item.route !== undefined) {
      try {
        this.getUIContext().getRouter().pushUrl({
          url: item.route
        });
      } catch (error) {
        console.error('Profile route failed.');
      }
    }
  }

  @Builder
  ActionRow(item: ProfileActionItem) {
    Row() {
      Column() {
        Text(item.title)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#17233D')

        Text(item.description)
          .fontSize(12)
          .fontColor('#667085')
          .margin({ top: 5 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Image($r('app.media.chevron_right'))
        .width(18)
        .height(18)
        .fillColor('#98A2B3')
    }
    .width('100%')
    .padding({ top: 14, bottom: 14 })
    .onClick(() => {
      this.jumpToAction(item);
    })
  }

  build() {
    Column() {
      Column() {
        Image($r('app.media.user_filled'))
          .width(72)
          .height(72)
          .borderRadius(36)
          .margin({ bottom: 12 })

        Text('智慧城市用户')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')

        Text('欢迎使用城市综合服务平台')
          .fontSize(13)
          .fontColor('#667085')
          .margin({ top: 6 })
      }
      .width('90%')
      .padding({ top: 28, bottom: 24 })
      .margin({ top: 18 })
      .backgroundColor('#FEFEFF')
      .borderRadius(18)

      Column() {
        ForEach(this.actions, (item: ProfileActionItem) => {
          this.ActionRow(item);
        }, (item: ProfileActionItem) => item.id.toString())
      }
      .width('90%')
      .padding({ left: 16, right: 16 })
      .margin({ top: 18 })
      .backgroundColor('#FEFEFF')
      .borderRadius(16)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
