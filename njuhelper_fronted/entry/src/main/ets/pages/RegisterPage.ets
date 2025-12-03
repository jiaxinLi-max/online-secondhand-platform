import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import fs from '@ohos.file.fs';


class RegisterParams {
  username: string = '';
  password: string = '';
  name: string = '';
  role: 'user' | 'admin' = 'user';
  avatar?: string = '';
  telephone?: string = '';
  email?: string = '';
  location?: string = '';
}

class ServerResponse {
  code: string | number = '';
  msg: string | null = null;
  data: string | null = null;
  success: boolean = false;
}

@Entry
@Component
struct RegisterPage {
  // 必填字段
  @State username: string = '';
  @State password: string = '';
  @State confirmPassword: string = '';
  @State name: string = '';
  @State role: 'user' | 'admin' = 'user';

  // 可选字段
  @State avatar: string = '';
  @State telephone: string = '';
  @State email: string = '';
  @State location: string = '';

  // 提示信息
  @State message: string = '';

  private readonly BASE_URL: string = "http://10.52.11.137:8080/api/accounts";

  build() {
    Column() {
      Text('注册')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      // 用户名
      TextInput({ placeholder: '用户名', text: this.username })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.username = v; })

      // 姓名
      TextInput({ placeholder: '真实姓名', text: this.name })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.name = v; })

      // 密码
      TextInput({ placeholder: '密码', text: this.password })
        .type(InputType.Password)
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.password = v; })

      // 确认密码
      TextInput({ placeholder: '确认密码', text: this.confirmPassword })
        .type(InputType.Password)
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.confirmPassword = v; })

      // role 点击切换
      Row() {
        Text('角色: ').fontSize(16)
        Text(this.role === 'user' ? '普通用户' : '管理员')
          .fontColor(Color.Blue)
          .onClick(() => { this.role = this.role === 'user' ? 'admin' : 'user'; })
      }
      .width('80%')
      .margin({ bottom: 10 })
      .alignItems(VerticalAlign.Center) // Row 使用 VerticalAlign
      .justifyContent(FlexAlign.Start)

      // avatar
      Button('选择头像')
        .width('80%').height(50)
        .fontSize(18).borderRadius(8)
        .backgroundColor(Color.Orange)
        .onClick(()=> { this.pickAndUploadImage(); })

      if (this.avatar !== '') {
        Text('已上传头像').fontColor(Color.Green)
      }


      // 邮箱
      TextInput({ placeholder: '邮箱 (可选)', text: this.email })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.email = v; })

      // 电话
      TextInput({ placeholder: '电话 (可选)', text: this.telephone })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.telephone = v; })

      // 地址
      TextInput({ placeholder: '位置 (可选)', text: this.location })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.location = v; })

      // 注册按钮
      Button('注册')
        .width('80%').height(50)
        .fontSize(18).fontColor(Color.White).backgroundColor(Color.Green).borderRadius(8)
        .onClick(() => { this.register(); })

      // 提示信息
      Text(this.message).fontColor(Color.Red).margin({ top: 10 })

      // 登录跳转
      Text('已有账号？去登录')
        .fontColor(Color.Blue)
        .margin({ top: 10 })
        .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }); })
    }
    .width('100%').height('100%')
    .alignItems(HorizontalAlign.Center) // Column 使用 HorizontalAlign
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#F5F5F5')
  }


  async pickAndUploadImage() {
    try {
      // ① 创建图片选择器
      const picker = new photoAccessHelper.PhotoViewPicker();

      // ② 配置选项
      const options: photoAccessHelper.PhotoSelectOptions = {
        MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
        maxSelectNumber: 1
      };

      // ③ 选择图片
      const result = await picker.select(options);
      if (!result || result.photoUris.length === 0) {
        this.message = "未选择图片";
        return;
      }

      const uri = result.photoUris[0];
      console.info("选择图片 URI:", uri);

      // ④ 读取文件为字节数组
      const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
      const stat = fs.statSync(uri);
      const buffer = new ArrayBuffer(stat.size);
      fs.readSync(file.fd, buffer);
      fs.closeSync(file);

      // ⑤ 上传到你的后端（你需要有 /api/upload 接口）
      const uploadUrl = "http://10.52.11.137:8080/api/upload"; // ← 你按你们项目修改
      const httpRequest = http.createHttp();

      const uploadRes = await httpRequest.request(uploadUrl, {
        method: http.RequestMethod.POST,
        header: {
          "Content-Type": "application/octet-stream",
          "file-name": "avatar.jpg"
        },
        extraData: buffer,
        expectDataType: http.HttpDataType.STRING
      });

      console.info("上传结果:", uploadRes.result.toString());

      httpRequest.destroy();

      // ⑥ 后端返回 URL


    } catch (e) {
      console.error("上传异常:", e);
      this.message = "上传失败，请重试";
    }
  }

  async register() {
    if (!this.username || !this.password || !this.confirmPassword || !this.name || !this.role) {
      this.message = '请填写必填字段';
      return;
    }

    if (this.password !== this.confirmPassword) {
      this.message = '两次密码不一致';
      return;
    }

    if (this.email && !/^\S+@\S+\.\S+$/.test(this.email)) {
      this.message = '邮箱格式不正确';
      return;
    }

    if (this.telephone && !/^1\d{10}$/.test(this.telephone)) {
      this.message = '手机号格式不正确';
      return;
    }

    const httpRequest = http.createHttp();

    try {
      const accountVO: RegisterParams = {
        username: this.username,
        password: this.password,
        name: this.name,
        role: this.role,
        avatar: this.avatar || undefined,
        email: this.email || undefined,
        telephone: this.telephone || undefined,
        location: this.location || undefined
      };

      const res = await httpRequest.request(this.BASE_URL, {
        method: http.RequestMethod.POST,
        header: { 'Content-Type': 'application/json; charset=UTF-8' },
        extraData: JSON.stringify(accountVO),
        expectDataType: http.HttpDataType.STRING
      });

      console.info("HTTP 响应码:", res.responseCode);
      console.info("HTTP 原始数据:", res.result?.toString());

      if (res.responseCode === 200) {
        const result = JSON.parse(res.result.toString()) as ServerResponse;
        if (result.code == 200 || result.code == "200") {
          this.message = '注册成功';
          try { promptAction.showToast({ message: '注册成功' }); } catch(e){}
          setTimeout(() => { router.replaceUrl({ url: 'pages/LoginPage' }); }, 1000);
        } else {
          this.message = result.msg ?? '注册失败';
        }
      } else {
        this.message = `服务器错误: ${res.responseCode}`;
      }

    } catch (e) {
      this.message = '网络请求异常';
      console.error("异常详情:", e);
    } finally {
      httpRequest.destroy();
    }
  }
}

