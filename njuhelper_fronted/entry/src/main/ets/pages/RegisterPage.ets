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
  alipayId?: string = '2088722065042473';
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
  @State alipayId: string = '';

  // 可选字段
  @State avatar: string = '';
  @State telephone: string = '';
  @State email: string = '';
  @State location: string = '';

  // 提示信息
  @State message: string = '';

  private readonly BASE_URL: string = "http://localhost:8080/api/accounts";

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

      //alipayId
      // 地址
      TextInput({ placeholder: 'alipayId (必填)', text: this.alipayId })
        .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
        .backgroundColor(Color.White).borderRadius(8)
        .onChange((v: string) => { this.alipayId = v; })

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
      const uploadUrl = "http://localhost:8080/api/images"; // ← 你按你们项目修改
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
        location: this.location || undefined,
        alipayId: this.alipayId || undefined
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
// import promptAction from '@ohos.promptAction';
// import { photoAccessHelper } from '@kit.MediaLibraryKit';
// import fs from '@ohos.file.fs';
// import { UserApi } from '../api/UserApi';
// import { UserInfo } from '../model/User';
//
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
//   // ---------------------------
//   // 必填字段
//   // ---------------------------
//   @State username: string = '';
//   @State password: string = '';
//   @State confirmPassword: string = '';
//   @State name: string = '';
//   @State role: 'user' | 'admin' = 'user';
//
//   // ---------------------------
//   // 可选字段
//   // ---------------------------
//   @State avatar: string = '';
//   @State telephone: string = '';
//   @State email: string = '';
//   @State location: string = '';
//
//   // ---------------------------
//   // 提示信息
//   // ---------------------------
//   @State message: string = '';
//
//   build() {
//     Column() {
//       Text('注册')
//         .fontSize(30)
//         .fontWeight(FontWeight.Bold)
//         .margin({ bottom: 20 })
//
//       // 用户名
//       TextInput({ placeholder: '用户名', text: this.username })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.username = v; })
//
//       // 姓名
//       TextInput({ placeholder: '真实姓名', text: this.name })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.name = v; })
//
//       // 密码
//       TextInput({ placeholder: '密码', text: this.password })
//         .type(InputType.Password)
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.password = v; })
//
//       // 确认密码
//       TextInput({ placeholder: '确认密码', text: this.confirmPassword })
//         .type(InputType.Password)
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.confirmPassword = v; })
//
//       // role 点击切换
//       Row() {
//         Text('角色: ').fontSize(16)
//         Text(this.role === 'user' ? '普通用户' : '管理员')
//           .fontColor(Color.Blue)
//           .onClick(() => { this.role = this.role === 'user' ? 'admin' : 'user'; })
//       }
//       .width('80%').margin({ bottom: 10 })
//       .alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Start)
//
//       // avatar
//       Button('选择头像')
//         .width('80%').height(50)
//         .fontSize(18).borderRadius(8)
//         .backgroundColor(Color.Orange)
//         .onClick(() => { this.pickAndUploadImage(); })
//
//       if (this.avatar !== '') {
//         Text('已上传头像').fontColor(Color.Green)
//       }
//
//       // 邮箱
//       TextInput({ placeholder: '邮箱 (可选)', text: this.email })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.email = v; })
//
//       // 电话
//       TextInput({ placeholder: '电话 (可选)', text: this.telephone })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.telephone = v; })
//
//       // 地址
//       TextInput({ placeholder: '位置 (可选)', text: this.location })
//         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
//         .backgroundColor(Color.White).borderRadius(8)
//         .onChange((v: string) => { this.location = v; })
//
//       // 注册按钮
//       Button('注册')
//         .width('80%').height(50)
//         .fontSize(18).fontColor(Color.White).backgroundColor(Color.Green).borderRadius(8)
//         .onClick(() => { this.register(); })
//
//       // 提示信息
//       Text(this.message).fontColor(Color.Red).margin({ top: 10 })
//
//       // 登录跳转
//       Text('已有账号？去登录')
//         .fontColor(Color.Blue)
//         .margin({ top: 10 })
//         .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }); })
//     }
//     .width('100%').height('100%')
//     .alignItems(HorizontalAlign.Center)
//     .justifyContent(FlexAlign.Center)
//     .backgroundColor('#F5F5F5')
//   }
//
//   // ---------------------------
//   // 图片选择 + 上传
//   // ---------------------------
//   async pickAndUploadImage() {
//     try {
//       const picker = new photoAccessHelper.PhotoViewPicker();
//       const options: photoAccessHelper.PhotoSelectOptions = {
//         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
//         maxSelectNumber: 1
//       };
//       const result = await picker.select(options);
//       if (!result || result.photoUris.length === 0) {
//         this.message = "未选择图片";
//         return;
//       }
//       const uri = result.photoUris[0];
//
//       const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
//       const stat = fs.statSync(uri);
//       const buffer = new ArrayBuffer(stat.size);
//       fs.readSync(file.fd, buffer);
//       fs.closeSync(file);
//
//       // 上传接口使用 HttpUtil，统一管理 BASE_URL
//       const uploadRes = await UserApi.uploadAvatar(buffer); // 需要在 UserApi 添加 uploadAvatar 方法
//       this.avatar = uploadRes.data || '';
//       this.message = '头像上传成功';
//     } catch (e) {
//       console.error("上传异常:", e);
//       this.message = "上传失败，请重试";
//     }
//   }
//
//   // ---------------------------
//   // 注册
//   // ---------------------------
//   async register() {
//     if (!this.username || !this.password || !this.confirmPassword || !this.name) {
//       this.message = '请填写必填字段';
//       return;
//     }
//     if (this.password !== this.confirmPassword) {
//       this.message = '两次密码不一致';
//       return;
//     }
//     if (this.email && !/^\S+@\S+\.\S+$/.test(this.email)) {
//       this.message = '邮箱格式不正确';
//       return;
//     }
//     if (this.telephone && !/^1\d{10}$/.test(this.telephone)) {
//       this.message = '手机号格式不正确';
//       return;
//     }
//
//     const accountVO: UserInfo = {
//       username: this.username,
//       password: this.password,
//       name: this.name,
//       role: this.role,
//       avatar: this.avatar || undefined,
//       email: this.email || undefined,
//       telephone: this.telephone || undefined,
//       location: this.location || undefined
//     };
//
//     try {
//       const result = await UserApi.register(accountVO);
//       if ( result.code == "200") {
//         this.message = '注册成功';
//         try { promptAction.showToast({ message: '注册成功' }); } catch(e){}
//         setTimeout(() => { router.replaceUrl({ url: 'pages/LoginPage' }); }, 1000);
//       } else {
//         this.message = result.msg ?? '注册失败';
//       }
//     } catch (e) {
//       this.message = '网络请求异常';
//       console.error("注册异常:", e);
//     }
//   }
// }
//
// export default RegisterPage;
// import router from '@ohos.router';
// import promptAction from '@ohos.promptAction';
// import { photoAccessHelper } from '@kit.MediaLibraryKit';
// import fs from '@ohos.file.fs';
// import { UserApi } from '../api/UserApi';
// import { UserInfo } from '../model/User'; // 确保这里是 class 定义
// import { ApiResponse } from '../model/Response';
// @Entry
// @Component
// struct RegisterPage {
//   // -----------------------
//   // 1. 状态绑定 (表单字段)
//   // -----------------------
//   @State username: string = '';
//   @State password: string = '';
//   @State confirmPassword: string = '';
//   @State name: string = '';
//   @State role: 'user' | 'admin' = 'user'; // 默认角色
//
//   // 可选字段
//   @State avatar: string = '';
//   @State telephone: string = '';
//   @State email: string = '';
//   @State location: string = '';
//
//   // 页面状态
//   @State isSubmitting: boolean = false;
//
//   // -----------------------
//   // 2. 业务逻辑：头像上传
//   // -----------------------
//   async pickAndUploadImage() {
//     try {
//       const picker = new photoAccessHelper.PhotoViewPicker();
//       const result = await picker.select({
//         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
//         maxSelectNumber: 1
//       });
//
//       if (!result || result.photoUris.length === 0) return;
//
//       const uri = result.photoUris[0];
//       const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
//       const stat = fs.statSync(uri);
//       const buffer = new ArrayBuffer(stat.size);
//       fs.readSync(file.fd, buffer);
//       fs.closeSync(file);
//
//       // 调用 API 上传 (假设 UserApi 有这个方法，或者在这里调用 http)
//       // 为了保持页面整洁，建议将上传逻辑也封装进 UserApi
//       // 这里演示简单调用，实际请替换为你的上传接口逻辑
//       /*
//       const uploadRes = await UserApi.uploadFile(buffer);
//       this.avatar = uploadRes.data;
//       */
//       promptAction.showToast({ message: '头像已选择(需对接后端上传接口)' });
//       // 模拟上传成功
//       this.avatar = "http://uploaded-image-url.com/avatar.jpg";
//
//     } catch (e) {
//       console.error("上传异常:", e);
//       promptAction.showToast({ message: "图片处理失败" });
//     }
//   }
//
//   // -----------------------
//   // 3. 业务逻辑：注册提交
//   // -----------------------
//   async handleRegister() {
//     // 基础校验
//     if (!this.username || !this.password || !this.name) {
//       promptAction.showToast({ message: '请填写必填字段' });
//       return;
//     }
//     if (this.password !== this.confirmPassword) {
//       promptAction.showToast({ message: '两次密码不一致' });
//       return;
//     }
//     if (this.isSubmitting) return;
//
//     this.isSubmitting = true;
//
//     try {
//       // 【关键修改】：解决 Structural typing 报错
//       // 不要直接 const param = { ... }
//       // 而是先 new 出来，再赋值
//       console.info("注册参数准备:");
//       console.info("username:", this.username);
//       console.info("password:", this.password);
//       console.info("name:", this.name);
//       console.info("role:", this.role);
//       console.info("avatar:", this.avatar);
//       console.info("email:", this.email);
//       console.info("telephone:", this.telephone);
//       console.info("location:", this.location);
//       const userInfo: UserInfo = {
//         username: this.username,
//         password: this.password,
//         name: this.name,
//         role: this.role,
//         // 可选赋值
//         avatar : this.avatar,
//         email : this.email,
//         telephone : this.telephone,
//         location : this.location,
//       };
//
//       // 调用 API
//
//       const result: ApiResponse<string> = await UserApi.register(userInfo);
//
//       console.info("注册返回数据:", JSON.stringify(result));
//       console.info("返回code类型:", typeof result.code);
//       console.info("返回msg:", result.msg);
//
//       if (result.code == "200" ) {
//         promptAction.showToast({ message: '注册成功' });
//         setTimeout(() => {
//           router.replaceUrl({ url: 'pages/LoginPage' });
//         }, 1000);
//       } else {
//         promptAction.showToast({ message: result.msg || '注册失败' });
//       }
//
//     } catch (e) {
//       promptAction.showToast({ message: '网络请求异常' });
//       console.error("注册异常:", JSON.stringify(e));
//     } finally {
//       this.isSubmitting = false;
//     }
//   }
//
//   // -----------------------
//   // 4. UI 构建
//   // -----------------------
//   // 提取一个简单的输入框构建函数，减少 build() 代码量
//   @Builder InputField(title: string, placeholder: string, value: string, onChange: (val: string) => void, isPassword: boolean = false) {
//     Column() {
//       Text(title).fontSize(14).fontColor('#666').margin({ bottom: 5 })
//       TextInput({ placeholder: placeholder, text: value })
//         .type(isPassword ? InputType.Password : InputType.Normal)
//         .backgroundColor(Color.White)
//         .height(45)
//         .borderRadius(8)
//         .onChange(onChange)
//     }
//     .width('100%')
//     .margin({ bottom: 15 })
//     .alignItems(HorizontalAlign.Start)
//   }
//
//   build() {
//     Column() {
//       // 顶部导航/标题
//       Row() {
//         Image($r('app.media.ic_back')) // 确保你有这个图标，没有可用 Text('<') 代替
//           .width(24).height(24).margin({ right: 10 })
//           .onClick(() => router.back())
//         Text('用户注册')
//           .fontSize(22).fontWeight(FontWeight.Bold)
//       }
//       .width('100%').height(56).padding({ left: 15, right: 15 })
//       .backgroundColor(Color.White)
//       .alignItems(VerticalAlign.Center)
//
//       // 滚动区域
//       Scroll() {
//         Column() {
//
//           // --- 头像选择 ---
//           Column() {
//             if (this.avatar) {
//               Image(this.avatar) // 显示已选图片（如果是本地路径需处理）
//                 .width(80).height(80).borderRadius(40)
//             } else {
//
//             }
//             Text('点击上传头像').fontSize(14).fontColor(Color.Blue).margin({ top: 8 })
//           }
//           .margin({ top: 20, bottom: 20 })
//           .onClick(() => this.pickAndUploadImage())
//
//           // --- 必填字段 ---
//           this.InputField('用户名 *', '请输入用户名', this.username, (v) => this.username = v)
//           this.InputField('真实姓名 *', '请输入真实姓名', this.name, (v) => this.name = v)
//           this.InputField('密码 *', '设置密码', this.password, (v) => this.password = v, true)
//           this.InputField('确认密码 *', '再次输入密码', this.confirmPassword, (v) => this.confirmPassword = v, true)
//
//           // --- 角色选择 ---
//           Row() {
//             Text('注册角色').fontSize(14).fontColor('#666')
//             Blank()
//             Row({ space: 10 }) {
//               Button('普通用户')
//                 .fontSize(12).height(30)
//                 .backgroundColor(this.role === 'user' ? Color.Blue : '#EEE')
//                 .fontColor(this.role === 'user' ? Color.White : Color.Black)
//                 .onClick(() => this.role = 'user')
//               Button('管理员')
//                 .fontSize(12).height(30)
//                 .backgroundColor(this.role === 'admin' ? Color.Blue : '#EEE')
//                 .fontColor(this.role === 'admin' ? Color.White : Color.Black)
//                 .onClick(() => this.role = 'admin')
//             }
//           }
//           .width('100%').height(45).margin({ bottom: 15 })
//
//           Divider().margin({ bottom: 15 })
//
//           // --- 可选字段 (可以折叠或直接展示) ---
//           this.InputField('邮箱', 'example@email.com', this.email, (v) => this.email = v)
//           this.InputField('电话', '11位手机号', this.telephone, (v) => this.telephone = v)
//           this.InputField('地址', '居住地址', this.location, (v) => this.location = v)
//
//           Blank().height(30)
//
//           // --- 注册按钮 ---
//           Button(this.isSubmitting ? '注册中...' : '立即注册')
//             .width('100%').height(50)
//             .fontSize(18).fontWeight(FontWeight.Bold)
//             .backgroundColor(this.isSubmitting ? '#CCC' : Color.Blue)
//             .enabled(!this.isSubmitting)
//             .onClick(() => this.handleRegister())
//
//           // --- 去登录 ---
//           Text('已有账号？去登录')
//             .fontSize(14).fontColor(Color.Blue)
//             .margin({ top: 20, bottom: 30 })
//             .onClick(() => router.replaceUrl({ url: 'pages/LoginPage' }))
//
//         }
//         .padding(20)
//         .width('100%')
//       }
//       .layoutWeight(1) // 占满剩余高度
//       .align(Alignment.Top)
//     }
//     .width('100%')
//     .height('100%')
//     .backgroundColor('#F5F5F5')
//   }
//}