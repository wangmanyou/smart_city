import { common } from '@kit.AbilityKit';
import { notificationManager } from '@kit.NotificationKit';
import { AppointmentRecord } from '../model/Types';

export async function publishAppointmentNotification(context: common.UIAbilityContext, record: AppointmentRecord): Promise<void> {
  try {
    const enabled = await notificationManager.isNotificationEnabled();
    if (!enabled) {
      await notificationManager.requestEnableNotification(context);
    }

    await notificationManager.publish({
      id: record.id,
      notificationSlotType: notificationManager.SlotType.SOCIAL_COMMUNICATION,
      content: {
        notificationContentType: notificationManager.ContentType.NOTIFICATION_CONTENT_BASIC_TEXT,
        normal: {
          title: '门诊预约成功',
          text: record.department + ' ' + record.doctor + '，' + record.visitDate + ' ' + record.period,
          additionalText: record.patientName
        }
      }
    });
  } catch (error) {
    console.error('Publish appointment notification failed.');
  }
}
