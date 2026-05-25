import { PageHeader } from '../Components/PageHeader';

@Entry
@Component
struct SettingsPage {
  @State private messageEnabled: boolean = true;
  @State private darkModeEnabled: boolean = false;
  @State private compactModeEnabled: boolean = false;

  @Builder
  SettingSwitch(title: string, description: string, checked: boolean, onChange: (value: boolean) => void) {
    Row() {
      Column() {
        Text(title)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#17233D')

        Text(description)
          .fontSize(12)
          .fontColor('#667085')
          .margin({ top: 5 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Toggle({ type: ToggleType.Switch, isOn: checked })
        .onChange((value: boolean) => {
          onChange(value);
        })
    }
    .width('100%')
    .padding({ top: 14, bottom: 14 })
  }

  build() {
    Column() {
      PageHeader({
        title: '系统设置',
        subtitle: '账号、安全和通用设置'
      })

      Column() {
        this.SettingSwitch('消息提醒', '接收预约、缴费和城市公告提醒', this.messageEnabled, (value: boolean): void => {
          this.messageEnabled = value;
        })

        this.SettingSwitch('深色模式', '演示主题状态切换，后续可接入全局主题', this.darkModeEnabled, (value: boolean): void => {
          this.darkModeEnabled = value;
        })

        this.SettingSwitch('紧凑布局', '适合小屏设备或信息密度较高的场景', this.compactModeEnabled, (value: boolean): void => {
          this.compactModeEnabled = value;
        })
      }
      .width('90%')
      .padding({ left: 16, right: 16 })
      .margin({ top: 12 })
      .backgroundColor('#FEFEFF')
      .borderRadius(16)

      Text('当前设置：' +
        (this.messageEnabled ? '已开启消息提醒' : '已关闭消息提醒') + '，' +
        (this.darkModeEnabled ? '深色模式' : '浅色模式') + '，' +
        (this.compactModeEnabled ? '紧凑布局' : '标准布局'))
        .fontSize(13)
        .fontColor('#667085')
        .lineHeight(20)
        .width('90%')
        .margin({ top: 18 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.darkModeEnabled ? '#1D2939' : '#F4F7FB')
  }
}
