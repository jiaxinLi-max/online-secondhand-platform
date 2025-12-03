import http from '@ohos.net.http';

// 替换为你后端的实际IP
const BASE_URL = "http://10.52.11.137";

export class HttpUtil {

  // 使用泛型 T，避免使用 any
  static async request<T>(
    url: string,
    method: http.RequestMethod,
    data?: Object,
    extraHeaders?: Record<string, string>
  ): Promise<T> {

    const httpRequest = http.createHttp();

    // 获取 Token
    const token = AppStorage.Get<string>('token') || '';

    const headers: Record<string, string> = {
      'Content-Type': 'application/json',
      'token': token
    };

    try {
      const response = await httpRequest.request(BASE_URL + url, {
        method: method,
        header: headers,
        // 如果是 POST/PUT，且有 data，则传递
        extraData: data,
        readTimeout: 10000,
        connectTimeout: 10000
      });

      if (response.responseCode === 200) {
        // --- 修复重点 ---
        // response.result 默认是 string | Object | ArrayBuffer
        // 我们将其断言为 string，然后 JSON.parse
        const resultStr = response.result as string;

        // JSON.parse 返回的是 any/Object，ArkTS 需要我们断言它为泛型 T
        const resData = JSON.parse(resultStr) as T;

        return resData;
      } else {
        return Promise.reject(`HTTP Error: ${response.responseCode}`);
      }
    } catch (err) {
      // 错误处理也需要转化为字符串，避免 unknown
      return Promise.reject(JSON.stringify(err));
    } finally {
      httpRequest.destroy();
    }
  }
}