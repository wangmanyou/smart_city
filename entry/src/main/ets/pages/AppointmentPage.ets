import { common } from '@kit.AbilityKit';
import { PageHeader } from '../Components/PageHeader';
import { AppointmentPayload, AppointmentRecord } from '../model/Types';
import { loadAppointmentRecords, saveAppointment } from '../storage/AppointmentStore';
import { publishAppointmentNotification } from '../utils/NotificationUtil';

@Entry
@Component
struct AppointmentPage {
  @State private patientName: string = '张明';
  @State private phone: string = '13800000000';
  @State private selectedDepartment: string = '内科';
  @State private selectedDoctor: string = '李医生';
  @State private selectedDate: string = '2026-05-28';
  @State private selectedPeriod: string = '上午';
  @State private records: AppointmentRecord[] = [];
  @State private isLoading: boolean = true;
  @State private isSubmitting: boolean = false;
  @State private message: string = '';
  @State private activeTab: number = 0;

  private departments: string[] = ['内科', '外科', '儿科', '口腔科'];
  private doctors: string[] = ['李医生', '王医生', '陈医生', '周医生'];
  private periods: string[] = ['上午', '下午'];

  private getAbilityContext(): common.UIAbilityContext | undefined {
    const context = this.getUIContext().getHostContext();
    if (context === undefined) {
      return undefined;
    }
    return context as common.UIAbilityContext;
  }

  aboutToAppear(): void {
    this.loadRecords();
  }

  private async loadRecords(): Promise<void> {
    this.isLoading = true;
    this.message = '';
    const context = this.getAbilityContext();
    if (context === undefined) {
      this.message = '应用上下文获取失败';
      this.isLoading = false;
      return;
    }
    try {
      this.records = await loadAppointmentRecords(context);
    } catch (error) {
      this.message = '预约记录加载失败，请稍后重试';
    }
    this.isLoading = false;
  }

  private formatDate(value: Date): string {
    const year: number = value.getFullYear();
    const month: string = (value.getMonth() + 1).toString().padStart(2, '0');
    const day: string = value.getDate().toString().padStart(2, '0');
    return year.toString() + '-' + month + '-' + day;
  }

  private validateForm(): string {
    if (this.patientName.trim().length === 0) {
      return '请输入就诊人姓名';
    }
    if (!/^1[3-9]\d{9}$/.test(this.phone)) {
      return '请输入正确的手机号';
    }
    return '';
  }

  private async submitAppointment(): Promise<void> {
    const error: string = this.validateForm();
    if (error.length > 0) {
      this.message = error;
      return;
    }

    const payload: AppointmentPayload = {
      department: this.selectedDepartment,
      doctor: this.selectedDoctor,
      visitDate: this.selectedDate,
      period: this.selectedPeriod,
      patientName: this.patientName,
      phone: this.phone
    };

    this.isSubmitting = true;
    this.message = '';
    const context = this.getAbilityContext();
    if (context === undefined) {
      this.message = '应用上下文获取失败';
      this.isSubmitting = false;
      return;
    }
    try {
      const newRecord: AppointmentRecord = await saveAppointment(context, payload);
      this.records = [newRecord, ...this.records];
      this.message = '预约提交成功';
      this.activeTab = 1;
      await publishAppointmentNotification(context, newRecord);
    } catch (error) {
      this.message = '预约提交失败，请稍后重试';
    }
    this.isSubmitting = false;
  }

  @Builder
  SegmentControl() {
    Row() {
      Text('预约信息')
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

      Text('预约记录')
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
  DepartmentGroup() {
    Column() {
      Text('选择科室')
        .fontSize(14)
        .fontColor('#667085')
        .width('100%')
        .margin({ bottom: 8 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.departments, (item: string) => {
          Text(item)
            .fontSize(13)
            .fontColor(this.selectedDepartment === item ? '#FEFEFF' : '#344054')
            .textAlign(TextAlign.Center)
            .height(34)
            .padding({ left: 18, right: 18 })
            .backgroundColor(this.selectedDepartment === item ? '#0A6BFF' : '#E4E7EC')
            .borderRadius(17)
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.selectedDepartment = item;
            })
        }, (item: string) => item)
      }
      .width('100%')
    }
    .width('100%')
    .margin({ bottom: 12 })
  }

