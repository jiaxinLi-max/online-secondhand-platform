// // import router from '@ohos.router';
// // import http from '@ohos.net.http';
// // import promptAction from '@ohos.promptAction';
// // import { photoAccessHelper } from '@kit.MediaLibraryKit';
// // import fs from '@ohos.file.fs';
// //
// //
// // class RegisterParams {
// //   username: string = '';
// //   password: string = '';
// //   name: string = '';
// //   role: 'user' | 'admin' = 'user';
// //   avatar?: string = '';
// //   telephone?: string = '';
// //   email?: string = '';
// //   location?: string = '';
// //   alipayId?: string = '2088722065042473';
// // }
// //
// // class ServerResponse {
// //   code: string | number = '';
// //   msg: string | null = null;
// //   data: string | null = null;
// //   success: boolean = false;
// // }
// //
// // @Entry
// // @Component
// // struct RegisterPage {
// //   // 必填字段
// //   @State username: string = '';
// //   @State password: string = '';
// //   @State confirmPassword: string = '';
// //   @State name: string = '';
// //   @State role: 'user' | 'admin' = 'user';
// //   @State alipayId: string = '';
// //
// //   // 可选字段
// //   @State avatar: string = '';
// //   @State telephone: string = '';
// //   @State email: string = '';
// //   @State location: string = '';
// //
// //   // 提示信息
// //   @State message: string = '';
// //
// //   private readonly BASE_URL: string = "http://192.168.56.1:8080/api/accounts";
// //
// //   build() {
// //     Column() {
// //       Text('注册')
// //         .fontSize(30)
// //         .fontWeight(FontWeight.Bold)
// //         .margin({ bottom: 20 })
// //
// //       // 用户名
// //       TextInput({ placeholder: '用户名', text: this.username })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.username = v; })
// //
// //       // 姓名
// //       TextInput({ placeholder: '真实姓名', text: this.name })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.name = v; })
// //
// //       // 密码
// //       TextInput({ placeholder: '密码', text: this.password })
// //         .type(InputType.Password)
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.password = v; })
// //
// //       // 确认密码
// //       TextInput({ placeholder: '确认密码', text: this.confirmPassword })
// //         .type(InputType.Password)
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.confirmPassword = v; })
// //
// //       //alipayId
// //       // 地址
// //       TextInput({ placeholder: 'alipayId (必填)', text: this.alipayId })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.alipayId = v; })
// //
// //       // role 点击切换
// //       Row() {
// //         Text('角色: ').fontSize(16)
// //         Text(this.role === 'user' ? '普通用户' : '管理员')
// //           .fontColor(Color.Blue)
// //           .onClick(() => { this.role = this.role === 'user' ? 'admin' : 'user'; })
// //       }
// //       .width('80%')
// //       .margin({ bottom: 10 })
// //       .alignItems(VerticalAlign.Center) // Row 使用 VerticalAlign
// //       .justifyContent(FlexAlign.Start)
// //
// //       // avatar
// //       Button('选择头像')
// //         .width('80%').height(50)
// //         .fontSize(18).borderRadius(8)
// //         .backgroundColor(Color.Orange)
// //         .onClick(()=> { this.pickAndUploadImage(); })
// //
// //       if (this.avatar !== '') {
// //         Text('已上传头像').fontColor(Color.Green)
// //       }
// //
// //
// //       // 邮箱
// //       TextInput({ placeholder: '邮箱 (可选)', text: this.email })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.email = v; })
// //
// //       // 电话
// //       TextInput({ placeholder: '电话 (可选)', text: this.telephone })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.telephone = v; })
// //
// //       // 地址
// //       TextInput({ placeholder: '位置 (可选)', text: this.location })
// //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// //         .backgroundColor(Color.White).borderRadius(8)
// //         .onChange((v: string) => { this.location = v; })
// //
// //
// //
// //       // 注册按钮
// //       Button('注册')
// //         .width('80%').height(50)
// //         .fontSize(18).fontColor(Color.White).backgroundColor(Color.Green).borderRadius(8)
// //         .onClick(() => { this.register(); })
// //
// //       // 提示信息
// //       Text(this.message).fontColor(Color.Red).margin({ top: 10 })
// //
// //       // 登录跳转
// //       Text('已有账号？去登录')
// //         .fontColor(Color.Blue)
// //         .margin({ top: 10 })
// //         .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }); })
// //     }
// //     .width('100%').height('100%')
// //     .alignItems(HorizontalAlign.Center) // Column 使用 HorizontalAlign
// //     .justifyContent(FlexAlign.Center)
// //     .backgroundColor('#F5F5F5')
// //   }
// //
// //
// //   async pickAndUploadImage() {
// //     try {
// //       // ① 创建图片选择器
// //       const picker = new photoAccessHelper.PhotoViewPicker();
// //
// //       // ② 配置选项
// //       const options: photoAccessHelper.PhotoSelectOptions = {
// //         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
// //         maxSelectNumber: 1
// //       };
// //
// //       // ③ 选择图片
// //       const result = await picker.select(options);
// //       if (!result || result.photoUris.length === 0) {
// //         this.message = "未选择图片";
// //         return;
// //       }
// //
// //       const uri = result.photoUris[0];
// //       console.info("选择图片 URI:", uri);
// //
// //       // ④ 读取文件为字节数组
// //       const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
// //       const stat = fs.statSync(uri);
// //       const buffer = new ArrayBuffer(stat.size);
// //       fs.readSync(file.fd, buffer);
// //       fs.closeSync(file);
// //
// //       // ⑤ 上传到你的后端（你需要有 /api/upload 接口）
// //       const uploadUrl = "http://localhost:8080/api/images"; // ← 你按你们项目修改
// //       const httpRequest = http.createHttp();
// //
// //       const uploadRes = await httpRequest.request(uploadUrl, {
// //         method: http.RequestMethod.POST,
// //         header: {
// //           "Content-Type": "application/octet-stream",
// //           "file-name": "avatar.jpg"
// //         },
// //         extraData: buffer,
// //         expectDataType: http.HttpDataType.STRING
// //       });
// //
// //       console.info("上传结果:", uploadRes.result.toString());
// //
// //       httpRequest.destroy();
// //
// //       // ⑥ 后端返回 URL
// //
// //
// //     } catch (e) {
// //       console.error("上传异常:", e);
// //       this.message = "上传失败，请重试";
// //     }
// //   }
// //
// //   async register() {
// //     if (!this.username || !this.password || !this.confirmPassword || !this.name || !this.role) {
// //       this.message = '请填写必填字段';
// //       return;
// //     }
// //
// //     if (this.password !== this.confirmPassword) {
// //       this.message = '两次密码不一致';
// //       return;
// //     }
// //
// //     if (this.email && !/^\S+@\S+\.\S+$/.test(this.email)) {
// //       this.message = '邮箱格式不正确';
// //       return;
// //     }
// //
// //     if (this.telephone && !/^1\d{10}$/.test(this.telephone)) {
// //       this.message = '手机号格式不正确';
// //       return;
// //     }
// //
// //     const httpRequest = http.createHttp();
// //
// //     try {
// //       const accountVO: RegisterParams = {
// //         username: this.username,
// //         password: this.password,
// //         name: this.name,
// //         role: this.role,
// //         avatar: this.avatar || undefined,
// //         email: this.email || undefined,
// //         telephone: this.telephone || undefined,
// //         location: this.location || undefined,
// //         alipayId: this.alipayId || undefined
// //       };
// //
// //       const res = await httpRequest.request(this.BASE_URL, {
// //         method: http.RequestMethod.POST,
// //         header: { 'Content-Type': 'application/json; charset=UTF-8' },
// //         extraData: JSON.stringify(accountVO),
// //         expectDataType: http.HttpDataType.STRING
// //       });
// //
// //       console.info("HTTP 响应码:", res.responseCode);
// //       console.info("HTTP 原始数据:", res.result?.toString());
// //
// //       if (res.responseCode === 200) {
// //         const result = JSON.parse(res.result.toString()) as ServerResponse;
// //         if (result.code == 200 || result.code == "200") {
// //           this.message = '注册成功';
// //           try { promptAction.showToast({ message: '注册成功' }); } catch(e){}
// //           setTimeout(() => { router.replaceUrl({ url: 'pages/LoginPage' }); }, 1000);
// //         } else {
// //           this.message = result.msg ?? '注册失败';
// //         }
// //       } else {
// //         this.message = `服务器错误: ${res.responseCode}`;
// //       }
// //
// //     } catch (e) {
// //       this.message = '网络请求异常';
// //       console.error("异常详情:", e);
// //     } finally {
// //       httpRequest.destroy();
// //     }
// //   }
// // }
// //
// // export default RegisterPage;
// // // import router from '@ohos.router';
// // // import promptAction from '@ohos.promptAction';
// // // import { photoAccessHelper } from '@kit.MediaLibraryKit';
// // // import fs from '@ohos.file.fs';
// // // import { UserApi } from '../api/UserApi';
// // // import { UserInfo } from '../model/User';
// // //
// // //
// // // class ServerResponse {
// // //   code: string | number = '';
// // //   msg: string | null = null;
// // //   data: string | null = null;
// // //   success: boolean = false;
// // // }
// // //
// // // @Entry
// // // @Component
// // // struct RegisterPage {
// // //   // ---------------------------
// // //   // 必填字段
// // //   // ---------------------------
// // //   @State username: string = '';
// // //   @State password: string = '';
// // //   @State confirmPassword: string = '';
// // //   @State name: string = '';
// // //   @State role: 'user' | 'admin' = 'user';
// // //
// // //   // ---------------------------
// // //   // 可选字段
// // //   // ---------------------------
// // //   @State avatar: string = '';
// // //   @State telephone: string = '';
// // //   @State email: string = '';
// // //   @State location: string = '';
// // //
// // //   // ---------------------------
// // //   // 提示信息
// // //   // ---------------------------
// // //   @State message: string = '';
// // //
// // //   build() {
// // //     Column() {
// // //       Text('注册')
// // //         .fontSize(30)
// // //         .fontWeight(FontWeight.Bold)
// // //         .margin({ bottom: 20 })
// // //
// // //       // 用户名
// // //       TextInput({ placeholder: '用户名', text: this.username })
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.username = v; })
// // //
// // //       // 姓名
// // //       TextInput({ placeholder: '真实姓名', text: this.name })
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.name = v; })
// // //
// // //       // 密码
// // //       TextInput({ placeholder: '密码', text: this.password })
// // //         .type(InputType.Password)
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.password = v; })
// // //
// // //       // 确认密码
// // //       TextInput({ placeholder: '确认密码', text: this.confirmPassword })
// // //         .type(InputType.Password)
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.confirmPassword = v; })
// // //
// // //       // role 点击切换
// // //       Row() {
// // //         Text('角色: ').fontSize(16)
// // //         Text(this.role === 'user' ? '普通用户' : '管理员')
// // //           .fontColor(Color.Blue)
// // //           .onClick(() => { this.role = this.role === 'user' ? 'admin' : 'user'; })
// // //       }
// // //       .width('80%').margin({ bottom: 10 })
// // //       .alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Start)
// // //
// // //       // avatar
// // //       Button('选择头像')
// // //         .width('80%').height(50)
// // //         .fontSize(18).borderRadius(8)
// // //         .backgroundColor(Color.Orange)
// // //         .onClick(() => { this.pickAndUploadImage(); })
// // //
// // //       if (this.avatar !== '') {
// // //         Text('已上传头像').fontColor(Color.Green)
// // //       }
// // //
// // //       // 邮箱
// // //       TextInput({ placeholder: '邮箱 (可选)', text: this.email })
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.email = v; })
// // //
// // //       // 电话
// // //       TextInput({ placeholder: '电话 (可选)', text: this.telephone })
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.telephone = v; })
// // //
// // //       // 地址
// // //       TextInput({ placeholder: '位置 (可选)', text: this.location })
// // //         .width('80%').height(50).margin({ bottom: 10 }).padding({ left: 10 })
// // //         .backgroundColor(Color.White).borderRadius(8)
// // //         .onChange((v: string) => { this.location = v; })
// // //
// // //       // 注册按钮
// // //       Button('注册')
// // //         .width('80%').height(50)
// // //         .fontSize(18).fontColor(Color.White).backgroundColor(Color.Green).borderRadius(8)
// // //         .onClick(() => { this.register(); })
// // //
// // //       // 提示信息
// // //       Text(this.message).fontColor(Color.Red).margin({ top: 10 })
// // //
// // //       // 登录跳转
// // //       Text('已有账号？去登录')
// // //         .fontColor(Color.Blue)
// // //         .margin({ top: 10 })
// // //         .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }); })
// // //     }
// // //     .width('100%').height('100%')
// // //     .alignItems(HorizontalAlign.Center)
// // //     .justifyContent(FlexAlign.Center)
// // //     .backgroundColor('#F5F5F5')
// // //   }
// // //
// // //   // ---------------------------
// // //   // 图片选择 + 上传
// // //   // ---------------------------
// // //   async pickAndUploadImage() {
// // //     try {
// // //       const picker = new photoAccessHelper.PhotoViewPicker();
// // //       const options: photoAccessHelper.PhotoSelectOptions = {
// // //         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
// // //         maxSelectNumber: 1
// // //       };
// // //       const result = await picker.select(options);
// // //       if (!result || result.photoUris.length === 0) {
// // //         this.message = "未选择图片";
// // //         return;
// // //       }
// // //       const uri = result.photoUris[0];
// // //
// // //       const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
// // //       const stat = fs.statSync(uri);
// // //       const buffer = new ArrayBuffer(stat.size);
// // //       fs.readSync(file.fd, buffer);
// // //       fs.closeSync(file);
// // //
// // //       // 上传接口使用 HttpUtil，统一管理 BASE_URL
// // //       const uploadRes = await UserApi.uploadAvatar(buffer); // 需要在 UserApi 添加 uploadAvatar 方法
// // //       this.avatar = uploadRes.data || '';
// // //       this.message = '头像上传成功';
// // //     } catch (e) {
// // //       console.error("上传异常:", e);
// // //       this.message = "上传失败，请重试";
// // //     }
// // //   }
// // //
// // //   // ---------------------------
// // //   // 注册
// // //   // ---------------------------
// // //   async register() {
// // //     if (!this.username || !this.password || !this.confirmPassword || !this.name) {
// // //       this.message = '请填写必填字段';
// // //       return;
// // //     }
// // //     if (this.password !== this.confirmPassword) {
// // //       this.message = '两次密码不一致';
// // //       return;
// // //     }
// // //     if (this.email && !/^\S+@\S+\.\S+$/.test(this.email)) {
// // //       this.message = '邮箱格式不正确';
// // //       return;
// // //     }
// // //     if (this.telephone && !/^1\d{10}$/.test(this.telephone)) {
// // //       this.message = '手机号格式不正确';
// // //       return;
// // //     }
// // //
// // //     const accountVO: UserInfo = {
// // //       username: this.username,
// // //       password: this.password,
// // //       name: this.name,
// // //       role: this.role,
// // //       avatar: this.avatar || undefined,
// // //       email: this.email || undefined,
// // //       telephone: this.telephone || undefined,
// // //       location: this.location || undefined
// // //     };
// // //
// // //     try {
// // //       const result = await UserApi.register(accountVO);
// // //       if ( result.code == "200") {
// // //         this.message = '注册成功';
// // //         try { promptAction.showToast({ message: '注册成功' }); } catch(e){}
// // //         setTimeout(() => { router.replaceUrl({ url: 'pages/LoginPage' }); }, 1000);
// // //       } else {
// // //         this.message = result.msg ?? '注册失败';
// // //       }
// // //     } catch (e) {
// // //       this.message = '网络请求异常';
// // //       console.error("注册异常:", e);
// // //     }
// // //   }
// // // }
// // //
// // // export default RegisterPage;
// // // import router from '@ohos.router';
// // // import promptAction from '@ohos.promptAction';
// // // import { photoAccessHelper } from '@kit.MediaLibraryKit';
// // // import fs from '@ohos.file.fs';
// // // import { UserApi } from '../api/UserApi';
// // // import { UserInfo } from '../model/User'; // 确保这里是 class 定义
// // // import { ApiResponse } from '../model/Response';
// // // @Entry
// // // @Component
// // // struct RegisterPage {
// // //   // -----------------------
// // //   // 1. 状态绑定 (表单字段)
// // //   // -----------------------
// // //   @State username: string = '';
// // //   @State password: string = '';
// // //   @State confirmPassword: string = '';
// // //   @State name: string = '';
// // //   @State role: 'user' | 'admin' = 'user'; // 默认角色
// // //
// // //   // 可选字段
// // //   @State avatar: string = '';
// // //   @State telephone: string = '';
// // //   @State email: string = '';
// // //   @State location: string = '';
// // //
// // //   // 页面状态
// // //   @State isSubmitting: boolean = false;
// // //
// // //   // -----------------------
// // //   // 2. 业务逻辑：头像上传
// // //   // -----------------------
// // //   async pickAndUploadImage() {
// // //     try {
// // //       const picker = new photoAccessHelper.PhotoViewPicker();
// // //       const result = await picker.select({
// // //         MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
// // //         maxSelectNumber: 1
// // //       });
// // //
// // //       if (!result || result.photoUris.length === 0) return;
// // //
// // //       const uri = result.photoUris[0];
// // //       const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
// // //       const stat = fs.statSync(uri);
// // //       const buffer = new ArrayBuffer(stat.size);
// // //       fs.readSync(file.fd, buffer);
// // //       fs.closeSync(file);
// // //
// // //       // 调用 API 上传 (假设 UserApi 有这个方法，或者在这里调用 http)
// // //       // 为了保持页面整洁，建议将上传逻辑也封装进 UserApi
// // //       // 这里演示简单调用，实际请替换为你的上传接口逻辑
// // //       /*
// // //       const uploadRes = await UserApi.uploadFile(buffer);
// // //       this.avatar = uploadRes.data;
// // //       */
// // //       promptAction.showToast({ message: '头像已选择(需对接后端上传接口)' });
// // //       // 模拟上传成功
// // //       this.avatar = "http://uploaded-image-url.com/avatar.jpg";
// // //
// // //     } catch (e) {
// // //       console.error("上传异常:", e);
// // //       promptAction.showToast({ message: "图片处理失败" });
// // //     }
// // //   }
// // //
// // //   // -----------------------
// // //   // 3. 业务逻辑：注册提交
// // //   // -----------------------
// // //   async handleRegister() {
// // //     // 基础校验
// // //     if (!this.username || !this.password || !this.name) {
// // //       promptAction.showToast({ message: '请填写必填字段' });
// // //       return;
// // //     }
// // //     if (this.password !== this.confirmPassword) {
// // //       promptAction.showToast({ message: '两次密码不一致' });
// // //       return;
// // //     }
// // //     if (this.isSubmitting) return;
// // //
// // //     this.isSubmitting = true;
// // //
// // //     try {
// // //       // 【关键修改】：解决 Structural typing 报错
// // //       // 不要直接 const param = { ... }
// // //       // 而是先 new 出来，再赋值
// // //       console.info("注册参数准备:");
// // //       console.info("username:", this.username);
// // //       console.info("password:", this.password);
// // //       console.info("name:", this.name);
// // //       console.info("role:", this.role);
// // //       console.info("avatar:", this.avatar);
// // //       console.info("email:", this.email);
// // //       console.info("telephone:", this.telephone);
// // //       console.info("location:", this.location);
// // //       const userInfo: UserInfo = {
// // //         username: this.username,
// // //         password: this.password,
// // //         name: this.name,
// // //         role: this.role,
// // //         // 可选赋值
// // //         avatar : this.avatar,
// // //         email : this.email,
// // //         telephone : this.telephone,
// // //         location : this.location,
// // //       };
// // //
// // //       // 调用 API
// // //
// // //       const result: ApiResponse<string> = await UserApi.register(userInfo);
// // //
// // //       console.info("注册返回数据:", JSON.stringify(result));
// // //       console.info("返回code类型:", typeof result.code);
// // //       console.info("返回msg:", result.msg);
// // //
// // //       if (result.code == "200" ) {
// // //         promptAction.showToast({ message: '注册成功' });
// // //         setTimeout(() => {
// // //           router.replaceUrl({ url: 'pages/LoginPage' });
// // //         }, 1000);
// // //       } else {
// // //         promptAction.showToast({ message: result.msg || '注册失败' });
// // //       }
// // //
// // //     } catch (e) {
// // //       promptAction.showToast({ message: '网络请求异常' });
// // //       console.error("注册异常:", JSON.stringify(e));
// // //     } finally {
// // //       this.isSubmitting = false;
// // //     }
// // //   }
// // //
// // //   // -----------------------
// // //   // 4. UI 构建
// // //   // -----------------------
// // //   // 提取一个简单的输入框构建函数，减少 build() 代码量
// // //   @Builder InputField(title: string, placeholder: string, value: string, onChange: (val: string) => void, isPassword: boolean = false) {
// // //     Column() {
// // //       Text(title).fontSize(14).fontColor('#666').margin({ bottom: 5 })
// // //       TextInput({ placeholder: placeholder, text: value })
// // //         .type(isPassword ? InputType.Password : InputType.Normal)
// // //         .backgroundColor(Color.White)
// // //         .height(45)
// // //         .borderRadius(8)
// // //         .onChange(onChange)
// // //     }
// // //     .width('100%')
// // //     .margin({ bottom: 15 })
// // //     .alignItems(HorizontalAlign.Start)
// // //   }
// // //
// // //   build() {
// // //     Column() {
// // //       // 顶部导航/标题
// // //       Row() {
// // //         Image($r('app.media.ic_back')) // 确保你有这个图标，没有可用 Text('<') 代替
// // //           .width(24).height(24).margin({ right: 10 })
// // //           .onClick(() => router.back())
// // //         Text('用户注册')
// // //           .fontSize(22).fontWeight(FontWeight.Bold)
// // //       }
// // //       .width('100%').height(56).padding({ left: 15, right: 15 })
// // //       .backgroundColor(Color.White)
// // //       .alignItems(VerticalAlign.Center)
// // //
// // //       // 滚动区域
// // //       Scroll() {
// // //         Column() {
// // //
// // //           // --- 头像选择 ---
// // //           Column() {
// // //             if (this.avatar) {
// // //               Image(this.avatar) // 显示已选图片（如果是本地路径需处理）
// // //                 .width(80).height(80).borderRadius(40)
// // //             } else {
// // //
// // //             }
// // //             Text('点击上传头像').fontSize(14).fontColor(Color.Blue).margin({ top: 8 })
// // //           }
// // //           .margin({ top: 20, bottom: 20 })
// // //           .onClick(() => this.pickAndUploadImage())
// // //
// // //           // --- 必填字段 ---
// // //           this.InputField('用户名 *', '请输入用户名', this.username, (v) => this.username = v)
// // //           this.InputField('真实姓名 *', '请输入真实姓名', this.name, (v) => this.name = v)
// // //           this.InputField('密码 *', '设置密码', this.password, (v) => this.password = v, true)
// // //           this.InputField('确认密码 *', '再次输入密码', this.confirmPassword, (v) => this.confirmPassword = v, true)
// // //
// // //           // --- 角色选择 ---
// // //           Row() {
// // //             Text('注册角色').fontSize(14).fontColor('#666')
// // //             Blank()
// // //             Row({ space: 10 }) {
// // //               Button('普通用户')
// // //                 .fontSize(12).height(30)
// // //                 .backgroundColor(this.role === 'user' ? Color.Blue : '#EEE')
// // //                 .fontColor(this.role === 'user' ? Color.White : Color.Black)
// // //                 .onClick(() => this.role = 'user')
// // //               Button('管理员')
// // //                 .fontSize(12).height(30)
// // //                 .backgroundColor(this.role === 'admin' ? Color.Blue : '#EEE')
// // //                 .fontColor(this.role === 'admin' ? Color.White : Color.Black)
// // //                 .onClick(() => this.role = 'admin')
// // //             }
// // //           }
// // //           .width('100%').height(45).margin({ bottom: 15 })
// // //
// // //           Divider().margin({ bottom: 15 })
// // //
// // //           // --- 可选字段 (可以折叠或直接展示) ---
// // //           this.InputField('邮箱', 'example@email.com', this.email, (v) => this.email = v)
// // //           this.InputField('电话', '11位手机号', this.telephone, (v) => this.telephone = v)
// // //           this.InputField('地址', '居住地址', this.location, (v) => this.location = v)
// // //
// // //           Blank().height(30)
// // //
// // //           // --- 注册按钮 ---
// // //           Button(this.isSubmitting ? '注册中...' : '立即注册')
// // //             .width('100%').height(50)
// // //             .fontSize(18).fontWeight(FontWeight.Bold)
// // //             .backgroundColor(this.isSubmitting ? '#CCC' : Color.Blue)
// // //             .enabled(!this.isSubmitting)
// // //             .onClick(() => this.handleRegister())
// // //
// // //           // --- 去登录 ---
// // //           Text('已有账号？去登录')
// // //             .fontSize(14).fontColor(Color.Blue)
// // //             .margin({ top: 20, bottom: 30 })
// // //             .onClick(() => router.replaceUrl({ url: 'pages/LoginPage' }))
// // //
// // //         }
// // //         .padding(20)
// // //         .width('100%')
// // //       }
// // //       .layoutWeight(1) // 占满剩余高度
// // //       .align(Alignment.Top)
// // //     }
// // //     .width('100%')
// // //     .height('100%')
// // //     .backgroundColor('#F5F5F5')
// // //   }
// // //}
// import router from '@ohos.router';
// import http from '@ohos.net.http';
// import promptAction from '@ohos.promptAction';
// import picker from '@ohos.file.picker'; // 1. 改用文件选择器
// import fs from '@ohos.file.fs';       // 2. 用于文件操作
// import util from '@ohos.util';
// import { BASE_URL, UPLOAD_URL } from '../config';
// // --- 1. 定义数据模型 ---
//
// class RegisterParams {
//   username: string = '';
//   password: string = '';
//   name: string = '';
//   role: 'user' | 'admin' = 'user';
//   // 可选字段
//   avatar?: string = '';
//   telephone?: string = '';
//   email?: string = '';
//   location?: string = '';
//   alipayId?: string = '';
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
//   // --- 必填字段 ---
//   @State username: string = '';
//   @State password: string = '';
//   @State confirmPassword: string = '';
//   @State name: string = '';
//   @State role: 'user' | 'admin' = 'user';
//   @State alipayId: string = '2088722065042473'; // 默认值
//
//   // --- 可选字段 ---
//   @State telephone: string = '';
//   @State email: string = '';
//   @State location: string = '';
//
//   // --- 头像相关 ---
//   @State avatarDisplayPath: string = ''; // 用于在UI上显示的本地路径
//   @State avatarServerUrl: string = '';   // 上传后服务器返回的URL (传给注册接口)
//
//   @State message: string = '';
//   @State isUploading: boolean = false; // 上传状态锁
//
//   // 接口地址
//   // private readonly BASE_URL: string = "http://192.168.3.66:8080/api/accounts";
//   // private readonly UPLOAD_URL: string = "http://192.168.3.66:8080/api/images";
//   private readonly BASE_URL: string = `${BASE_URL}/accounts`; // 现在的写法
//   private readonly UPLOAD_URL: string = UPLOAD_URL;
//
//   build() {
//     Column() {
//       // 标题
//       Text('注册新用户')
//         .fontSize(28)
//         .fontWeight(FontWeight.Bold)
//         .margin({ top: 30, bottom: 20 })
//
//       Scroll() {
//         Column() {
//           // --- 头像选择区域 ---
//           Stack({ alignContent: Alignment.BottomEnd }) {
//             // 显示头像
//             Image(this.avatarDisplayPath ? this.avatarDisplayPath : $r('app.media.appLogo'))
//               .width(90)
//               .height(90)
//               .borderRadius(45)
//               .objectFit(ImageFit.Cover)
//               .backgroundColor('#E0E0E0')
//
//             // 相机图标覆盖
//             Image($r('app.media.appLogo')) // 如果有 ic_camera 图片最好，这里暂用 Logo
//               .width(26)
//               .height(26)
//               .borderRadius(13)
//               .backgroundColor(Color.White)
//               .margin({ right: 5, bottom: 5 })
//           }
//           .onClick(() => {
//             this.selectAndUploadImage(); // 点击触发选择和上传
//           })
//           .margin({ bottom: 20 })
//
//           Text(this.isUploading ? '正在上传头像...' : '点击头像上传')
//             .fontSize(12)
//             .fontColor(this.isUploading ? Color.Blue : Color.Gray)
//             .margin({ bottom: 20 })
//
//           // --- 输入表单 ---
//
//           // 1. 用户名
//           this.InputBuilder('用户名 (必填)', '请输入用户名', this.username, (v) => this.username = v)
//
//           // 2. 真实姓名
//           this.InputBuilder('真实姓名 (必填)', '请输入真实姓名', this.name, (v) => this.name = v)
//
//           // 3. 密码
//           this.InputBuilder('密码 (必填)', '请输入密码', this.password, (v) => this.password = v, true)
//           this.InputBuilder('确认密码 (必填)', '请再次输入密码', this.confirmPassword, (v) => this.confirmPassword = v, true)
//
//           // 4. Alipay ID
//           this.InputBuilder('Alipay ID (必填)', '请输入支付宝ID', this.alipayId, (v) => this.alipayId = v)
//
//           // 5. 角色选择
//           Row() {
//             Text('角色: ').fontSize(16).width(60)
//             Row() {
//               Button('普通用户')
//                 .fontSize(14)
//                 .height(30)
//                 .backgroundColor(this.role === 'user' ? Color.Blue : '#CCCCCC')
//                 .onClick(() => this.role = 'user')
//                 .margin({ right: 10 })
//
//               Button('管理员')
//                 .fontSize(14)
//                 .height(30)
//                 .backgroundColor(this.role === 'admin' ? Color.Blue : '#CCCCCC')
//                 .onClick(() => this.role = 'admin')
//             }
//           }
//           .width('90%')
//           .margin({ bottom: 15 })
//           .justifyContent(FlexAlign.Start)
//
//           // 6. 可选字段
//           this.InputBuilder('邮箱 (可选)', 'user@example.com', this.email, (v) => this.email = v)
//           this.InputBuilder('电话 (可选)', '11位手机号', this.telephone, (v) => this.telephone = v)
//           this.InputBuilder('地址 (可选)', '居住地', this.location, (v) => this.location = v)
//
//           // --- 注册按钮 ---
//           Button('立即注册')
//             .width('90%')
//             .height(50)
//             .margin({ top: 20, bottom: 30 })
//             .fontSize(18)
//             .backgroundColor(Color.Green)
//             .onClick(() => {
//               this.register();
//             })
//
//           // 错误信息展示
//           if (this.message) {
//             Text(this.message)
//               .fontColor(Color.Red)
//               .margin({ bottom: 10 })
//           }
//
//           // 去登录
//           Text('已有账号？去登录')
//             .fontColor(Color.Blue)
//             .margin({ bottom: 50 })
//             .onClick(() => {
//               router.replaceUrl({ url: 'pages/LoginPage' });
//             })
//         }
//         .width('100%')
//       }
//       .layoutWeight(1) // 让 Scroll 占据剩余空间
//     }
//     .width('100%')
//     .height('100%')
//     .backgroundColor('#F5F5F5')
//   }
//
//   // --- 封装一个简单的输入框构建器 ---
//   @Builder InputBuilder(label: string, placeholder: string, value: string, onChange: (v: string) => void, isPwd: boolean = false) {
//     Column() {
//       Text(label).fontSize(14).fontColor('#666').margin({ bottom: 5 }).width('90%')
//       TextInput({ placeholder: placeholder, text: value })
//         .type(isPwd ? InputType.Password : InputType.Normal)
//         .width('90%')
//         .height(45)
//         .backgroundColor(Color.White)
//         .borderRadius(8)
//         .padding({ left: 10 })
//         .onChange(onChange)
//     }
//     .margin({ bottom: 15 })
//   }
//
//   // =====================================================
//   // 核心逻辑 1：从文件夹选择图片 + 复制到沙箱 + 上传
//   // =====================================================
//   async selectAndUploadImage() {
//     try {
//       // 1. 打开文件选择器
//       const documentPicker = new picker.DocumentViewPicker();
//       const options = new picker.DocumentSelectOptions();
//       options.maxSelectNumber = 1;
//       const result = await documentPicker.select(options);
//
//       if (!result || result.length === 0) return;
//
//       const sourceUri = result[0];
//
//       // 2. 将文件复制到沙箱 Cache 目录 (标准操作，确保有读取权限)
//       const context = getContext(this);
//       const cacheDir = context.cacheDir;
//       const fileName = `avatar_${new Date().getTime()}.jpg`; // 随机文件名
//       const targetPath = `${cacheDir}/${fileName}`;
//
//       let srcFile = fs.openSync(sourceUri, fs.OpenMode.READ_ONLY);
//       let destFile = fs.openSync(targetPath, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
//       let bufSize = 4096;
//       let buffer = new ArrayBuffer(bufSize);
//       let readLen = 0;
//       while ((readLen = fs.readSync(srcFile.fd, buffer, { length: bufSize })) > 0) {
//         fs.writeSync(destFile.fd, buffer, { length: readLen });
//       }
//       fs.closeSync(srcFile);
//       fs.closeSync(destFile);
//
//       // 更新界面显示
//       this.avatarDisplayPath = `file://${targetPath}`;
//
//       // 3. 读取文件所有内容到内存
//       const fileStat = fs.statSync(targetPath);
//       const fileContent = new ArrayBuffer(fileStat.size);
//       const fileToRead = fs.openSync(targetPath, fs.OpenMode.READ_ONLY);
//       fs.readSync(fileToRead.fd, fileContent);
//       fs.closeSync(fileToRead);
//
//       // =========================================================
//       // 【关键】手动构造 Multipart/form-data 数据包
//       // =========================================================
//       this.isUploading = true;
//
//       // A. 定义“边界”字符串 (Boundary)，用于分隔数据
//       const boundary = '----WebKitFormBoundary' + new Date().getTime();
//
//       // B. 构造“头部”字符串
//       // 注意：name="file" 必须与后端 Controller 接收的参数名一致！
//       // SpringBoot 默认就是 "file"。Web端 ElementUI 默认也是 "file"。
//       let headerStr = `--${boundary}\r\n`;
//       headerStr += `Content-Disposition: form-data; name="file"; filename="${fileName}"\r\n`;
//       headerStr += `Content-Type: image/jpeg\r\n`;
//       headerStr += `\r\n`; // 头部和正文之间必须有个空行
//
//       // C. 构造“尾部”字符串
//       let footerStr = `\r\n--${boundary}--`;
//
//       // D. 编码字符串为字节数组
//       let textEncoder = new util.TextEncoder();
//       let headerBytes = textEncoder.encodeInto(headerStr);
//       let footerBytes = textEncoder.encodeInto(footerStr);
//       let fileBytes = new Uint8Array(fileContent);
//
//       // E. 拼接完整数据包 (头 + 文件内容 + 尾)
//       let totalSize = headerBytes.length + fileBytes.length + footerBytes.length;
//       let fullPayload = new Uint8Array(totalSize);
//
//       fullPayload.set(headerBytes, 0);
//       fullPayload.set(fileBytes, headerBytes.length);
//       fullPayload.set(footerBytes, headerBytes.length + fileBytes.length);
//
//       // =========================================================
//       // 4. 发送请求
//       // =========================================================
//       const httpRequest = http.createHttp();
//
//       try {
//         const res = await httpRequest.request(
//           // 这里的 URL 改回你原来的通用接口
//           "http://192.168.3.66:8080/api/images",
//           {
//             method: http.RequestMethod.POST,
//             header: {
//               // 告诉后端边界在哪里
//               "Content-Type": `multipart/form-data; boundary=${boundary}`,
//             },
//             extraData: fullPayload.buffer, // 发送拼接好的二进制数据
//             connectTimeout: 10000
//           }
//         );
//
//         console.info("上传响应码:", res.responseCode);
//         console.info("上传响应体:", res.result.toString());
//
//         if (res.responseCode === 200) {
//           // 解析后端返回
//           // 根据你的Service，它返回的是 String (OSS地址)，
//           // 但 Controller 通常会包装成 JSON {code:200, data:"url..."}
//           let resData = JSON.parse(res.result.toString()) as ServerResponse;
//
//           if (resData.code == 200 || resData.success) {
//             this.avatarServerUrl = resData.data || "";
//             promptAction.showToast({ message: '上传成功' });
//           } else {
//             promptAction.showToast({ message: '上传失败: ' + resData.msg });
//           }
//         } else {
//           promptAction.showToast({ message: `服务器报错: ${res.responseCode}` });
//         }
//       } catch (err) {
//         console.error('上传请求异常:', JSON.stringify(err));
//         promptAction.showToast({ message: '网络请求错误' });
//       } finally {
//         this.isUploading = false;
//         httpRequest.destroy();
//       }
//
//     } catch (err) {
//       console.error('上传流程异常:', JSON.stringify(err));
//       promptAction.showToast({ message: '图片处理失败' });
//     }
//   }
//
//   // =====================================================
//   // 核心逻辑 2：注册提交
//   // =====================================================
//   async register() {
//     // 基础校验
//     if (!this.username || !this.password || !this.confirmPassword || !this.name) {
//       this.message = '请填写所有必填字段 (*)';
//       promptAction.showToast({ message: '请完善信息' });
//       return;
//     }
//
//     if (this.password !== this.confirmPassword) {
//       this.message = '两次密码输入不一致';
//       return;
//     }
//
//     // 构造请求对象
//     const registerData: RegisterParams = {
//       username: this.username,
//       password: this.password,
//       name: this.name,
//       role: this.role,
//       alipayId: this.alipayId,
//       // 使用上传后获得的 URL，如果没有上传，传空字符串
//       avatar: this.avatarServerUrl,
//       email: this.email,
//       telephone: this.telephone,
//       location: this.location
//     };
//
//     let httpRequest = http.createHttp();
//
//     try {
//       console.info('正在注册:', JSON.stringify(registerData));
//
//       const res = await httpRequest.request(
//         this.BASE_URL,
//         {
//           method: http.RequestMethod.POST,
//           header: { 'Content-Type': 'application/json; charset=UTF-8' },
//           extraData: JSON.stringify(registerData),
//           expectDataType: http.HttpDataType.STRING,
//           connectTimeout: 5000
//         }
//       );
//
//       console.info("注册响应:", res.result.toString());
//
//       if (res.responseCode === 200) {
//         let result = JSON.parse(res.result.toString()) as ServerResponse;
//
//         // 兼容 code 为 200 (数字) 或 "200" (字符串)
//         if (result.code == 200 || result.code == "200" || result.success) {
//           promptAction.showToast({ message: '注册成功！正在跳转...' });
//           setTimeout(() => {
//             router.replaceUrl({ url: 'pages/LoginPage' });
//           }, 1500);
//         } else {
//           this.message = result.msg ?? '注册失败，请检查输入';
//         }
//       } else {
//         this.message = `服务器错误 (${res.responseCode})`;
//       }
//
//     } catch (err) {
//       this.message = '网络请求失败，请检查服务器或IP';
//       console.error('Register Error:', JSON.stringify(err));
//     } finally {
//       httpRequest.destroy();
//     }
//   }
// }
import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import picker from '@ohos.file.picker';
import fs from '@ohos.file.fs';
import util from '@ohos.util';
// 假设 config 里面导出了这两个常量，如果没有请取消下面的注释并手动定义
// import { BASE_URL, UPLOAD_URL } from '../config';

