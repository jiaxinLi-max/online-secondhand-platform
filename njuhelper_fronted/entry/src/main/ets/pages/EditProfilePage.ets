// import router from '@ohos.router';
// import http from '@ohos.net.http';
// import promptAction from '@ohos.promptAction';
// import {  UserApi} from '../api/UserApi';
// //import { ApiResponse } from '../model/Response';
// import { UserInfoRequest} from '../model/User';
//
// // 用户信息类型
// interface UserInfo {
//   username: string;
//   name?: string;
//   role?: string;
//   avatar?: string;
//   telephone?: string;
//   email?: string;
//   location?: string;
// }
//
// // 后端通用响应
// interface ApiResponse {
//   code: string;
//   msg: string | null;
//   data: boolean | UserInfo | null;
// }
//
// // 更新参数
// interface UpdateUserParams {
//   username: string;
//   password?: string;
//   name?: string;
//   avatar?: string;
//   role?: string;
//   telephone?: string;
//   email?: string;
//   location?: string;
// }
//
// @Entry
// @Component
// struct EditProfilePage {
//   @State name: string = '';
//   @State email: string = '';
//   @State telephone: string = '';
//   @State location: string = '';
//   @State avatar: string = '';
//   @State message: string = '';
//   @State isLoading: boolean = false;
//
//   private readonly BASE_URL: string = "http://localhost:8080/api/accounts";
//   private token: string = '';
//   private currentUsername: string = '';
//   private originalUserInfo: UserInfo | null = null;
//
//   async aboutToAppear() {
//     this.token = await AppStorage.Get<string>('token') || '';
//     this.currentUsername = await AppStorage.Get<string>('currentUsername') || '';
//
//     if (!this.token || !this.currentUsername) {
//       promptAction.showToast({ message: '请先登录' });
//       return;
//     }
//
//     const params = router.getParams() as Record<string, string> | null;
//     if (params && params.userInfo) {
//       try {
//         const parsed: UserInfo = JSON.parse(params.userInfo);
//         this.originalUserInfo = parsed;
//         this.fillForm(parsed);
//       } catch (err) {
//         console.error("解析路由参数失败:", err);
//         await this.fetchUserInfo();
//       }
//     } else {
//       await this.fetchUserInfo();
//     }
//   }
//
//   private fillForm(info: UserInfo) {
//     this.name = info.name || '';
//     this.email = info.email || '';
//     this.telephone = info.telephone || '';
//     this.location = info.location || '';
//     this.avatar = info.avatar || '';
//   }
//
//   private async fetchUserInfo() {
//     const httpRequest = http.createHttp();
//     try {
//       const res = await httpRequest.request(`${this.BASE_URL}/${this.currentUsername}`, {
//         method: http.RequestMethod.GET,
//         header: { token: this.token },
//         expectDataType: http.HttpDataType.STRING
//       });
//
//       if (res.responseCode === 200) {
//         const result: ApiResponse = JSON.parse(res.result.toString()) as ApiResponse;
//         if (result.code === "200" && result.data && typeof result.data === 'object') {
//           this.originalUserInfo = result.data as UserInfo;
//           this.fillForm(this.originalUserInfo);
//         } else {
//           promptAction.showToast({ message: result.msg || '获取用户信息失败' });
//         }
//       } else {
//         promptAction.showToast({ message: `服务器错误: ${res.responseCode}` });
//       }
//     } catch (err) {
//       console.error("获取用户信息异常:", err);
//       promptAction.showToast({ message: '网络请求异常' });
//     } finally {
//       httpRequest.destroy();
//     }
//   }
//
//   private validatePhone(phone: string): boolean {
//     return /^1[3-9]\d{9}$/.test(phone);
//   }
//
//   private validateEmail(email: string): boolean {
//     return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
//   }
//
//   private async updateUserInfo(params: UpdateUserParams): Promise<ApiResponse> {
//     const httpRequest = http.createHttp();
//     try {
//       const res = await httpRequest.request(this.BASE_URL, {
//         method: http.RequestMethod.PUT,
//         header: {
//           'Content-Type': 'application/json',
//           'token': this.token
//         },
//         extraData: params,
//         expectDataType: http.HttpDataType.STRING
//       });
//       return JSON.parse(res.result.toString()) as ApiResponse;
//     } catch (err) {
//       console.error("PUT 请求异常:", err);
//       throw new Error(String(err));
//     } finally {
//       httpRequest.destroy();
//     }
//   }
//
//   async saveChanges() {
//     if (!this.token || !this.currentUsername) {
//       promptAction.showToast({ message: '请先登录' });
//       return;
//     }
//
//     if (this.telephone && !this.validatePhone(this.telephone)) {
//       promptAction.showToast({ message: '手机号格式不正确' });
//       return;
//     }
//     if (this.email && !this.validateEmail(this.email)) {
//       promptAction.showToast({ message: '邮箱格式不正确' });
//       return;
//     }
//
//     const updateParams: UpdateUserParams = {
//       username: this.currentUsername,
//       name: this.name,
//       email: this.email,
//       telephone: this.telephone,
//       location: this.location,
//       avatar: this.avatar,
//       role: this.originalUserInfo?.role
//     };
//
//     this.isLoading = true;
//     this.message = '正在保存...';
//
//     try {
//       const resp = await this.updateUserInfo(updateParams);
//       console.info('PUT 解析后 resp:', JSON.stringify(resp));
//
//       if (resp.code === "200" && resp.data === true) {
//         this.message = '更新成功';
//         promptAction.showToast({ message: '个人信息更新成功' });
//         setTimeout(() => router.back(), 900);
//       } else {
//         this.message = resp.msg || '更新失败';
//         promptAction.showToast({ message: this.message });
//       }
//     } catch (err) {
//       console.error('保存修改异常:', err);
//       promptAction.showToast({ message: '网络异常' });
//     } finally {
//       this.isLoading = false;
//     }
//   }
//
//   build() {
//     Column() {
//       Row() {
//         Text("< 返回").onClick(() => router.back()).fontSize(18).fontColor(Color.White).margin({ left: 15 });
//         Text("编辑个人信息").fontSize(20).fontWeight(FontWeight.Bold).fontColor(Color.White).margin({ left: 20 });
//         Blank();
//       }
//       .width("100%")
//       .height(56)
//       .backgroundColor("#f6dd84")
//       .alignItems(VerticalAlign.Center);
//
//       Scroll() {
//         Column() {
//           Text("头像 URL")
//           TextInput({ text: this.avatar }).onChange(v => this.avatar = v);
//           Text("姓名")
//           TextInput({ text: this.name }).onChange(v => this.name = v);
//           Text("邮箱")
//           TextInput({ text: this.email }).onChange(v => this.email = v);
//           Text("电话")
//           TextInput({ text: this.telephone }).onChange(v => this.telephone = v);
//           Text("地址")
//           TextInput({ text: this.location }).onChange(v => this.location = v);
//
//           if (this.message) {
//             Text(this.message).fontColor(this.message.includes('成功') ? Color.Green : Color.Red).margin({ top: 8, bottom: 8 });
//           }
//
//           Button(this.isLoading ? "保存中…" : "保存修改").enabled(!this.isLoading).onClick(() => this.saveChanges());
//           Button("重置").onClick(() => this.originalUserInfo && this.fillForm(this.originalUserInfo));
//         }
//         .padding(15)
//       }
//     }
//     .width("100%")
//     .height("100%")
//     .backgroundColor("#F5F5F5");
//   }
// }
//
// export default EditProfilePage;
// 4
import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import picker from '@ohos.file.picker'; // 导入文件选择器
import fs from '@ohos.file.fs';       // 导入文件系统
import util from '@ohos.util';        // 导入工具类(用于编码)
import { BASE_URL, UPLOAD_URL } from '../config'; // 确保你的 config.ets 存在

