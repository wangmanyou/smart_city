# 智慧城市本地教学接口

本目录提供一个零数据库的 Node.js 后端，用于配合 HarmonyOS NEXT 智慧城市 APP 教材案例。

## 启动接口

```bash
npm start
```

启动成功后，接口地址为：

```text
http://127.0.0.1:3000
```

## 已提供接口

- `GET /api/parking/lots`：查询附近停车场
- `GET /api/parking/records`：查询停车记录
- `GET /api/payments/bills`：查询生活缴费账单
- `POST /api/payments/pay`：提交缴费
- `GET /api/appointments`：查询门诊预约记录
- `POST /api/appointments`：提交门诊预约

## 真机调试说明

如果使用真机调试，`127.0.0.1` 表示手机本机，不是电脑。

请在 `entry/src/main/ets/api/HttpClient.ets` 中把：

```text
http://127.0.0.1:3000
```

改为电脑在同一局域网下的 IP，例如：

```text
http://192.168.1.20:3000
```