export default RegisterPage;
// import router from '@ohos.router';
// import http from '@ohos.net.http';
// import promptAction from '@ohos.promptAction';
//
// import { photoAccessHelper } from '@kit.MediaLibraryKit';   // 1. 真正的入口
// import { image }           from '@kit.ImageKit';
// class RegisterParams {
//   username: string = '';
//   password: string = '';
//   name: string = '';
//   role: 'user' | 'admin' = 'user';
//   avatar?: string = '';
//   telephone?: string = '';
//   email?: string = '';
//   location?: string = '';
// }
//
// class ServerResponse {
//   code: string | number = '';
//   msg: string | null = null;
//   data: string | null = null;
//   success: boolean = false;
// }
//
// @Entry
// @Component
// struct RegisterPage {
//   @State username: string = '';
//   @State password: string = '';
//   @State confirmPassword: string = '';
//   @State name: string = '';
//   @State role: 'user' | 'admin' = 'user';
//
//   @State avatar: string = '';
//   @State telephone: string = '';
//   @State email: string = '';
//   @State location: string = '';
//
//   @State message: string = '';
//
//   @State pixelMap: image.PixelMap | null = null;
//
//   private readonly BASE_URL: string = "http://10.52.11.137:8080/api/accounts";
//
//   // ArkTS 类型安全的本地选头像方法
//   async pickAvatar(): Promise<void> {
//     try {
//       const selectOptions: photoAccessHelper.PhotoSelectOptions = {
//         maxSelectNumber: 1,
//         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE
//       };
//       const photoPicker = new photoAccessHelper.PhotoViewPicker();
//       const result: photoAccessHelper.PhotoSelectResult = await photoPicker.select(selectOptions);
//
//       if (result.photoUris?.length) {
//         const uri = result.photoUris[0];
//         this.avatar = uri;                     // 保留 URI 备用
//         // 关键：URI → PixelMap
//         const imgSrc = image.createImageSource(uri);
//         this.pixelMap = await imgSrc.createPixelMap();
//       }
//     } catch (err) {
//       console.error('选择头像失败:', err);
//     }
//   }
//
//   build() {
//     Column() {
//       Text('注册')
//         .fontSize(30)
//         .fontWeight(FontWeight.Bold)
//         .margin({ bottom: 20 })
//
//       TextInput({ placeholder: '用户名', text: this.username })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.username = v; })
//
//       TextInput({ placeholder: '真实姓名', text: this.name })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.name = v; })
//
//       TextInput({ placeholder: '密码', text: this.password })
//         .type(InputType.Password)
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.password = v; })
//
//       TextInput({ placeholder: '确认密码', text: this.confirmPassword })
//         .type(InputType.Password)
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.confirmPassword = v; })
//
//       Row() {
//         Text('角色: ').fontSize(16)
//         Text(this.role === 'user' ? '普通用户' : '管理员')
//           .fontColor(Color.Blue)
//           .onClick(() => { this.role = this.role === 'user' ? 'admin' : 'user'; })
//       }
//       .width('80%').margin({ bottom: 10 }).alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Start)
//
//       // 本地头像选择按钮
//       Row() {
//         Button('选择头像')
//           .onClick(() => this.pickAvatar());
//
//         if (this.avatar) {
//           Image(this.avatar)
//             .width(50).height(50)
//             .borderRadius(25).margin({ left: 10 });
//         }
//       }
//       .width('80%').margin({ bottom: 10 });
//
//       TextInput({ placeholder: '邮箱 (可选)', text: this.email })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.email = v; })
//
//       TextInput({ placeholder: '电话 (可选)', text: this.telephone })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.telephone = v; })
//
//       TextInput({ placeholder: '位置 (可选)', text: this.location })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.location = v; })
//
//       Button('注册')
//         .width('80%').height(50)
//         .fontSize(18).fontColor(Color.White).backgroundColor(Color.Green).borderRadius(8)
//         .onClick(() => { this.register(); })
//
//       Text(this.message).fontColor(Color.Red).margin({ top: 10 })
//
//       Text('已有账号？去登录')
//         .fontColor(Color.Blue).margin({ top: 10 })
//         .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }); })
//     }
//     .width('100%').height('100%')
//     .alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
//     .backgroundColor('#F5F5F5')
//   }
//
//   async register() {
//     if (!this.username || !this.password || !this.confirmPassword || !this.name || !this.role) {
//       this.message = '请填写必填字段';
//       return;
//     }
//
//     if (this.password !== this.confirmPassword) {
//       this.message = '两次密码不一致';
//       return;
//     }
//
//     if (this.email && !/^\S+@\S+\.\S+$/.test(this.email)) {
//       this.message = '邮箱格式不正确';
//       return;
//     }
//
//     if (this.telephone && !/^1\d{10}$/.test(this.telephone)) {
//       this.message = '手机号格式不正确';
//       return;
//     }
//
//     const httpRequest = http.createHttp();
//
//     try {
//       const accountVO: RegisterParams = {
//         username: this.username,
//         password: this.password,
//         name: this.name,
//         role: this.role,
//         avatar: this.avatar || undefined,
//         email: this.email || undefined,
//         telephone: this.telephone || undefined,
//         location: this.location || undefined
//       };
//
//       const res = await httpRequest.request(this.BASE_URL, {
//         method: http.RequestMethod.POST,
//         header: { 'Content-Type': 'application/json; charset=UTF-8' },
//         extraData: JSON.stringify(accountVO),
//         expectDataType: http.HttpDataType.STRING
//       });
//
//       if (res.responseCode === 200) {
//         const result = JSON.parse(res.result.toString()) as ServerResponse;
//         if (result.code == 200 || result.code == "200") {
//           this.message = '注册成功';
//           try { promptAction.showToast({ message: '注册成功' }); } catch(e){}
//           setTimeout(() => { router.replaceUrl({ url: 'pages/LoginPage' }); }, 1000);
//         } else {
//           this.message = result.msg ?? '注册失败';
//         }
//       } else {
//         this.message = `服务器错误: ${res.responseCode}`;
//       }
//
//     } catch (e) {
//       this.message = '网络请求异常';
//       console.error("异常详情:", e);
//     } finally {
//       httpRequest.destroy();
//     }
//   }
// }
//
// export default RegisterPage;
