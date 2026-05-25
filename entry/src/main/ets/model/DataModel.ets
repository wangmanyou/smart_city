// model/DataModel.ets
// 兼容旧引用的统一导出文件。教材正文建议直接引用 model、data、api 三层中的具体文件。

export {
  ApiResponse,
  AppointmentPayload,
  AppointmentRecord,
  NewsItem,
  ParkingLot,
  ParkingRecord,
  PayBillPayload,
  PaymentBill,
  ProfileActionItem,
  ServiceItem
} from './Types';

export {
  ALL_NEWS,
  ALL_SERVICES,
  APPOINTMENT_RECORDS,
  MOCK_PAYMENT_BILLS,
  MOCK_PAYMENT_JSON,
  PARKING_LOTS,
  PARKING_RECORDS,
  PROFILE_ACTIONS,
  searchServices
} from '../data/SmartCityData';

export { requestParkingLots, requestParkingRecords } from '../api/ParkingApi';
export { payBill, requestPaymentBills } from '../api/PaymentApi';
export { createAppointment, requestAppointments } from '../api/AppointmentApi';
