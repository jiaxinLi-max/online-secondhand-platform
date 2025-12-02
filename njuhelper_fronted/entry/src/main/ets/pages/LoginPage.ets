import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 引入提示框
import { UserApi } from '../api/UserApi'; // 假设你放在 api 目录下

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  @State message: string = '';

  build() {
    Column() {
      Image($r('app.media.appLogo2'))
        .width(80)
        .height(80)
        .margin({bottom:20})
      Text('零食商店')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 30 })

      TextInput({ placeholder: '用户名', text: this.username })
        .onChange((value: string) => { this.username = value; })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)

      TextInput({ placeholder: '密码', text: this.password })
        .type(InputType.Password)
        .onChange((value: string) => { this.password = value; })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)

      Button('登录')
        .width('80%')
        .height(50)
        .fontSize(18)
        .fontColor(Color.White)
        .backgroundColor(Color.Blue)
        .borderRadius(8)
        .onClick(async () => {
          // --- 修改开始：调用后端接口 ---
          if (this.username === '' || this.password === '') {
            this.message = '请输入用户名和密码';
            return;
          }

          try {
            // 调用登录 API
            const res = await UserApi.login({
              username: this.username,
              password: this.password
            });

            if (res.code === "200") {
              this.message = '登录成功！';
              promptAction.showToast({ message: '登录成功' });

              // 1. 保存 Token (UserApi 里可能已经存了一次，这里确保逻辑清晰)
              if (res.data) {
                AppStorage.SetOrCreate('token', res.data);
              }
              // 2. 保存当前用户名，给个人中心页面用
              AppStorage.SetOrCreate('currentUsername', this.username);

              // 3. 跳转
              router.replaceUrl({ url: 'pages/Index' });
            } else {
              this.message = res.msg || '登录失败';
            }
          } catch (err) {
            this.message = '网络请求失败，请检查网络';
            console.error('Login Error:', JSON.stringify(err));
          }
          // --- 修改结束 ---
        })

      Text(this.message)
        .fontColor(Color.Red)
        .margin({ top: 20 })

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
  }
}