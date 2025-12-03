import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import {  UserApi} from '../api/UserApi';
//import { ApiResponse } from '../model/Response';
import { UserInfoRequest} from '../model/User';

// 用户信息类型
interface UserInfo {
  username: string;
  name?: string;
  role?: string;
  avatar?: string;
  telephone?: string;
  email?: string;
  location?: string;
}

// 后端通用响应
interface ApiResponse {
  code: string;
  msg: string | null;
  data: boolean | UserInfo | null;
}

// 更新参数
interface UpdateUserParams {
  username: string;
  password?: string;
  name?: string;
  avatar?: string;
  role?: string;
  telephone?: string;
  email?: string;
  location?: string;
}

@Entry
@Component
struct EditProfilePage {
  @State name: string = '';
  @State email: string = '';
  @State telephone: string = '';
  @State location: string = '';
  @State avatar: string = '';
  @State message: string = '';
  @State isLoading: boolean = false;

  private readonly BASE_URL: string = "http://10.52.11.137:8080/api/accounts";
  private token: string = '';
  private currentUsername: string = '';
  private originalUserInfo: UserInfo | null = null;

  async aboutToAppear() {
    this.token = await AppStorage.Get<string>('token') || '';
    this.currentUsername = await AppStorage.Get<string>('currentUsername') || '';

    if (!this.token || !this.currentUsername) {
      promptAction.showToast({ message: '请先登录' });
      return;
    }

    const params = router.getParams() as Record<string, string> | null;
    if (params && params.userInfo) {
      try {
        const parsed: UserInfo = JSON.parse(params.userInfo);
        this.originalUserInfo = parsed;
        this.fillForm(parsed);
      } catch (err) {
        console.error("解析路由参数失败:", err);
        await this.fetchUserInfo();
      }
    } else {
      await this.fetchUserInfo();
    }
  }

  private fillForm(info: UserInfo) {
    this.name = info.name || '';
    this.email = info.email || '';
    this.telephone = info.telephone || '';
    this.location = info.location || '';
    this.avatar = info.avatar || '';
  }

  private async fetchUserInfo() {
    const httpRequest = http.createHttp();
    try {
      const res = await httpRequest.request(`${this.BASE_URL}/${this.currentUsername}`, {
        method: http.RequestMethod.GET,
        header: { token: this.token },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        const result: ApiResponse = JSON.parse(res.result.toString()) as ApiResponse;
        if (result.code === "200" && result.data && typeof result.data === 'object') {
          this.originalUserInfo = result.data as UserInfo;
          this.fillForm(this.originalUserInfo);
        } else {
          promptAction.showToast({ message: result.msg || '获取用户信息失败' });
        }
      } else {
        promptAction.showToast({ message: `服务器错误: ${res.responseCode}` });
      }
    } catch (err) {
      console.error("获取用户信息异常:", err);
      promptAction.showToast({ message: '网络请求异常' });
    } finally {
      httpRequest.destroy();
    }
  }

  private validatePhone(phone: string): boolean {
    return /^1[3-9]\d{9}$/.test(phone);
  }

  private validateEmail(email: string): boolean {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
  }

  private async updateUserInfo(params: UpdateUserParams): Promise<ApiResponse> {
    const httpRequest = http.createHttp();
    try {
      const res = await httpRequest.request(this.BASE_URL, {
        method: http.RequestMethod.PUT,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        extraData: params,
        expectDataType: http.HttpDataType.STRING
      });
      return JSON.parse(res.result.toString()) as ApiResponse;
    } catch (err) {
      console.error("PUT 请求异常:", err);
      throw new Error(String(err));
    } finally {
      httpRequest.destroy();
    }
  }

  async saveChanges() {
    if (!this.token || !this.currentUsername) {
      promptAction.showToast({ message: '请先登录' });
      return;
    }

    if (this.telephone && !this.validatePhone(this.telephone)) {
      promptAction.showToast({ message: '手机号格式不正确' });
      return;
    }
    if (this.email && !this.validateEmail(this.email)) {
      promptAction.showToast({ message: '邮箱格式不正确' });
      return;
    }

    const updateParams: UpdateUserParams = {
      username: this.currentUsername,
      name: this.name,
      email: this.email,
      telephone: this.telephone,
      location: this.location,
      avatar: this.avatar,
      role: this.originalUserInfo?.role
    };

    this.isLoading = true;
    this.message = '正在保存...';

    try {
      const resp = await this.updateUserInfo(updateParams);
      console.info('PUT 解析后 resp:', JSON.stringify(resp));

      if (resp.code === "200" && resp.data === true) {
        this.message = '更新成功';
        promptAction.showToast({ message: '个人信息更新成功' });
        setTimeout(() => router.back(), 900);
      } else {
        this.message = resp.msg || '更新失败';
        promptAction.showToast({ message: this.message });
      }
    } catch (err) {
      console.error('保存修改异常:', err);
      promptAction.showToast({ message: '网络异常' });
    } finally {
      this.isLoading = false;
    }
  }

  build() {
    Column() {
      Row() {
        Text("< 返回").onClick(() => router.back()).fontSize(18).fontColor(Color.White).margin({ left: 15 });
        Text("编辑个人信息").fontSize(20).fontWeight(FontWeight.Bold).fontColor(Color.White).margin({ left: 20 });
        Blank();
      }
      .width("100%")
      .height(56)
      .backgroundColor("#f6dd84")
      .alignItems(VerticalAlign.Center);

      Scroll() {
        Column() {
          Text("头像 URL")
          TextInput({ text: this.avatar }).onChange(v => this.avatar = v);
          Text("姓名")
          TextInput({ text: this.name }).onChange(v => this.name = v);
          Text("邮箱")
          TextInput({ text: this.email }).onChange(v => this.email = v);
          Text("电话")
          TextInput({ text: this.telephone }).onChange(v => this.telephone = v);
          Text("地址")
          TextInput({ text: this.location }).onChange(v => this.location = v);

          if (this.message) {
            Text(this.message).fontColor(this.message.includes('成功') ? Color.Green : Color.Red).margin({ top: 8, bottom: 8 });
          }

          Button(this.isLoading ? "保存中…" : "保存修改").enabled(!this.isLoading).onClick(() => this.saveChanges());
          Button("重置").onClick(() => this.originalUserInfo && this.fillForm(this.originalUserInfo));
        }
        .padding(15)
      }
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5");
  }
}

export default EditProfilePage;
4