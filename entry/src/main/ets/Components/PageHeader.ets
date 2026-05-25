@Component
export struct PageHeader {
  title: string = '';
  subtitle: string = '';

  @Builder
  BackButton() {
    Button({ type: ButtonType.Circle }) {
      Image($r('app.media.chevron_left'))
        .width(20)
        .height(20)
        .fillColor('#17233D')
    }
    .width(40)
    .height(40)
    .backgroundColor('#FFFFFF')
    .shadow({ radius: 8, color: '#12000000', offsetY: 2 })
    .onClick(() => {
      this.getUIContext().getRouter().back();
    })
  }

  build() {
    Row() {
      this.BackButton()

      Column() {
        Text(this.title)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')

        if (this.subtitle.length > 0) {
          Text(this.subtitle)
            .fontSize(12)
            .fontColor('#667085')
            .margin({ top: 3 })
        }
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 12 })
      .layoutWeight(1)
    }
    .width('100%')
    .height(64)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#F4F7FB')
  }
}
