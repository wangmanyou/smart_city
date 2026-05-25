import { PageHeader } from '../Components/PageHeader';

@Entry
@Component
struct MessagePage {
  private messages: string[] = [
    '门诊预约提醒：请按预约时间提前到达医院。',
    '生活缴费提醒：本月电费账单已生成。',
    '城市公告：周末部分道路临时交通管制。'
  ];

  build() {
    Column() {
      PageHeader({
        title: '消息通知',
        subtitle: '管理服务提醒和公告消息'
      })

      Column() {
        ForEach(this.messages, (item: string) => {
          Text(item)
            .fontSize(15)
            .fontColor('#344054')
            .lineHeight(22)
            .width('100%')
            .padding({ top: 14, bottom: 14 })
        }, (item: string) => item)
      }
      .width('90%')
      .padding({ left: 16, right: 16 })
      .margin({ top: 12 })
      .backgroundColor('#FEFEFF')
      .borderRadius(16)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
