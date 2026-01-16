// import router from '@ohos.router';
//
// import http from '@ohos.net.http';
// import promptAction from '@ohos.promptAction';
//
// import { BASE_URL, UPLOAD_URL } from '../config';
// // 用户信息接口
// interface UserInfo {
//   username: string;
//   name: string;
//   role: string;
//   avatar: string;
//   telephone: string;
//   email: string;
//   location: string;
// }
//
// // 后端返回结构
// class ServerResponse {
//   code: string | number = "";
//   msg: string | null = null;
//   data: UserInfo | null = null;
// }
//
//
// //导入路由模块 @ohos.router，用于实现页面之间的跳转。在用户点击 “退出登录” 按钮时，将使用该模块跳转到登录页面。
//
// @Entry
// @Component
// struct ProfilePage {
//   @State userInfo: UserInfo | null = null; // 用户信息状态
//   @State message: string = '';
//   @State isLoading: boolean = true;
//
//   //private readonly BASE_URL: string = "http://192.168.3.66:8080/api/accounts";
//   private readonly BASE_URL: string = `${BASE_URL}/accounts`;
//
//   // 获取本地存储的 token 和用户名
//   private token: string = AppStorage.Get<string>('token') || '';
//   private currentUsername: string = AppStorage.Get<string>('currentUsername') || '';
//
//   // 正确的生命周期方法
//   aboutToAppear() {
//     console.info('ProfilePage aboutToAppear, token:', this.token, 'username:', this.currentUsername);
//     this.fetchUserInfo();
//   }
//
//   async fetchUserInfo() {
//     console.info('开始获取用户信息...');
//
//     // 检查是否已登录
//     if (!this.currentUsername || !this.token) {
//       this.message = '请先登录';
//       this.isLoading = false;
//       promptAction.showToast({ message: '请先登录' });
//       router.replaceUrl({ url: 'pages/LoginPage' });
//       return;
//     }
//
//     const httpRequest = http.createHttp();
//     try {
//       const url = `${this.BASE_URL}/${this.currentUsername}`;//const url = `${this.BASE_URL}`
//       console.info('请求URL:', url);
//       console.info('请求Token:', this.token);
//
//       const res = await httpRequest.request(url, {
//         method: http.RequestMethod.GET,
//         header: {
//           'Content-Type': 'application/json',
//           'token': this.token  // 添加token到header
//         },
//         expectDataType: http.HttpDataType.STRING,
//         connectTimeout: 10000,
//         readTimeout: 10000
//       });
//
//       console.info("HTTP 响应码:", res.responseCode);
//       console.info("HTTP 原始数据:", res.result?.toString());
//
//       if (res.responseCode === 200) {
//         const result = JSON.parse(res.result.toString()) as ServerResponse;
//         console.info("解析结果:", JSON.stringify(result));
//
//         if (result.code == 200 || result.code == "200") {
//           if (result.data) {
//             this.userInfo = result.data; // 直接赋值返回的数据
//             this.message = '获取用户信息成功';
//             console.info('用户信息:', JSON.stringify(this.userInfo));
//           } else {
//             this.message = "用户信息为空";
//           }
//         } else {
//           this.message = result.msg ?? "获取用户信息失败";
//         }
//       } else {
//         this.message = `服务器错误: ${res.responseCode}`;
//       }
//     } catch (e) {
//       this.message = "网络请求异常";
//       console.error("异常详情:", JSON.stringify(e));
//     } finally {
//       httpRequest.destroy();
//       this.isLoading = false;
//     }
//   }
//
//   // 退出登录
//   private logout() {
//     // 清除本地存储的 token 和用户名
//     AppStorage.SetOrCreate<string>('token', '');
//     AppStorage.SetOrCreate<string>('currentUsername', '');
//
//     promptAction.showToast({ message: '已退出登录' });
//
//     // 跳转到登录页面
//     router.replaceUrl({ url: 'pages/LoginPage' });
//   }
//
//   build() {
//     Column() {
//       // 顶部导航栏
//       Row() {
//         Text('个人中心')
//           .fontSize(25)
//           .fontWeight(FontWeight.Bold)
//           .fontColor(Color.White)
//         Blank()
//       }
//       .width('100%')
//       .height(56)
//       .backgroundColor('#f6dd84')
//       .padding({ left: 15, right: 15 })
//       .alignItems(VerticalAlign.Center)
//
//       // 加载状态
//       if (this.isLoading) {
//         Column() {
//           LoadingProgress()
//             .width(50)
//             .height(50)
//             .color(Color.Blue)
//           Text('加载中...')
//             .fontSize(16)
//             .margin({ top: 10 })
//             .fontColor(Color.Gray)
//         }
//         .width('100%')
//         .height(300)
//         .justifyContent(FlexAlign.Center)
//         .alignItems(HorizontalAlign.Center)
//       } else {
//         // 个人信息区域
//         Column() {
//           Image(this.userInfo?.avatar || $r('app.media.avatar'))
//             .width(100)
//             .height(100)
//             .borderRadius(50)
//             .margin({ bottom: 20 })
//
//           Text(`用户名: ${this.userInfo?.username || '未获取'}`)
//             .fontSize(20)
//             .fontWeight(FontWeight.Medium)
//             .margin({ bottom: 10 })
//
//           Text(`姓名: ${this.userInfo?.name || '未设置'}`)
//             .fontSize(16)
//             .fontColor(Color.Gray)
//             .margin({ bottom: 5 })
//
//           Text(`角色: ${this.userInfo?.role || 'USER'}`)
//             .fontSize(16)
//             .fontColor(this.userInfo?.role === 'admin' ? Color.Red : Color.Gray)
//             .margin({ bottom: 5 })
//
//           Text(`邮箱: ${this.userInfo?.email || '未设置'}`)
//             .fontSize(16)
//             .fontColor(Color.Gray)
//             .margin({ bottom: 5 })
//
//           Text(`电话: ${this.userInfo?.telephone || '未设置'}`)
//             .fontSize(16)
//             .fontColor(Color.Gray)
//             .margin({ bottom: 5 })
//
//           Text(`地址: ${this.userInfo?.location || '未设置'}`)
//             .fontSize(16)
//             .fontColor(Color.Gray)
//         }
//         .width('100%')
//         .padding(20)
//         .justifyContent(FlexAlign.Center)
//         .alignItems(HorizontalAlign.Center)
//         .backgroundColor(Color.White)
//         .borderRadius(10)
//         .margin({ top: 20, bottom: 20, left: 15, right: 15 })
//         .shadow({ radius: 5, color: Color.Gray, offsetX: 0, offsetY: 2 })
//       }
//
//       // 错误/提示信息
//       if (this.message) {
//         Text(this.message)
//           .fontColor(this.message.includes('成功') ? Color.Green : Color.Red)
//           .margin({ top: 10, bottom: 10 })
//           .textAlign(TextAlign.Center)
//           .width('100%')
//       }
//
//       // 操作按钮
//       Column() {
//         Button('刷新信息')
//           .width('80%')
//           .height(50)
//           .fontSize(18)
//           .fontColor(Color.White)
//           .backgroundColor(Color.Blue)
//           .borderRadius(8)
//           .margin({ bottom: 15 })
//           .onClick(() => {
//             this.isLoading = true;
//             this.fetchUserInfo();
//           })
//         Button('编辑信息')   // ⭐ 新增按钮
//           .width('80%')
//           .height(50)
//           .fontSize(18)
//           .fontColor(Color.White)
//           .backgroundColor(Color.Orange)
//           .borderRadius(8)
//           .margin({ bottom: 15 })
//           .onClick(() => {
//             if (this.userInfo) {
//               // 跳转到 EditProfilePage，并传递用户信息
//               router.push({
//                 url: 'pages/EditProfilePage',
//                 params: { userInfo: JSON.stringify(this.userInfo) }
//               });
//             } else {
//               promptAction.showToast({ message: '用户信息未加载，无法编辑' });
//             }
//           })
//
//         Button('退出登录')
//           .width('80%')
//           .height(50)
//           .fontSize(18)
//           .fontColor(Color.White)
//           .backgroundColor(Color.Red)
//           .borderRadius(8)
//           .onClick(() => {
//             this.logout();
//           })
//       }
//       .width('100%')
//       .alignItems(HorizontalAlign.Center)
//       .margin({ top: 20 })
//     }
//     .width('100%')
//     .height('100%')
//     .backgroundColor('#F5F5F5')
//   }
// }
//
// export default ProfilePage;
import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';