// --- 1. 定义数据模型 ---

class RegisterParams {
  username: string = '';
  password: string = '';
  name: string = '';
  role: 'user' | 'admin' = 'user';
  // 可选字段
  avatar?: string = '';
  telephone?: string = '';
  email?: string = '';
  location?: string = '';
  alipayId?: string = '';
  // 【新增】字段
  contact_info?: string = ''; // 联系方式
  code?: string = '';         // 收款码图片的URL
}

class ServerResponse {
  code: string | number = '';
  msg: string | null = null;
  data: string | null = null; // 这里假设上传接口返回 data 是 url 字符串
  success: boolean = false;
}

@Entry
@Component
struct RegisterPage {
  // --- 必填字段 ---
  @State username: string = '';
  @State password: string = '';
  @State confirmPassword: string = '';
  @State name: string = '';
  @State role: 'user' | 'admin' = 'user';
  @State alipayId: string = '2088722065042473';

  // --- 可选字段 ---
  @State telephone: string = '';
  @State email: string = '';
  @State location: string = '';
  // 【新增】联系方式
  @State contact_info: string = '';

  // --- 图片相关状态 ---
  // 1. 头像
  @State avatarDisplayPath: string = '';
  @State avatarServerUrl: string = '';
  @State isUploadingAvatar: boolean = false;

