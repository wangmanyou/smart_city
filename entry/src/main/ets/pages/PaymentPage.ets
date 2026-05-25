import { PageHeader } from '../Components/PageHeader';
import { payBill, requestPaymentBills } from '../api/PaymentApi';
import { PaymentBill } from '../model/Types';

@Entry
@Component
struct PaymentPage {
  @State private bills: PaymentBill[] = [];
  @State private isLoading: boolean = true;
  @State private errorMessage: string = '';
  @State private payingId: number = 0;

  aboutToAppear(): void {
    this.loadBills();
  }

  private async loadBills(): Promise<void> {
    this.isLoading = true;
    this.errorMessage = '';
    try {
      this.bills = await requestPaymentBills();
    } catch (error) {
      this.errorMessage = '缴费数据加载失败，请确认本地 Node 后端已启动';
    }
    this.isLoading = false;
  }

  private isPending(item: PaymentBill): boolean {
    return item.status === '待缴费';
  }

  private async handlePay(item: PaymentBill): Promise<void> {
    if (!this.isPending(item)) {
      return;
    }
    this.payingId = item.id;
    this.errorMessage = '';
    try {
      const paidBill: PaymentBill = await payBill(item.id);
      this.bills = this.bills.map((bill: PaymentBill) => {
        return bill.id === paidBill.id ? paidBill : bill;
      });
    } catch (error) {
      this.errorMessage = '缴费提交失败，请确认本地 Node 后端已启动';
    }
    this.payingId = 0;
  }

  @Builder
  BillCard(item: PaymentBill) {
    Column() {
      Row() {
        Text(item.type)
          .fontSize(17)
          .fontWeight(FontWeight.Bold)
          .fontColor('#17233D')

        Blank()

        Text(item.status)
          .fontSize(12)
          .fontColor(this.isPending(item) ? '#B54708' : '#067647')
          .backgroundColor(this.isPending(item) ? '#FFFAEB' : '#ECFDF3')
          .borderRadius(10)
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      }
      .width('100%')

      Text('户号：' + item.accountNo)
        .fontSize(13)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 10 })

      Text('户主：' + item.owner + '    截止日期：' + item.deadline)
        .fontSize(13)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 6 })

      Row() {
        Text('¥' + item.amount.toFixed(2))
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#0A6BFF')

        Blank()

        Button(this.payingId === item.id ? '提交中' : (this.isPending(item) ? '立即缴费' : '查看详情'))
          .fontSize(13)
          .height(34)
          .backgroundColor(this.isPending(item) ? '#0A6BFF' : '#E4E7EC')
          .fontColor(this.isPending(item) ? '#FEFEFF' : '#344054')
          .borderRadius(17)
          .enabled(this.payingId === 0)
          .stateEffect(false)
          .onClick(() => {
            this.handlePay(item);
          })
      }
      .width('100%')
      .margin({ top: 12 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FEFEFF')
    .borderRadius(14)
  }

  build() {
    Column() {
      PageHeader({
        title: '生活缴费',
        subtitle: '查询并缴纳水电燃气账单'
      })

      Text('从本地 Node 后端请求水费、电费和燃气费账单')
        .fontSize(14)
        .fontColor('#667085')
        .width('90%')
        .margin({ top: 12, bottom: 14 })

      if (this.isLoading) {
        Text('正在请求缴费数据...')
          .fontSize(14)
          .fontColor('#667085')
          .margin({ top: 40 })
      } else if (this.errorMessage.length > 0) {
        Column() {
          Text(this.errorMessage)
            .fontSize(14)
            .fontColor('#B42318')
            .margin({ bottom: 12 })

          Button('重新加载')
            .fontSize(14)
            .height(42)
            .backgroundColor('#0A6BFF')
            .fontColor('#FFFFFF')
            .borderRadius(21)
            .onClick(() => {
              this.loadBills();
            })
        }
        .width('90%')
        .padding(16)
        .margin({ top: 24 })
        .backgroundColor('#FEFEFF')
        .borderRadius(16)
      } else {
        List({ space: 12 }) {
          ForEach(this.bills, (item: PaymentBill) => {
            ListItem() {
              this.BillCard(item)
            }
          }, (item: PaymentBill) => item.id.toString())
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 16, right: 16, bottom: 24 })
        .scrollBar(BarState.Off)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
