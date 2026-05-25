import { PageHeader } from '../Components/PageHeader';
import { requestParkingLots, requestParkingRecords } from '../api/ParkingApi';
import { ParkingLot, ParkingRecord } from '../model/Types';

@Entry
@Component
struct ParkingPage {
  @State private parkingLots: ParkingLot[] = [];
  @State private records: ParkingRecord[] = [];
  @State private selectedLot: ParkingLot | undefined = undefined;
  @State private isLoading: boolean = true;
  @State private activeTab: number = 0;
  @State private errorMessage: string = '';

  aboutToAppear(): void {
    this.loadData();
  }

  private async loadData(): Promise<void> {
    this.isLoading = true;
    this.errorMessage = '';
    try {
      this.parkingLots = await requestParkingLots();
      this.records = await requestParkingRecords();
      this.selectedLot = this.parkingLots.length > 0 ? this.parkingLots[0] : undefined;
    } catch (error) {
      this.errorMessage = '停车数据加载失败，请确认本地 Node 后端已启动';
    }
    this.isLoading = false;
  }

  @Builder
  SegmentControl() {
    Row() {
      Text('附近停车场')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.activeTab === 0 ? '#FFFFFF' : '#344054')
        .textAlign(TextAlign.Center)
        .width(136)
        .height(40)
        .backgroundColor(this.activeTab === 0 ? '#0A6BFF' : '#00000000')
        .borderRadius(20)
        .onClick(() => {
          this.activeTab = 0;
        })

      Text('停车记录')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.activeTab === 1 ? '#FFFFFF' : '#344054')
        .textAlign(TextAlign.Center)
        .width(136)
        .height(40)
        .backgroundColor(this.activeTab === 1 ? '#0A6BFF' : '#00000000')
        .borderRadius(20)
        .onClick(() => {
          this.activeTab = 1;
        })
    }
    .width(280)
    .height(48)
    .padding(4)
    .backgroundColor('#E4E7EC')
    .borderRadius(24)
  }

  @Builder
  ParkingCard(item: ParkingLot) {
    Column() {
      Row() {
        Column() {
          Text(item.name)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#17233D')

          Text(item.address)
            .fontSize(13)
            .fontColor('#667085')
            .margin({ top: 6 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Text(item.open ? '开放' : '已满')
          .fontSize(12)
          .fontColor(item.open ? '#067647' : '#B42318')
          .backgroundColor(item.open ? '#ECFDF3' : '#FEF3F2')
          .borderRadius(10)
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      }
      .width('100%')

      Row() {
        Text('距离 ' + item.distance)
          .fontSize(13)
          .fontColor('#667085')

        Blank()

        Text('剩余车位 ' + item.freeSpace.toString() + '/' + item.totalSpace.toString())
          .fontSize(13)
          .fontColor('#0A6BFF')
      }
      .width('100%')
      .margin({ top: 12 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
    .onClick(() => {
      this.selectedLot = item;
      this.activeTab = 0;
    })
  }

  @Builder
  DetailPanel(item: ParkingLot) {
    Column() {
      Text('停车场详情')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#17233D')
        .width('100%')
        .margin({ bottom: 12 })

      Text(item.name)
        .fontSize(16)
        .fontColor('#17233D')
        .width('100%')

      Text('地址：' + item.address)
        .fontSize(13)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 8 })

      Text('收费标准：' + item.fee)
        .fontSize(13)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 8 })

      Text('车位状态：剩余 ' + item.freeSpace.toString() + ' 个车位')
        .fontSize(13)
        .fontColor('#0A6BFF')
        .width('100%')
        .margin({ top: 8 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
  }

  @Builder
  RecordCard(item: ParkingRecord) {
    Column() {
      Text(item.lotName)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#17233D')
        .width('100%')

      Text(item.plateNumber + '  ' + item.startTime + ' 至 ' + item.endTime)
        .fontSize(12)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 6 })

      Text('费用：' + item.fee)
        .fontSize(13)
        .fontColor('#0A6BFF')
        .width('100%')
        .margin({ top: 6 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
  }

  @Builder
  LoadingContent() {
    Column() {
      LoadingProgress()
        .width(32)
        .height(32)
        .color('#0A6BFF')

      Text('正在加载停车场数据...')
        .fontSize(14)
        .fontColor('#667085')
        .margin({ top: 12 })
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ top: 24 })
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Start)
  }

  @Builder
  ErrorContent() {
    Column() {
      Text(this.errorMessage)
        .fontSize(14)
        .fontColor('#B42318')
        .lineHeight(21)
        .width('100%')
        .margin({ bottom: 12 })

      Button('重新加载')
        .fontSize(14)
        .height(42)
        .backgroundColor('#0A6BFF')
        .fontColor('#FFFFFF')
        .borderRadius(21)
        .onClick(() => {
          this.loadData();
        })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
  }

  @Builder
  ParkingList() {
    List({ space: 12 }) {
      ForEach(this.parkingLots, (item: ParkingLot) => {
        ListItem() {
          this.ParkingCard(item)
        }
      }, (item: ParkingLot) => item.id.toString())

      if (this.selectedLot !== undefined) {
        ListItem() {
          this.DetailPanel(this.selectedLot)
        }
      }
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ left: 16, right: 16, bottom: 24 })
    .scrollBar(BarState.Off)
  }

  @Builder
  RecordList() {
    List({ space: 12 }) {
      if (this.records.length === 0) {
        ListItem() {
          Text('暂无停车记录')
            .fontSize(14)
            .fontColor('#667085')
            .width('100%')
            .padding({ top: 24 })
            .textAlign(TextAlign.Center)
        }
      } else {
        ForEach(this.records, (item: ParkingRecord) => {
          ListItem() {
            this.RecordCard(item)
          }
        }, (item: ParkingRecord) => item.id.toString())
      }
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ left: 16, right: 16, bottom: 24 })
    .scrollBar(BarState.Off)
  }

  build() {
    Column() {
      PageHeader({
        title: '智慧停车',
        subtitle: this.activeTab === 1 ? '查看历史停车记录' : '查询附近停车场与剩余车位'
      })

      Column() {
        this.SegmentControl()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 10, bottom: 14 })
      .alignItems(HorizontalAlign.Start)

      if (this.isLoading) {
        this.LoadingContent()
      } else if (this.errorMessage.length > 0) {
        Column() {
          this.ErrorContent()
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 16, right: 16, top: 2 })
        .alignItems(HorizontalAlign.Start)
      } else if (this.activeTab === 1) {
        this.RecordList()
      } else {
        this.ParkingList()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
