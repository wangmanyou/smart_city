# 智慧城市 APP 教材总案例工程说明

本工程是 HarmonyOS NEXT 智慧城市 APP 的完整总案例。教材写作时不需要把工程拆成多个小项目，而是按章节逐步讲解本工程中的不同模块。

## 工程定位

本工程用于支撑整本教材的项目主线：

```text
智慧城市 APP 项目创建 -> ArkTS 数据建模 -> 首页设计 -> 全部服务 -> 智慧停车 -> 生活缴费 -> 门诊预约 -> 个人中心 -> 综合发布
```

代码允许先完整存在，教材正文按章节拆解讲解。

## 目录说明

```text
entry/src/main/ets/
  api/                 网络请求封装
  Components/          可复用 UI 组件
  data/                静态教学数据
  model/               数据类型与兼容导出
  pages/               页面文件
```

## 核心文件说明

### model

```text
model/Types.ets
```

定义服务、新闻、停车、缴费、预约、个人中心等模块的数据结构。适合在教材第2章讲解 ArkTS 接口、对象数组和业务建模。

```text
model/DataModel.ets
```

兼容旧引用的统一导出文件。教材正文建议优先引用 `Types.ets`、`SmartCityData.ets` 和 `api/` 下的具体文件。

### data

```text
data/SmartCityData.ets
```

存放智慧城市 APP 的静态教学数据，包括服务入口、新闻资讯、停车场、缴费账单、预约记录等。

### api

```text
api/HttpClient.ets
api/ParkingApi.ets
api/PaymentApi.ets
api/AppointmentApi.ets
```

封装本地教学后端接口。适合在网络请求和 JSON 解析章节讲解。

### pages

```text
pages/Index.ets
```

应用入口页，负责底部 Tab 导航和首页、服务、新闻、我的四个主页面切换。

```text
pages/HomePage.ets
```

智慧城市首页，包含搜索栏、轮播图、服务入口和新闻预览。

```text
pages/AllServicesPage.ets
```

全部服务页面，展示所有城市服务入口，并通过路由进入业务页面。

```text
pages/NewsPage.ets
```

新闻列表页面，复用 `NewsItemView` 组件展示新闻数据。

```text
pages/ProfilePage.ets
```

个人中心首页，展示用户信息和常用个人功能入口。

```text
pages/ParkingPage.ets
```

智慧停车页面，展示停车场列表、停车场详情、停车记录和加载状态。

```text
pages/PaymentPage.ets
```

生活缴费页面，通过 HTTP 请求本地后端，展示缴费账单并模拟缴费提交。

```text
pages/AppointmentPage.ets
```

门诊预约页面，展示预约表单、预约提交和预约记录。

```text
pages/SettingsPage.ets
```

设置页面，展示开关组件、主题状态和简单体验优化。

## 教材章节映射建议

| 教材单元 | 建议讲解文件 | 重点 |
| --- | --- | --- |
| 单元1 项目创建 | `module.json5`、`EntryAbility.ets`、`Index.ets` | 工程结构、Stage 模型、页面入口 |
| 单元2 ArkTS 数据基础 | `model/Types.ets`、`data/SmartCityData.ets` | 接口、数组、对象、函数、业务建模 |
| 单元3 首页设计 | `pages/HomePage.ets`、`Components/NewsItemView.ets` | ArkUI 布局、组件、轮播、列表 |
| 单元4 全部服务 | `pages/Index.ets`、`pages/AllServicesPage.ets` | Tabs、页面导航、服务入口 |
| 单元5 智慧停车 | `pages/ParkingPage.ets`、`api/ParkingApi.ets` | 列表、详情、状态展示、异步加载 |
| 单元6 生活缴费 | `pages/PaymentPage.ets`、`api/HttpClient.ets`、`api/PaymentApi.ets`、`server/` | 网络请求、JSON、异常处理 |
| 单元7 门诊预约 | `pages/AppointmentPage.ets`、`storage/AppointmentStore.ets`、`utils/NotificationUtil.ets` | 表单、本地存储、通知提醒 |
| 单元8 个人中心 | `pages/ProfilePage.ets`、`pages/SettingsPage.ets` | 个人中心、设置、体验优化 |
| 单元9 综合发布 | 全工程 | 整合、测试、打包、发布 |

## 本地后端

生活缴费和停车模块当前使用 `server/` 下的 Node.js 教学后端。门诊预约模块已经改为 HarmonyOS 原生 Preferences 本地存储，并在预约成功后发布本地通知。

启动方式：

```bash
cd server
npm start
```

如果使用真机调试，需要把 `api/HttpClient.ets` 中的 `127.0.0.1` 改成电脑在同一局域网中的 IP 地址。

## 后续整理建议

- 后续加入 AI 能力时，可优先放在智慧停车详情页，做停车信息语音播报。
- 门诊预约已经接入 Preferences 和本地通知，后续可继续扩展为 relationalStore 关系型数据库版本。
- 代码进入教材正文前，应按章节筛选，不必一次性展示完整工程。
