import {
  AppointmentRecord,
  NewsItem,
  ParkingLot,
  ParkingRecord,
  PaymentBill,
  ProfileActionItem,
  ServiceItem
} from '../model/Types';

// data/SmartCityData.ets
// 本文件集中存放教学案例使用的静态数据，便于第2章讲解 ArkTS 业务建模。

export const ALL_SERVICES: ServiceItem[] = [
  {
    id: 1,
    name: '城市地铁',
    description: '线路查询、首末班车和站点服务',
    icon: $r('app.media.subway'),
    category: '交通出行',
    route: 'pages/MetroPage'
  },
  {
    id: 2,
    name: '智慧巴士',
    description: '实时公交、到站提醒和换乘建议',
    icon: $r('app.media.bus'),
    category: '交通出行',
    route: 'pages/BusPage'
  },
  {
    id: 9,
    name: '智慧停车',
    description: '附近停车场、车位状态和停车记录',
    icon: $r('app.media.Police'),
    category: '交通出行',
    route: 'pages/ParkingPage'
  },
  {
    id: 3,
    name: '门诊预约',
    description: '医院挂号、预约记录和就诊提醒',
    icon: $r('app.media.hospital'),
    category: '医疗服务',
    route: 'pages/AppointmentPage'
  },
  {
    id: 4,
    name: '生活缴费',
    description: '水电燃气、物业费用一站式缴纳',
    icon: $r('app.media.pay'),
    category: '生活服务',
    route: 'pages/PaymentPage'
  },
  {
    id: 5,
    name: '违章查询',
    description: '车辆违章查询与处理进度提醒',
    icon: $r('app.media.Police'),
    category: '车主服务'
  },
  {
    id: 6,
    name: '社区服务',
    description: '社区公告、活动报名和便民事项',
    icon: $r('app.media.home'),
    category: '生活服务'
  },
  {
    id: 7,
    name: '城市资讯',
    description: '政策通知、民生新闻和城市活动',
    icon: $r('app.media.news'),
    category: '公共服务'
  },
  {
    id: 8,
    name: '个人中心',
    description: '个人资料、收藏服务和消息设置',
    icon: $r('app.media.user'),
    category: '个人服务'
  }
];

export const ALL_NEWS: NewsItem[] = [
  {
    id: 1,
    title: '智慧城市升级：数字化治理提升市民体验',
    content: '城市运行管理平台接入交通、医疗、社区等多类数据，让市民服务办理更便捷。',
    image: $r('app.media.hongmei'),
    date: '05-24',
    tag: '城市治理'
  },
  {
    id: 2,
    title: '新能源公交线路上线，绿色出行更加方便',
    content: '多条新能源公交线路投入运营，站点信息同步到智慧城市服务平台。',
    image: $r('app.media.home1'),
    date: '05-21',
    tag: '交通出行'
  },
  {
    id: 3,
    title: '政务大厅推出全天候自助服务专区',
    content: '市民可通过自助终端办理常用事项，减少排队等待时间。',
    image: $r('app.media.home2'),
    date: '05-18',
    tag: '政务服务'
  },
  {
    id: 4,
    title: '智慧社区平台上线，便民事项掌上办',
    content: '社区公告、活动报名、报修反馈等功能集中到移动端，提升社区服务效率。',
    image: $r('app.media.home'),
    date: '05-16',
    tag: '社区生活'
  }
];

export const PROFILE_ACTIONS: ProfileActionItem[] = [
  { id: 1, title: '我的预约', description: '查看挂号、政务和活动预约', route: 'pages/AppointmentPage' },
  { id: 2, title: '我的缴费', description: '查看近期缴费记录', route: 'pages/PaymentPage' },
  { id: 3, title: '消息通知', description: '管理服务提醒和公告消息', route: 'pages/MessagePage' },
  { id: 4, title: '系统设置', description: '账号、安全和通用设置', route: 'pages/SettingsPage' }
];

export const PARKING_LOTS: ParkingLot[] = [
  {
    id: 1,
    name: '市民广场地下停车场',
    address: '人民路 88 号市民广场 B1',
    distance: '580m',
    totalSpace: 320,
    freeSpace: 48,
    fee: '首小时 5 元，之后 3 元/小时',
    open: true
  },
  {
    id: 2,
    name: '智慧医院停车场',
    address: '健康路 16 号门诊楼东侧',
    distance: '1.2km',
    totalSpace: 180,
    freeSpace: 12,
    fee: '30 分钟内免费，之后 4 元/小时',
    open: true
  },
  {
    id: 3,
    name: '文化中心停车楼',
    address: '文化大道 9 号',
    distance: '2.1km',
    totalSpace: 260,
    freeSpace: 0,
    fee: '6 元/小时',
    open: false
  }
];

export const PARKING_RECORDS: ParkingRecord[] = [
  {
    id: 1,
    lotName: '市民广场地下停车场',
    plateNumber: '苏D A1234',
    startTime: '05-20 09:10',
    endTime: '05-20 11:25',
    fee: '11 元'
  },
  {
    id: 2,
    lotName: '智慧医院停车场',
    plateNumber: '苏D A1234',
    startTime: '05-18 14:00',
    endTime: '05-18 15:15',
    fee: '4 元'
  }
];

export const MOCK_PAYMENT_BILLS: PaymentBill[] = [
  {
    id: 1,
    type: '水费',
    accountNo: 'W20260524001',
    owner: '张明',
    amount: 38.6,
    deadline: '2026-06-05',
    status: '待缴费'
  },
  {
    id: 2,
    type: '电费',
    accountNo: 'E20260524002',
    owner: '张明',
    amount: 126.8,
    deadline: '2026-06-10',
    status: '待缴费'
  },
  {
    id: 3,
    type: '燃气费',
    accountNo: 'G20260524003',
    owner: '张明',
    amount: 52.4,
    deadline: '2026-06-08',
    status: '已缴费'
  }
];

export const MOCK_PAYMENT_JSON: string = JSON.stringify(MOCK_PAYMENT_BILLS);

export const APPOINTMENT_RECORDS: AppointmentRecord[] = [
  {
    id: 1,
    department: '内科',
    doctor: '李医生',
    visitDate: '2026-05-28 上午',
    period: '上午',
    patientName: '张明',
    phone: '13800000000',
    status: '已预约'
  }
];

export function searchServices(keyword: string): ServiceItem[] {
  if (keyword.trim().length === 0) {
    return ALL_SERVICES;
  }
  return ALL_SERVICES.filter((item: ServiceItem) => {
    return item.name.includes(keyword) || item.description.includes(keyword) || item.category.includes(keyword);
  });
}