  // 2. 收款码 【新增】
  @State codeDisplayPath: string = '';
  @State codeServerUrl: string = '';
  @State isUploadingCode: boolean = false;

  @State message: string = '';

  // 接口地址 (请确保 IP 是你电脑的局域网 IP)
  private readonly BASE_URL: string = "http://192.168.3.66:8080/api/accounts";
  private readonly UPLOAD_URL: string = "http://192.168.3.66:8080/api/images";

  build() {
    Column() {
      // 标题
      Text('注册新用户')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 30, bottom: 20 })

      Scroll() {
        Column() {
          // ==============================
          // 区域 1: 头像上传
          // ==============================
          Text('用户头像').fontSize(14).fontColor('#666').margin({bottom: 5})
          Stack({ alignContent: Alignment.BottomEnd }) {
            Image(this.avatarDisplayPath ? this.avatarDisplayPath : $r('app.media.appLogo'))
              .width(90)
              .height(90)
              .borderRadius(45)
              .objectFit(ImageFit.Cover)
              .backgroundColor('#E0E0E0')

            Image($r('app.media.appLogo')) // 小相机图标
              .width(26)
              .height(26)
              .borderRadius(13)
              .backgroundColor(Color.White)
              .margin({ right: 5, bottom: 5 })
          }
          .onClick(() => {
            // 传入 'avatar' 标记
            this.selectAndUploadImage('avatar');
          })
          .margin({ bottom: 5 })

          Text(this.isUploadingAvatar ? '正在上传头像...' : '点击上传头像')
            .fontSize(12)
            .fontColor(this.isUploadingAvatar ? Color.Blue : Color.Gray)
            .margin({ bottom: 20 })


          // ==============================
          // 区域 2: 输入表单
          // ==============================

          this.InputBuilder('用户名 (必填)', '请输入用户名', this.username, (v) => this.username = v)
          this.InputBuilder('真实姓名 (必填)', '请输入真实姓名', this.name, (v) => this.name = v)
          this.InputBuilder('密码 (必填)', '请输入密码', this.password, (v) => this.password = v, true)
          this.InputBuilder('确认密码 (必填)', '请再次输入密码', this.confirmPassword, (v) => this.confirmPassword = v, true)
          //this.InputBuilder('Alipay ID (必填)', '请输入支付宝ID', this.alipayId, (v) => this.alipayId = v)

          // 【新增】联系方式
          this.InputBuilder('联系方式 (Contact Info)', '微信号或手机号', this.contact_info, (v) => this.contact_info = v)

          // 角色选择
          Row() {
            Text('角色: ').fontSize(16).width(60)
            Row() {
              Button('普通用户')
                .fontSize(14)
                .height(30)
                .backgroundColor(this.role === 'user' ? Color.Blue : '#CCCCCC')
                .onClick(() => this.role = 'user')
                .margin({ right: 10 })

              Button('管理员')
                .fontSize(14)
                .height(30)
                .backgroundColor(this.role === 'admin' ? Color.Blue : '#CCCCCC')
                .onClick(() => this.role = 'admin')
            }
          }
          .width('90%')
          .margin({ bottom: 15 })
          .justifyContent(FlexAlign.Start)

          // 其他可选字段
          this.InputBuilder('邮箱 (可选)', 'user@example.com', this.email, (v) => this.email = v)
          this.InputBuilder('电话 (可选)', '11位手机号', this.telephone, (v) => this.telephone = v)
          this.InputBuilder('地址 (可选)', '居住地', this.location, (v) => this.location = v)


          // ==============================
          // 区域 3: 收款码上传 (新增)
          // ==============================
          Text('商家收款码 (Code)').fontSize(14).fontColor('#666').margin({bottom: 5, top: 10}).width('90%')

          Stack({ alignContent: Alignment.Center }) {
            // 显示区域：如果是方的收款码
            Image(this.codeDisplayPath ? this.codeDisplayPath : '')
              .width(150)
              .height(150)
              .objectFit(ImageFit.Contain) // 保持比例
              .backgroundColor('#F0F0F0')
              .borderRadius(8)
              .border({ width: 1, color: '#CCCCCC', style: BorderStyle.Dashed })

            if (!this.codeDisplayPath) {
              Column() {
                Text('+').fontSize(40).fontColor('#999')
                Text('上传收款码').fontSize(12).fontColor('#999')
              }
            }
          }
          .width(150)
          .height(150)
          .margin({ bottom: 5 })
          .onClick(() => {
            // 传入 'code' 标记
            this.selectAndUploadImage('code');
          })

          Text(this.isUploadingCode ? '正在上传收款码...' : '点击图片选择收款码')
            .fontSize(12)
            .fontColor(this.isUploadingCode ? Color.Blue : Color.Gray)
            .margin({ bottom: 30 })


          // ==============================
          // 区域 4: 注册按钮
          // ==============================
          Button('立即注册')
            .width('90%')
            .height(50)
            .margin({ bottom: 30 })
            .fontSize(18)
            .backgroundColor(Color.Green)
            .onClick(() => {
              this.register();
            })

          if (this.message) {
            Text(this.message)
              .fontColor(Color.Red)
              .margin({ bottom: 10 })
          }

          Text('已有账号？去登录')
            .fontColor(Color.Blue)
            .margin({ bottom: 50 })
            .onClick(() => {
              router.replaceUrl({ url: 'pages/LoginPage' });
            })
        }
        .width('100%')
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder InputBuilder(label: string, placeholder: string, value: string, onChange: (v: string) => void, isPwd: boolean = false) {
    Column() {
      Text(label).fontSize(14).fontColor('#666').margin({ bottom: 5 }).width('90%')
      TextInput({ placeholder: placeholder, text: value })
        .type(isPwd ? InputType.Password : InputType.Normal)
        .width('90%')
        .height(45)
        .backgroundColor(Color.White)
        .borderRadius(8)
        .padding({ left: 10 })
        .onChange(onChange)
    }
    .margin({ bottom: 15 })
  }

  // =====================================================
  // 通用图片上传逻辑 (支持 头像 和 收款码)
  // 参数 type: 'avatar' | 'code'
  // =====================================================
  async selectAndUploadImage(type: 'avatar' | 'code') {
    try {
      // 1. 打开文件选择器
      const documentPicker = new picker.DocumentViewPicker();
      const options = new picker.DocumentSelectOptions();
      options.maxSelectNumber = 1;
      const result = await documentPicker.select(options);

      if (!result || result.length === 0) return;

      const sourceUri = result[0];

      // 2. 复制到沙箱
      const context = getContext(this);
      const cacheDir = context.cacheDir;
      const timeStr = new Date().getTime();
      const fileName = `${type}_${timeStr}.jpg`; // 区分文件名前缀
      const targetPath = `${cacheDir}/${fileName}`;

      let srcFile = fs.openSync(sourceUri, fs.OpenMode.READ_ONLY);
      let destFile = fs.openSync(targetPath, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
      let bufSize = 4096;
      let buffer = new ArrayBuffer(bufSize);
      let readLen = 0;
      while ((readLen = fs.readSync(srcFile.fd, buffer, { length: bufSize })) > 0) {
        fs.writeSync(destFile.fd, buffer, { length: readLen });
      }
      fs.closeSync(srcFile);
      fs.closeSync(destFile);

      // 3. 更新 UI 显示
      const displayPath = `file://${targetPath}`;
      if (type === 'avatar') {
        this.avatarDisplayPath = displayPath;
        this.isUploadingAvatar = true;
      } else {
        this.codeDisplayPath = displayPath;
        this.isUploadingCode = true;
      }

      // 4. 读取内容准备上传
      const fileStat = fs.statSync(targetPath);
      const fileContent = new ArrayBuffer(fileStat.size);
      const fileToRead = fs.openSync(targetPath, fs.OpenMode.READ_ONLY);
      fs.readSync(fileToRead.fd, fileContent);
      fs.closeSync(fileToRead);

      // 5. 手动拼接 Multipart
      const boundary = '----WebKitFormBoundary' + timeStr;

      let headerStr = `--${boundary}\r\n`;
      headerStr += `Content-Disposition: form-data; name="file"; filename="${fileName}"\r\n`;
      headerStr += `Content-Type: image/jpeg\r\n`;
      headerStr += `\r\n`;

      let footerStr = `\r\n--${boundary}--`;

      let textEncoder = new util.TextEncoder();
      let headerBytes = textEncoder.encodeInto(headerStr);
      let footerBytes = textEncoder.encodeInto(footerStr);
      let fileBytes = new Uint8Array(fileContent);

      let totalSize = headerBytes.length + fileBytes.length + footerBytes.length;
      let fullPayload = new Uint8Array(totalSize);

      fullPayload.set(headerBytes, 0);
      fullPayload.set(fileBytes, headerBytes.length);
      fullPayload.set(footerBytes, headerBytes.length + fileBytes.length);

      // 6. 发送请求
      const httpRequest = http.createHttp();

      try {
        const res = await httpRequest.request(
          this.UPLOAD_URL, // 两个图片都传到同一个接口
          {
            method: http.RequestMethod.POST,
            header: {
              "Content-Type": `multipart/form-data; boundary=${boundary}`,
            },
            extraData: fullPayload.buffer,
            connectTimeout: 10000
          }
        );

        if (res.responseCode === 200) {
          let resData = JSON.parse(res.result.toString()) as ServerResponse;
          if (resData.code == 200 || resData.success) {
            const serverUrl = resData.data || "";
            // 根据类型保存到不同的变量
            if (type === 'avatar') {
              this.avatarServerUrl = serverUrl;
              promptAction.showToast({ message: '头像上传成功' });
            } else {
              this.codeServerUrl = serverUrl;
              promptAction.showToast({ message: '收款码上传成功' });
            }
          } else {
            promptAction.showToast({ message: '上传业务失败: ' + resData.msg });
          }
        } else {
          promptAction.showToast({ message: `上传HTTP错误: ${res.responseCode}` });
        }
      } catch (err) {
        console.error('上传异常:', JSON.stringify(err));
        promptAction.showToast({ message: '网络请求异常' });
      } finally {
        // 重置 loading 状态
        if (type === 'avatar') {
          this.isUploadingAvatar = false;
        } else {
          this.isUploadingCode = false;
        }
        httpRequest.destroy();
      }

    } catch (err) {
      console.error('流程异常:', JSON.stringify(err));
      // 重置 loading 状态
      if (type === 'avatar') {
        this.isUploadingAvatar = false;
      } else {
        this.isUploadingCode = false;
      }
    }
  }

  // =====================================================
  // 注册提交
  // =====================================================
  async register() {
    // 基础校验
    if (!this.username || !this.password || !this.confirmPassword || !this.name) {
      promptAction.showToast({ message: '请填写必填字段 (*)' });
      return;
    }

    if (this.password !== this.confirmPassword) {
      promptAction.showToast({ message: '两次密码输入不一致' });
      return;
    }

    // 构造请求对象
    const registerData: RegisterParams = {
      username: this.username,
      password: this.password,
      name: this.name,
      role: this.role,
      alipayId: this.alipayId,
      // 普通字段
      email: this.email,
      telephone: this.telephone,
      location: this.location,
      // 【新增】字段
      contact_info: this.contact_info,
      // 【图片】字段，使用上传成功后拿到的服务器URL
      avatar: this.avatarServerUrl,
      code: this.codeServerUrl
    };

    let httpRequest = http.createHttp();

    try {
      console.info('正在注册:', JSON.stringify(registerData));

      const res = await httpRequest.request(
        this.BASE_URL,
        {
          method: http.RequestMethod.POST,
          header: { 'Content-Type': 'application/json; charset=UTF-8' },
          extraData: JSON.stringify(registerData),
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 5000
        }
      );

      console.info("注册响应:", res.result.toString());

      if (res.responseCode === 200) {
        let result = JSON.parse(res.result.toString()) as ServerResponse;

        if (result.code == 200 || result.code == "200" || result.success) {
          promptAction.showToast({ message: '注册成功！请登录' });
          setTimeout(() => {
            router.replaceUrl({ url: 'pages/LoginPage' });
          }, 1500);
        } else {
          // 处理后端返回的错误 (如用户名已存在)
          this.message = result.msg ?? '注册失败，请检查输入';
          promptAction.showToast({ message: result.msg ?? '注册失败' });
        }
      } else {
        this.message = `服务器错误 (${res.responseCode})`;
      }

    } catch (err) {
      this.message = '网络请求失败，请检查服务器或IP';
      console.error('Register Error:', JSON.stringify(err));
    } finally {
      httpRequest.destroy();
    }
  }
}