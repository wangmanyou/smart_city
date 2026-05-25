import http from '@ohos.net.http';
import { ApiResponse } from '../model/Types';

// api/HttpClient.ets
// 本文件统一封装 HTTP 请求，后续网络相关章节只需要关注业务 API。

// 使用真机或模拟器访问电脑本地 Node 服务时，不能写 127.0.0.1。
// 请填写电脑在同一局域网下的 IPv4 地址；当前电脑地址为 192.168.68.200。
const API_BASE_URL: string = 'http://192.168.68.200:3000';

export async function requestApi<T>(path: string, method: http.RequestMethod, body?: object): Promise<T> {
  const request = http.createHttp();
  try {
    const response = await request.request(API_BASE_URL + path, {
      method: method,
      header: {
        'Content-Type': 'application/json'
      },
      extraData: body === undefined ? undefined : JSON.stringify(body),
      expectDataType: http.HttpDataType.STRING,
      connectTimeout: 5000,
      readTimeout: 5000
    });

    if (response.responseCode < 200 || response.responseCode >= 300) {
      throw new Error('HTTP status code: ' + response.responseCode.toString());
    }

    const resultText: string = response.result.toString();
    const apiResult: ApiResponse<T> = JSON.parse(resultText) as ApiResponse<T>;
    if (apiResult.code !== 0) {
      throw new Error(apiResult.message);
    }
    return apiResult.data;
  } catch (error) {
    throw new Error('Network request failed.');
  } finally {
    request.destroy();
  }
}