// 1. 更新用户信息接口，补全 contact_info 和 code
interface UserInfo {
  username: string;
  name?: string;
  role?: string;
  avatar?: string;
  telephone?: string;
  email?: string;
  location?: string;
  contact_info?: string; // 新增
  code?: string;         // 新增
}

// 2. 更新提交参数接口
interface UpdateUserParams {
  username: string;
  password?: string;
  name?: string;
  avatar?: string;
  role?: string;
  telephone?: string;
  email?: string;
  location?: string;
  contact_info?: string; // 新增
  code?: string;         // 新增
}

// 后端通用响应
interface ApiResponse {
  code: string;
  msg: string | null;
  data: boolean | UserInfo | null;
}

@Entry
@Component
struct EditProfilePage {
  // 表单状态
  @State name: string = '';
  @State email: string = '';
  @State telephone: string = '';
  @State location: string = '';
  @State contact_info: string = ''; // 新增

  // 图片相关状态
  @State avatar: string = '';      // 最终存入数据库的头像URL
  @State code: string = '';        // 最终存入数据库的收款码URL

  // 本地预览路径 (用于刚选完图还没刷新网络链接时显示)
  @State avatarLocalPath: string = '';
  @State codeLocalPath: string = '';

  // 状态锁
  @State message: string = '';
  @State isLoading: boolean = false;
  @State isUploadingAvatar: boolean = false;
  @State isUploadingCode: boolean = false;