import { BASE_URL, UPLOAD_URL } from '../config';

// 1. 【修改】更新用户信息接口，补全文档新增字段
interface UserInfo {
  username: string;
  name: string;
  role: string;
  avatar: string;
  telephone: string;
  email: string;
  location: string;
  // --- 新增字段 ---
  contact_info?: string; // 联系方式
  code?: string;         // 收款码图片URL
}

// 后端返回结构
class ServerResponse {
  code: string | number = "";
  msg: string | null = null;
  data: UserInfo | null = null;
}

@Entry
@Component
struct ProfilePage {
  @State userInfo: UserInfo | null = null; // 用户信息状态
  @State message: string = '';
  @State isLoading: boolean = true;

  // 使用 config 中的配置
  private readonly BASE_URL: string = `${BASE_URL}/accounts`;

  // 获取本地存储的 token 和用户名
  private token: string = AppStorage.Get<string>('token') || '';
  private currentUsername: string = AppStorage.Get<string>('currentUsername') || '';

  // 正确的生命周期方法
  aboutToAppear() {
    console.info('ProfilePage aboutToAppear, token:', this.token, 'username:', this.currentUsername);
    this.fetchUserInfo();
  }

  async fetchUserInfo() {
    console.info('开始获取用户信息...');

    // 检查是否已登录
    if (!this.currentUsername || !this.token) {
      this.message = '请先登录';
      this.isLoading = false;
      promptAction.showToast({ message: '请先登录' });
      router.replaceUrl({ url: 'pages/LoginPage' });
      return;
    }

    const httpRequest = http.createHttp();
    try {
      const url = `${this.BASE_URL}/${this.currentUsername}`;
      console.info('请求URL:', url);
      console.info('请求Token:', this.token);

      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'token': this.token  // 添加token到header
        },
        expectDataType: http.HttpDataType.STRING,
        connectTimeout: 10000,
        readTimeout: 10000
      });

      console.info("HTTP 响应码:", res.responseCode);
      console.info("HTTP 原始数据:", res.result?.toString());

      console.warn("====== 后端返回数据调试开始 ======");
      console.info("HTTP 响应码:", res.responseCode);

      // 1. 获取原始字符串
      const rawResponse = res.result.toString();
      console.info("【RAW】原始JSON字符串:", rawResponse);


      if (res.responseCode === 200) {
        const result = JSON.parse(res.result.toString()) as ServerResponse;
        console.info("解析结果:", JSON.stringify(result));

        if (result.code == 200 || result.code == "200") {
          if (result.data) {
            this.userInfo = result.data; // 直接赋值返回的数据
            this.message = '获取用户信息成功';
            console.info('用户信息:', JSON.stringify(this.userInfo));
          } else {
            this.message = "用户信息为空";
          }
        } else {
          this.message = result.msg ?? "获取用户信息失败";
        }
      } else {
        this.message = `服务器错误: ${res.responseCode}`;
      }
    } catch (e) {
      this.message = "网络请求异常";
      console.error("异常详情:", JSON.stringify(e));
    } finally {
      httpRequest.destroy();
      this.isLoading = false;
    }
  }

  // 退出登录
  private logout() {
    // 清除本地存储的 token 和用户名
    AppStorage.SetOrCreate<string>('token', '');
    AppStorage.SetOrCreate<string>('currentUsername', '');

    promptAction.showToast({ message: '已退出登录' });

    // 跳转到登录页面
    router.replaceUrl({ url: 'pages/LoginPage' });
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Text('个人中心')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
        Blank()
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f6dd84')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)

      // 加载状态
      if (this.isLoading) {
        Column() {
          LoadingProgress()
            .width(50)
            .height(50)
            .color(Color.Blue)
          Text('加载中...')
            .fontSize(16)
            .margin({ top: 10 })
            .fontColor(Color.Gray)
        }
        .width('100%')
        .height(300)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else {
        // 个人信息区域
        // 建议加上 Scroll，防止信息多了以后屏幕显示不全
        Scroll() {
          Column() {
            Image(this.userInfo?.avatar || $r('app.media.avatar'))
              .width(100)
              .height(100)
              .borderRadius(50)
              .margin({ bottom: 20 })

            Text(`用户名: ${this.userInfo?.username || '未获取'}`)
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 10 })

            Text(`姓名: ${this.userInfo?.name || '未设置'}`)
              .fontSize(16)
              .fontColor(Color.Gray)
              .margin({ bottom: 5 })

            Text(`角色: ${this.userInfo?.role || 'USER'}`)
              .fontSize(16)
              .fontColor(this.userInfo?.role === 'admin' ? Color.Red : Color.Gray)
              .margin({ bottom: 5 })

            Text(`邮箱: ${this.userInfo?.email || '未设置'}`)
              .fontSize(16)
              .fontColor(Color.Gray)
              .margin({ bottom: 5 })

            Text(`电话: ${this.userInfo?.telephone || '未设置'}`)
              .fontSize(16)
              .fontColor(Color.Gray)
              .margin({ bottom: 5 })

            Text(`地址: ${this.userInfo?.location || '未设置'}`)
              .fontSize(16)
              .fontColor(Color.Gray)
              .margin({ bottom: 5 })

            // --- 【新增】联系方式 ---
            Text(`联系方式: ${this.userInfo?.contact_info || '未设置'}`)
              .fontSize(16)
              .fontColor(Color.Gray)
              .margin({ bottom: 5 })

            // --- 【新增】收款码 (如果是图片) ---
            if (this.userInfo?.code) {
              Text('商家收款码:')
                .fontSize(16)
                .fontColor(Color.Gray)
                .margin({ top: 10, bottom: 5 })

              Image(this.userInfo.code)
                .width(150)
                .height(150)
                .objectFit(ImageFit.Contain) // 保持比例
                .borderRadius(8)
                .backgroundColor('#F0F0F0')
            }
          }
          .width('100%')
          .padding(20)
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
          .backgroundColor(Color.White)
          .borderRadius(10)
          .margin({ top: 20, bottom: 20, left: 15, right: 15 })
          .shadow({ radius: 5, color: Color.Gray, offsetX: 0, offsetY: 2 })
        }
        .layoutWeight(1) // 占用剩余空间
      }

      // 错误/提示信息
      if (this.message) {
        Text(this.message)
          .fontColor(this.message.includes('成功') ? Color.Green : Color.Red)
          .margin({ top: 10, bottom: 10 })
          .textAlign(TextAlign.Center)
          .width('100%')
      }

      // 操作按钮
      Column() {
        Button('刷新信息')
          .width('80%')
          .height(50)
          .fontSize(18)
          .fontColor(Color.White)
          .backgroundColor(Color.Blue)
          .borderRadius(8)
          .margin({ bottom: 15 })
          .onClick(() => {
            this.isLoading = true;
            this.fetchUserInfo();
          })
        Button('编辑信息')
          .width('80%')
          .height(50)
          .fontSize(18)
          .fontColor(Color.White)
          .backgroundColor(Color.Orange)
          .borderRadius(8)
          .margin({ bottom: 15 })
          .onClick(() => {
            if (this.userInfo) {
              router.pushUrl({
                url: 'pages/EditProfilePage',
                params: { userInfo: JSON.stringify(this.userInfo) }
              });
            } else {
              promptAction.showToast({ message: '用户信息未加载，无法编辑' });
            }
          })

        Button('退出登录')
          .width('80%')
          .height(50)
          .fontSize(18)
          .fontColor(Color.White)
          .backgroundColor(Color.Red)
          .borderRadius(8)
          .onClick(() => {
            this.logout();
          })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Center)
      .margin({ top: 20, bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

export default ProfilePage;