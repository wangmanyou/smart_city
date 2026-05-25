// model/Types.ets
// 本文件只定义智慧城市 APP 中各模块共用的数据结构。

export interface ApiResponse<T> {
  code: number;
  message: string;
  data: T;
}

export interface ServiceItem {
  id: number;
  name: string;
  description: string;
  icon: Resource;
  category: string;
  route?: string;
}

export interface NewsItem {
  id: number;
  title: string;
  content: string;
  image: Resource;
  date: string;
  tag: string;
}

export interface ProfileActionItem {
  id: number;
  title: string;
  description: string;
  route?: string;
}

export interface ParkingLot {
  id: number;
  name: string;
  address: string;
  distance: string;
  totalSpace: number;
  freeSpace: number;
  fee: string;
  open: boolean;
}

export interface ParkingRecord {
  id: number;
  lotName: string;
  plateNumber: string;
  startTime: string;
  endTime: string;
  fee: string;
}

export interface PaymentBill {
  id: number;
  type: string;
  accountNo: string;
  owner: string;
  amount: number;
  deadline: string;
  status: string;
}

export interface AppointmentRecord {
  id: number;
  department: string;
  doctor: string;
  visitDate: string;
  period: string;
  patientName: string;
  phone: string;
  status: string;
}

export interface AppointmentPayload {
  department: string;
  doctor: string;
  visitDate: string;
  period: string;
  patientName: string;
  phone: string;
}

export interface PayBillPayload {
  id: number;
}