  // API 地址
  private readonly UPDATE_URL: string = `${BASE_URL}/accounts`; // PUT 接口
  private readonly UPLOAD_URL: string = UPLOAD_URL;           // 上传接口
  // 图片基础路径 (用于拼接文件名)
  // 注意：这里需要截取 BASE_URL 的前缀，通常是 http://ip:8080/api/images/
  private readonly IMAGE_BASE_URL: string = UPLOAD_URL + "/";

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

    // 获取传递过来的参数进行回显
    const params = router.getParams() as Record<string, string> | null;
    if (params && params.userInfo) {
      try {
        const parsed: UserInfo = JSON.parse(params.userInfo);
        this.originalUserInfo = parsed;
        this.fillForm(parsed);
      } catch (err) {
        console.error("解析路由参数失败:", err);
        // 如果解析失败，重新请求一次
        await this.fetchUserInfo();
      }
    } else {
      await this.fetchUserInfo();
    }
  }

  // 填充表单数据
  private fillForm(info: UserInfo) {
    this.name = info.name || '';
    this.email = info.email || '';
    this.telephone = info.telephone || '';
    this.location = info.location || '';
    this.contact_info = info.contact_info || '';
    this.avatar = info.avatar || '';
    this.code = info.code || '';
  }

  // 处理图片 URL (兼容文件名和完整URL)
  private resolveUrl(url: string | undefined): string {
    if (!url || url === '' || url === 'null') return '';
    if (url.startsWith('http')) return url;
    if (url.startsWith('file://')) return url;
    // 如果是文件名，拼接前缀
    const cleanPath = url.startsWith('/') ? url.substring(1) : url;
    // 注意：这里简单的拼接逻辑，具体看你 UPLOAD_URL 的定义
    // 如果 UPLOAD_URL 是 .../api/images，那直接加上 /filename
    return this.UPLOAD_URL + "/" + cleanPath;
  }

  // 重新获取用户信息 (作为兜底)
  private async fetchUserInfo() {
    const httpRequest = http.createHttp();
    try {
      const res = await httpRequest.request(`${this.UPDATE_URL}/${this.currentUsername}`, {
        method: http.RequestMethod.GET,
        header: { token: this.token },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        const result: ApiResponse = JSON.parse(res.result.toString()) as ApiResponse;
        if (result.code === "200" && result.data && typeof result.data === 'object') {
          this.originalUserInfo = result.data as UserInfo;
          this.fillForm(this.originalUserInfo);
        }
      }
    } catch (err) {
      console.error("获取用户信息异常:", err);
    } finally {
      httpRequest.destroy();
    }
  }

  // =====================================================
  // 核心功能：选择图片并上传 (完全复用注册页逻辑)
  // type: 'avatar' | 'code'
  // =====================================================
  async selectAndUploadImage(type: 'avatar' | 'code') {
    try {
      // 1. 文件选择器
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
      const fileName = `${type}_${timeStr}.jpg`;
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

      // 3. 更新本地预览
      const displayPath = `file://${targetPath}`;
      if (type === 'avatar') {
        this.avatarLocalPath = displayPath;
        this.isUploadingAvatar = true;
      } else {
        this.codeLocalPath = displayPath;
        this.isUploadingCode = true;
      }

      // 4. 读取文件准备上传
      const fileStat = fs.statSync(targetPath);
      const fileContent = new ArrayBuffer(fileStat.size);
      const fileToRead = fs.openSync(targetPath, fs.OpenMode.READ_ONLY);
      fs.readSync(fileToRead.fd, fileContent);
      fs.closeSync(fileToRead);

      // 5. 构造 Multipart 表单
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

      // 6. 发送上传请求
      const httpRequest = http.createHttp();
      try {
        const res = await httpRequest.request(this.UPLOAD_URL, {
          method: http.RequestMethod.POST,
          header: { "Content-Type": `multipart/form-data; boundary=${boundary}` },
          extraData: fullPayload.buffer,
          connectTimeout: 10000
        });

        if (res.responseCode === 200) {
          // 假设后端返回结构 {code:200, data:"http://..."}
          // 如果你的后端直接返回字符串，请调整这里
          let resData = JSON.parse(res.result.toString()) as ApiResponse;
          if (resData.code == "200" || resData.data) {
            // 获取服务器返回的 URL
            // 注意：如果 data 是 boolean，说明接口不一样；这里假设 data 是字符串URL
            const serverUrl = (typeof resData.data === 'string') ? resData.data : "";

            if (type === 'avatar') {
              this.avatar = serverUrl;
              promptAction.showToast({ message: '头像上传成功' });
            } else {
              this.code = serverUrl;
              promptAction.showToast({ message: '收款码上传成功' });
            }
          }
        } else {
          promptAction.showToast({ message: '上传失败: ' + res.responseCode });
        }
      } catch (err) {
        promptAction.showToast({ message: '上传网络异常' });
      } finally {
        if (type === 'avatar') this.isUploadingAvatar = false;
        else this.isUploadingCode = false;
        httpRequest.destroy();
      }
    } catch (err) {
      console.error('上传流程错误:', JSON.stringify(err));
    }
  }

  // =====================================================
  // 保存修改 (PUT)
  // =====================================================
  async saveChanges() {
    if (!this.token || !this.currentUsername) return;

    // 简单校验
    if (this.telephone && !/^1[3-9]\d{9}$/.test(this.telephone)) {
      promptAction.showToast({ message: '手机号格式不正确' });
      return;
    }

    const updateParams: UpdateUserParams = {
      username: this.currentUsername,
      name: this.name,
      email: this.email,
      telephone: this.telephone,
      location: this.location,
      contact_info: this.contact_info, // 提交新增字段
      avatar: this.avatar,             // 提交图片URL
      code: this.code,                 // 提交收款码URL
      role: this.originalUserInfo?.role
    };

    this.isLoading = true;
    this.message = '正在保存...';

    const httpRequest = http.createHttp();
    try {
      console.info("提交更新参数:", JSON.stringify(updateParams));

      const res = await httpRequest.request(this.UPDATE_URL, {
        method: http.RequestMethod.PUT,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        extraData: JSON.stringify(updateParams),
        expectDataType: http.HttpDataType.STRING
      });

      const resp = JSON.parse(res.result.toString()) as ApiResponse;
      console.info('更新结果:', JSON.stringify(resp));

      if (resp.code === "200") {
        this.message = '更新成功';
        promptAction.showToast({ message: '信息更新成功' });
        setTimeout(() => router.back(), 800);
      } else {
        this.message = resp.msg || '更新失败';
        promptAction.showToast({ message: this.message });
      }
    } catch (err) {
      console.error('保存异常:', err);
      promptAction.showToast({ message: '网络异常' });
    } finally {
      this.isLoading = false;
      httpRequest.destroy();
    }
  }

  // UI 构建
  build() {
    Column() {
      // 顶部导航
      Row() {
        Text("< 返回").onClick(() => router.back()).fontSize(18).fontColor(Color.White).margin({ left: 15 });
        Text("编辑个人信息").fontSize(20).fontWeight(FontWeight.Bold).fontColor(Color.White).margin({ left: 20 });
        Blank();
      }
      .width("100%").height(56).backgroundColor("#f6dd84").alignItems(VerticalAlign.Center);

      Scroll() {
        Column() {
          // --- 1. 头像编辑区 ---
          Text("点击头像更换").fontSize(14).fontColor(Color.Gray).margin({ bottom: 10 })
          Stack({ alignContent: Alignment.BottomEnd }) {
            // 优先显示本地预览图(刚选好的)，其次显示网络图(之前保存的)
            Image(this.avatarLocalPath || this.resolveUrl(this.avatar) || $r('app.media.appLogo'))
              .width(100).height(100).borderRadius(50)
              .objectFit(ImageFit.Cover).backgroundColor('#E0E0E0')

            // 小相机图标
            Image($r('app.media.appLogo'))
              .width(26).height(26).borderRadius(13)
              .backgroundColor(Color.White).margin({ right: 5, bottom: 5 })
          }
          .onClick(() => this.selectAndUploadImage('avatar'))

          if(this.isUploadingAvatar) Text("上传中...").fontSize(12).fontColor(Color.Blue)

          Divider().margin({ top: 20, bottom: 20 })

          // --- 2. 文本输入区 ---
          this.InputItem("姓名", this.name, (v) => this.name = v)
          this.InputItem("邮箱", this.email, (v) => this.email = v)
          this.InputItem("电话", this.telephone, (v) => this.telephone = v)
          this.InputItem("地址", this.location, (v) => this.location = v)

          // 新增：联系方式
          this.InputItem("联系方式 (微信/手机)", this.contact_info, (v) => this.contact_info = v)

          Divider().margin({ top: 10, bottom: 10 })

          // --- 3. 收款码编辑区 ---
          Text("商家收款码").fontSize(16).fontWeight(FontWeight.Bold).width('100%').margin({ bottom: 10 })

          Stack({ alignContent: Alignment.Center }) {
            Image(this.codeLocalPath || this.resolveUrl(this.code))
              .width(150).height(150)
              .objectFit(ImageFit.Contain)
              .backgroundColor('#F0F0F0')
              .borderRadius(8)
              .border({ width: 1, color: '#CCCCCC', style: BorderStyle.Dashed })

            if (!this.codeLocalPath && !this.code) {
              Column() {
                Text('+').fontSize(30).fontColor('#999')
                Text('上传').fontSize(12).fontColor('#999')
              }
            }
          }
          .width(150).height(150)
          .onClick(() => this.selectAndUploadImage('code'))

          if(this.isUploadingCode) Text("收款码上传中...").fontSize(12).fontColor(Color.Blue).margin({top:5})

          // --- 4. 按钮区 ---
          if (this.message) {
            Text(this.message).fontColor(this.message.includes('成功') ? Color.Green : Color.Red).margin({ top: 15 });
          }

          Button(this.isLoading ? "保存中…" : "保存修改")
            .width('90%').height(50)
            .backgroundColor(Color.Blue)
            .margin({ top: 30, bottom: 15 })
            .enabled(!this.isLoading)
            .onClick(() => this.saveChanges());

          Button("重置")
            .width('90%').height(50)
            .backgroundColor('#CCC')
            .fontColor(Color.Black)
            .onClick(() => this.originalUserInfo && this.fillForm(this.originalUserInfo));
        }
        .padding(20)
        .width('100%')
      }
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5");
  }

  @Builder InputItem(label: string, val: string, onChange: (v: string) => void) {
    Column() {
      Text(label).fontSize(14).fontColor('#666').width('100%').margin({ bottom: 5 })
      TextInput({ text: val })
        .height(45)
        .backgroundColor(Color.White)
        .borderRadius(8)
        .onChange(onChange)
    }
    .margin({ bottom: 15 })
  }
}

export default EditProfilePage;