  @Builder
  DoctorGroup() {
    Column() {
      Text('选择医生')
        .fontSize(14)
        .fontColor('#667085')
        .width('100%')
        .margin({ bottom: 8 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.doctors, (item: string) => {
          Text(item)
            .fontSize(13)
            .fontColor(this.selectedDoctor === item ? '#FEFEFF' : '#344054')
            .textAlign(TextAlign.Center)
            .height(34)
            .padding({ left: 18, right: 18 })
            .backgroundColor(this.selectedDoctor === item ? '#0A6BFF' : '#E4E7EC')
            .borderRadius(17)
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.selectedDoctor = item;
            })
        }, (item: string) => item)
      }
      .width('100%')
    }
    .width('100%')
    .margin({ bottom: 12 })
  }

  @Builder
  PeriodGroup() {
    Column() {
      Text('选择时段')
        .fontSize(14)
        .fontColor('#667085')
        .width('100%')
        .margin({ bottom: 8 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.periods, (item: string) => {
          Text(item)
            .fontSize(13)
            .fontColor(this.selectedPeriod === item ? '#FEFEFF' : '#344054')
            .textAlign(TextAlign.Center)
            .height(34)
            .padding({ left: 18, right: 18 })
            .backgroundColor(this.selectedPeriod === item ? '#0A6BFF' : '#E4E7EC')
            .borderRadius(17)
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.selectedPeriod = item;
            })
        }, (item: string) => item)
      }
      .width('100%')
    }
    .width('100%')
    .margin({ bottom: 12 })
  }

  @Builder
  FormPanel() {
    Column() {
      Text('填写预约信息')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#17233D')
        .width('100%')
        .margin({ bottom: 14 })

      TextInput({ placeholder: '请输入就诊人姓名', text: this.patientName })
        .height(42)
        .backgroundColor('#F4F7FB')
        .borderRadius(12)
        .margin({ bottom: 12 })
        .onChange((value: string) => {
          this.patientName = value;
        })

      TextInput({ placeholder: '请输入手机号', text: this.phone })
        .height(42)
        .type(InputType.PhoneNumber)
        .backgroundColor('#F4F7FB')
        .borderRadius(12)
        .margin({ bottom: 14 })
        .onChange((value: string) => {
          this.phone = value;
        })

      this.DepartmentGroup()

      this.DoctorGroup()

      Text('选择日期')
        .fontSize(14)
        .fontColor('#667085')
        .width('100%')
        .margin({ bottom: 8 })

      CalendarPicker({ selected: new Date(this.selectedDate) })
        .height(42)
        .backgroundColor('#F4F7FB')
        .borderRadius(12)
        .margin({ bottom: 12 })
        .onChange((value: Date) => {
          this.selectedDate = this.formatDate(value);
        })

      this.PeriodGroup()

      Button(this.isSubmitting ? '提交中...' : '提交预约')
        .width('100%')
        .height(42)
        .fontSize(15)
        .enabled(!this.isSubmitting)
        .backgroundColor('#0A6BFF')
        .fontColor('#FEFEFF')
        .borderRadius(21)
        .onClick(() => {
          this.submitAppointment();
        })

      if (this.message.length > 0) {
        Text(this.message)
          .fontSize(12)
          .fontColor(this.message === '预约提交成功' ? '#067647' : '#B42318')
          .lineHeight(18)
          .margin({ top: 12 })
      }
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FEFEFF')
    .borderRadius(16)
  }

  @Builder
  RecordCard(item: AppointmentRecord) {
    Column() {
      Row() {
        Text(item.department + '  ' + item.doctor)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#17233D')

        Blank()

        Text(item.status)
          .fontSize(12)
          .fontColor('#067647')
          .backgroundColor('#ECFDF3')
          .borderRadius(10)
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      }
      .width('100%')

      Text('就诊人：' + item.patientName + '    手机：' + item.phone)
        .fontSize(13)
        .fontColor('#667085')
        .width('100%')
        .margin({ top: 8 })

      Text('预约时间：' + item.visitDate + ' ' + item.period)
        .fontSize(13)
        .fontColor('#0A6BFF')
        .width('100%')
        .margin({ top: 6 })
    }
    .width('100%')
    .padding(14)
    .backgroundColor('#FEFEFF')
    .borderRadius(14)
  }

  @Builder
  RecordList() {
    List({ space: 12 }) {
      if (this.isLoading) {
        ListItem() {
          Text('正在加载预约记录...')
            .fontSize(14)
            .fontColor('#667085')
            .width('100%')
            .padding({ top: 24 })
            .textAlign(TextAlign.Center)
        }
      } else if (this.records.length === 0) {
        ListItem() {
          Text('暂无预约记录')
            .fontSize(14)
            .fontColor('#667085')
            .width('100%')
            .padding({ top: 24 })
            .textAlign(TextAlign.Center)
        }
      } else {
        ForEach(this.records, (item: AppointmentRecord) => {
          ListItem() {
            this.RecordCard(item)
          }
        }, (item: AppointmentRecord) => item.id.toString())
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
        title: '门诊预约',
        subtitle: this.activeTab === 1 ? '查看我的预约记录' : '填写就诊信息并提交预约'
      })

      Column() {
        this.SegmentControl()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 10, bottom: 14 })
      .alignItems(HorizontalAlign.Start)

      if (this.activeTab === 0) {
        Scroll() {
          Column() {
            this.FormPanel()
          }
          .width('100%')
          .padding({ left: 16, right: 16, bottom: 24 })
        }
        .width('100%')
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      } else {
        this.RecordList()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F4F7FB')
  }
}
