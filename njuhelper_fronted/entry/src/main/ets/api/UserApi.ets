import http from '@ohos.net.http';
import { HttpUtil } from '../utils/HttpUtil';
import { ApiResponse } from '../model/Response';
import { UserInfo } from '../model/User';
import { LoginDTO } from '../model/User';
export class UserApi {

  // 1. 获取用户详情
  static async getUserDetail(username: string): Promise<ApiResponse<UserInfo>> {
    return HttpUtil.request<ApiResponse<UserInfo>>(
      `/api/accounts/${username}`,
      http.RequestMethod.GET
    );
  }

  // 2. 注册
  static async register(user: UserInfo): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      `/api/accounts`,
      http.RequestMethod.POST,
      user
    );
  }

  // 3. 登录
  static async login(data: LoginDTO) {
    // 错误修复 1：在 request 后加上 <ApiResponse<string>>
    return HttpUtil.request<ApiResponse<string>>(
      '/api/accounts/login',
      // 错误修复 2：把 'POST' 改成 http.RequestMethod.POST
      http.RequestMethod.POST,
      data
    );
  }
}