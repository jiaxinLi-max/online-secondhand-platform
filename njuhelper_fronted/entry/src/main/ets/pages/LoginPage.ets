import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { BASE_URL, UPLOAD_URL } from '../config';
// 1. 定义请求参数类型
class LoginParams {
  username: string = '';
  password: string = '';
}

// 2. 【关键修改】定义后端返回结构 (兼容性修复)
class ServerResponse {
  // 兼容 code 是字符串或数字
  code: string | number = "";
  // 允许 msg 为 null
  msg: string | null = null;
  data: string | null = null;
  success: boolean = false;
}

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  @State message: string = '';

  // 【核心修改】IP 地址必须和你注册成功时的一致！
  // 根据你上一次成功的截图，应该是这个：
  //private readonly BASE_URL = "http://192.168.56.1:8080/api/accounts/login";
  private readonly BASE_URL :string = `${BASE_URL}/accounts/login`;


  build() {
    Column() {

      Image($r('app.media.appLogo'))

        .width(80)
        .height(80)
        .margin({ bottom: 20 })

      Text('NJUhelper')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 30 })

      // --- 用户名输入 ---
      TextInput({ placeholder: '用户名', text: this.username })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)
        .onChange((value: string) => {
          this.username = value;
        })

      // --- 密码输入 ---
      TextInput({ placeholder: '密码', text: this.password })
        .type(InputType.Password)
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)
        .onChange((value: string) => {
          this.password = value;
        })

      // --- 登录按钮 ---
      Button('登录')
        .width('80%')
        .height(50)
        .fontSize(18)
        .fontColor(Color.White)
        .backgroundColor(Color.Blue)
        .borderRadius(8)
        .onClick(() => {
          this.login();
        })

      // 错误提示文字
      Text(this.message)
        .fontColor(Color.Red)
        .margin({ top: 20 })

      // 去注册链接
      Text('没有账号？去注册')
        .fontColor(Color.Blue)
        .margin({ top: 20 })
        .onClick(() => {
          router.pushUrl({ url: 'pages/RegisterPage' });
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#F5F5F5')
  }

  // --- 核心登录逻辑 ---
  async login() {
    if (this.username === '' || this.password === '') {
      this.message = '请输入用户名和密码';
      return;
    }

    let httpRequest = http.createHttp();

    try {
      let loginData: LoginParams = {
        username: this.username,
        password: this.password
      };

      const res = await httpRequest.request(
        this.BASE_URL,
        {
          method: http.RequestMethod.POST,
          header: {
            'Content-Type': 'application/json; charset=UTF-8' // 加上字符集更保险
          },
          extraData: JSON.stringify(loginData),
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 5000, // 设置连接超时时间为 5秒
          readTimeout: 5000,    // 设置读取超时时间为 5秒
        }
      );

      console.info("HTTP 响应码:", res.responseCode);
      console.info("HTTP 原始数据:", res.result.toString());

      if (res.responseCode === 200) {
        // 【关键】使用 as any 或者是兼容的 ServerResponse 类解析，防止类型崩溃
        let result = JSON.parse(res.result.toString()) as ServerResponse;
        console.info('解析结果:', JSON.stringify(result));

        // 兼容判断 200 和 "200"
        if (result.code == 200 || result.code == "200" || result.success) {
          this.message = '登录成功！';

          try {
            promptAction.showToast({ message: '登录成功' });
          } catch(t) {}

          // 保存 Token
          if (result.data) {
            AppStorage.SetOrCreate('token', result.data);
          }
          AppStorage.SetOrCreate('currentUsername', this.username);

          setTimeout(() => {
            // 请确保你的首页路径正确，如果叫 Index 就写 pages/Index
            router.replaceUrl({ url: 'pages/Index' });
          }, 800);

        } else {
          // 处理 null 消息
          this.message = result.msg ?? '登录失败，请检查账号密码';
        }
      } else {
        this.message = `服务器异常: ${res.responseCode}`;
      }

    } catch (err) {
      this.message = '网络请求超时或失败，请检查IP';
      console.error('Login Error:', JSON.stringify(err));
    } finally {
      httpRequest.destroy();
    }
  }
}