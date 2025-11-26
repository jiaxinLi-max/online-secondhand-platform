//该组件在项目中主要负责用户注册功能的实现。用户可以在该页面输入用户名和密码进行注册。对用户输入的密码、用户名进行唯一性检查，确保注册信息的有效性。
// 注册成功后，会将用户信息添加到accounts数组中，并跳转到登录页面。
// 同时，页面还提供了一个链接，方便已有账号的用户直接返回登录页面。

import router from '@ohos.router';// HarmonyOS 提供的路由模块，用于实现页面之间的导航跳转。
import { accounts } from '../common/Data';//从Data模块中导入accounts，accounts是一个存储用户账号信息的数组。

@Entry //应用的入口组件
@Component
struct RegisterPage {
  @State username: string = '';//用户名
  @State password: string = '';//密码
  @State confirmPassword: string = '';//确认密码
  @State message: string = '';//提示信息

  build() {
    Column() {
      Text('注册')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 30 })

      TextInput({
        placeholder: '用户名',
        text: this.username
      })
        .onChange((value: string) => {
          this.username = value;
        })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)

      TextInput({
        placeholder: '密码',
        text: this.password
      })
        .type(InputType.Password)
        .onChange((value: string) => {
          this.password = value;
        })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)

      TextInput({
        placeholder: '确认密码',
        text: this.confirmPassword
      })
        .type(InputType.Password)
        .onChange((value: string) => {
          this.confirmPassword = value;
        })
        .width('80%')
        .height(50)
        .margin({ bottom: 20 })
        .padding({ left: 10 })
        .backgroundColor(Color.White)
        .borderRadius(8)

      Button('注册')
        .width('80%')
        .height(50)
        .fontSize(18)
        .fontColor(Color.White)
        .backgroundColor(Color.Green)
        .borderRadius(8)
        .onClick(() => {
          if (this.password !== this.confirmPassword) {
            this.message = '两次密码不一致！';
            return;
          }
          if (accounts.find(acc => acc.username === this.username)) {
            this.message = '用户名已存在！';
            return;
          }
          accounts.push({ username: this.username, password: this.password });
          this.message = '注册成功！';
          router.replaceUrl({
            url: 'pages/LoginPage'
          });
        })

      Text(this.message)
        .fontColor(Color.Red)
        .margin({ top: 20 })

      Text('已有账号？去登录')
        .fontColor(Color.Blue)
        .margin({ top: 20 })
        .onClick(() => {
          router.back();
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#F5F5F5')
  }
}


