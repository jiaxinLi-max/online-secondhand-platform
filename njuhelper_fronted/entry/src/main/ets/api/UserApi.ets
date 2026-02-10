// import http from '@ohos.net.http';
// import { HttpUtil } from '../utils/HttpUtil';
// import { ApiResponse } from '../model/Response';
// import { UserInfo,UserInfoRequest } from '../model/User';
// import { LoginDTO } from '../model/User';
//
// const USER_PATH: string = '/api/accounts';
//
// export class UserApi {
//
//   // 1. 获取用户详情
//   static async getUserDetail(username: string): Promise<ApiResponse<UserInfo>> {
//     return HttpUtil.request<ApiResponse<UserInfo>>(
//       `/api/accounts/${username}`,
//       http.RequestMethod.GET
//     );
//   }
//
//
//   // 2. 注册
//   static async register(user: UserInfo): Promise<ApiResponse<string>> {
//     return HttpUtil.request<ApiResponse<string>>(
//       `/api/accounts`,
//       http.RequestMethod.POST,
//       user
//     );
//   }
//
//   // 3. 登录
//   static async login(data: LoginDTO) {
//     // 错误修复 1：在 request 后加上 <ApiResponse<string>>
//     return HttpUtil.request<ApiResponse<string>>(
//       '/api/accounts/login',
//       // 错误修复 2：把 'POST' 改成 http.RequestMethod.POST
//       http.RequestMethod.POST,
//       data
//     );
//   }
//
//   static async updateProduct(post: UserInfoRequest): Promise<ApiResponse<string>> {
//     // PUT 请求体包含完整的更新数据
//     return HttpUtil.request<ApiResponse<string>>(
//       USER_PATH,
//       http.RequestMethod.PUT,
//       post
//     );
//   }
//
//
// }
import http from '@ohos.net.http';
import { HttpUtil } from '../utils/HttpUtil';
import { ApiResponse } from '../model/Response';
import { UserInfo, UserInfoRequest, LoginDTO } from '../model/User';
const USER_PATH: string = '/api/accounts';
export class UserApi {

  static async getUserDetail(username: string): Promise<ApiResponse<UserInfo>> {
    return HttpUtil.request<ApiResponse<UserInfo>>(
      `${USER_PATH}/${username}`,
      http.RequestMethod.GET
    );
  }

  static async register(user: UserInfo): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      USER_PATH,
      http.RequestMethod.POST,
      user
    );
  }

  static async login(data: LoginDTO): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      `${USER_PATH}/login`,
      http.RequestMethod.POST,
      data
    );
  }

  static async updateUser(post: UserInfoRequest): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      USER_PATH,
      http.RequestMethod.PUT,
      post
    );
  }

  static async uploadAvatar(buffer: ArrayBuffer, filename: string = 'avatar.jpg'): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      `${USER_PATH}/upload`,
      http.RequestMethod.POST,
      buffer,
      { 'Content-Type': 'application/octet-stream', 'file-name': filename }
    );
  }
}
