const http = require('http');
const url = require('url');

const PORT = 3000;

const parkingLots = [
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
  },
  {
    id: 4,
    name: '高铁新城换乘停车场',
    address: '站前路 1 号 P2 区',
    distance: '3.4km',
    totalSpace: 520,
    freeSpace: 136,
    fee: '8 元/次，24 小时内有效',
    open: true
  }
];

const parkingRecords = [
  {
    id: 1,
    lotName: '市民广场地下停车场',
    plateNumber: '苏D A1234',
    startTime: '2026-05-20 09:10',
    endTime: '2026-05-20 11:25',
    fee: '11 元'
  },
  {
    id: 2,
    lotName: '智慧医院停车场',
    plateNumber: '苏D A1234',
    startTime: '2026-05-18 14:00',
    endTime: '2026-05-18 15:15',
    fee: '4 元'
  }
];

const paymentBills = [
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

const appointments = [
  {
    id: 1,
    department: '内科',
    doctor: '李医生',
    visitDate: '2026-05-28',
    period: '上午',
    patientName: '张明',
    phone: '13800000000',
    status: '已预约'
  }
];

function sendJson(response, statusCode, payload) {
  response.writeHead(statusCode, {
    'Content-Type': 'application/json; charset=utf-8',
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET,POST,OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type'
  });
  response.end(JSON.stringify(payload));
}

function success(response, data) {
  sendJson(response, 200, {
    code: 0,
    message: 'success',
    data
  });
}

function failure(response, statusCode, message) {
  sendJson(response, statusCode, {
    code: statusCode,
    message,
    data: null
  });
}

function readBody(request) {
  return new Promise((resolve, reject) => {
    let body = '';
    request.on('data', chunk => {
      body += chunk;
    });
    request.on('end', () => {
      if (body.length === 0) {
        resolve({});
        return;
      }
      try {
        resolve(JSON.parse(body));
      } catch (error) {
        reject(new Error('请求体不是合法 JSON'));
      }
    });
    request.on('error', reject);
  });
}

function validateAppointment(payload) {
  if (!payload.patientName || !payload.phone || !payload.department || !payload.doctor || !payload.visitDate || !payload.period) {
    return '预约信息不完整';
  }
  if (!/^1[3-9]\d{9}$/.test(payload.phone)) {
    return '手机号格式不正确';
  }
  return '';
}

const server = http.createServer(async (request, response) => {
  const parsedUrl = url.parse(request.url, true);
  const pathname = parsedUrl.pathname;

  if (request.method === 'OPTIONS') {
    sendJson(response, 200, { code: 0, message: 'ok', data: null });
    return;
  }

  try {
    if (request.method === 'GET' && pathname === '/api/parking/lots') {
      success(response, parkingLots);
      return;
    }

    if (request.method === 'GET' && pathname === '/api/parking/records') {
      success(response, parkingRecords);
      return;
    }

    if (request.method === 'GET' && pathname === '/api/payments/bills') {
      success(response, paymentBills);
      return;
    }

    if (request.method === 'POST' && pathname === '/api/payments/pay') {
      const payload = await readBody(request);
      const bill = paymentBills.find(item => item.id === Number(payload.id));
      if (!bill) {
        failure(response, 404, '未找到账单');
        return;
      }
      bill.status = '已缴费';
      success(response, bill);
      return;
    }

    if (request.method === 'GET' && pathname === '/api/appointments') {
      success(response, appointments);
      return;
    }

    if (request.method === 'POST' && pathname === '/api/appointments') {
      const payload = await readBody(request);
      const message = validateAppointment(payload);
      if (message) {
        failure(response, 400, message);
        return;
      }
      const appointment = {
        id: Date.now(),
        department: payload.department,
        doctor: payload.doctor,
        visitDate: payload.visitDate,
        period: payload.period,
        patientName: payload.patientName,
        phone: payload.phone,
        status: '已预约'
      };
      appointments.unshift(appointment);
      success(response, appointment);
      return;
    }

    failure(response, 404, '接口不存在');
  } catch (error) {
    failure(response, 500, error.message || '服务器错误');
  }
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Smart city teaching API is running at http://127.0.0.1:${PORT}`);
});
