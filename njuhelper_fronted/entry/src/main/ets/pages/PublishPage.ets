// // 📁 pages/PublishPage.ets
//
// import router from '@ohos.router';
// import prompt from '@ohos.prompt';
// import { PostApi} from '../api/PostApi';
// import { UserApi } from '../api/UserApi'; // 引入 UserApi
// import { ApiResponse } from '../model/Response';
// import { UserInfo } from '../model/User'; // 引入您的 UserInfo 模型
// import { Post, PostRequest }from '../model/Post'
// import { Binding } from '@kit.ArkUI';
//
// @Entry
// @Component
// struct PublishPage {
//   // -----------------------
//   // 1. 状态和数据存储
//   // -----------------------
//
//   // 存储从 API 获取的真实用户ID
//   @State currentUserId: number | null = null;
//   @State currentUsername: string = '';
//   //
//   // @State currentUserId: number | null = 1;
//   // @State currentUsername: string = 'debug_user';
//
//   // 表单输入绑定
//   @State title: string = '';
//   @State price: string = '';
//   @State description: string = '';
//   @State detail: string = '';
//   @State coverUrl: string = '';
//
//   // 页面状态
//   @State isLoadingUser: boolean = true;
//   @State isPublishing: boolean = false;
//
//   // @State isLoadingUser: boolean = false;
//   // @State isPublishing: boolean = false;
//
//   // -----------------------
//   // 2. 生命周期：获取用户ID
//   // -----------------------
//   onPageShow() {
//     // 假设您在登录成功后，将用户名存储到了 AppStorage['current_username']
//     const storedUsername = AppStorage.Get<string>('currentUsername');
//
//     if (storedUsername) {
//       this.currentUsername = storedUsername;
//       this.fetchUserId(storedUsername);
//     } else {
//       prompt.showToast({ message: '请先登录才能发布商品！' });
//       router.pushUrl({ url: 'pages/LoginPage' });
//       this.isLoadingUser = false;
//     }
//   }
//
//   /**
//    * 通过用户名调用 UserApi 获取用户的真实 ID
//    */
//   async fetchUserId(username: string) {
//     this.isLoadingUser = true;
//     try {
//       // 调用您提供的获取用户详情接口
//       const response: ApiResponse<UserInfo> = await UserApi.getUserDetail(username);
//
//       if (response.code === "200" && response.data && response.data.id) {
//         this.currentUserId = response.data.id;
//         // 成功，保持状态
//       } else {
//         // API 返回失败（例如用户不存在，Token过期）
//         prompt.showToast({ message: response.msg || '获取用户ID失败，请重新登录' });
//         // 清除凭证并跳转
//         AppStorage.Delete('currentUsername');
//         // 可选：AppStorage.Delete('token');
//         router.replaceUrl({ url: 'pages/LoginPage' }); // 使用 replaceUrl 避免回退
//       }
//     } catch (e) {
//       console.error('获取用户ID API异常:', String(e));
//       prompt.showToast({ message: '网络异常，无法验证用户信息' });
//       // 网络异常，清除状态并跳转
//       AppStorage.Delete('currentUsername');
//       router.replaceUrl({ url: 'pages/LoginPage' });
//     } finally {
//       this.isLoadingUser = false;
//     }
//   }
//
//   // -----------------------
//   // 3. 业务逻辑：发布新商品
//   // -----------------------
//   async handlePublish() {
//     if (this.currentUserId === null || this.isLoadingUser) {
//       prompt.showToast({ message: '用户信息未加载，请稍候或重新登录' });
//       return;
//     }
//
//     if (this.isPublishing) return;
//     this.isPublishing = true;
//     const publishedPrice = parseFloat(this.price);
//
//     // 构造请求体 (PostRequest)
//     const postRequest: PostRequest = {
//       userId: this.currentUserId, // 使用从 API 获取的真实 ID
//       title: this.title,
//       price: publishedPrice,
//       description: this.description,
//       detail: this.detail,
//       cover: this.coverUrl ? [this.coverUrl] : []
//     };
//
//     try {
//       const response: ApiResponse<Post> = await PostApi.createProduct(postRequest);
//
//       if (response.code === "200" && response.data) {
//         prompt.showToast({ message: '商品发布成功！' });
//         router.back();
//       } else {
//         prompt.showToast({ message: response.msg || '发布失败，请检查网络或数据' });
//       }
//     } catch (e) {
//       prompt.showToast({ message: '网络请求异常，发布失败' });
//       console.error('Publish Product Error:', String(e));
//     } finally {
//       this.isPublishing = false;
//     }
//   }
//
//   // -----------------------
//   // 4. UI 结构 (增加加载提示)
//   // -----------------------
//   build() {
//     Column() {
//       // 导航栏 (保持不变)
//       Row() {
//         Image($r('app.media.ic_back'))
//           .width(24).height(24).margin({ right: 10 })
//           .onClick(() => router.back())
//         Text('发布新商品')
//           .fontSize(20).fontWeight(FontWeight.Bold).layoutWeight(1)
//
//         Button(this.isPublishing ? '发布中...' : '立即发布')
//         // 禁用发布按钮直到用户ID加载完成
//           .enabled(!this.isPublishing && !this.isLoadingUser && this.currentUserId !== null)
//           .height(36).backgroundColor('#f8de75').fontColor(Color.Black)
//           .onClick(() => this.handlePublish())
//       }
//       .width('100%').height(56).padding({ left: 15, right: 15 })
//       .alignItems(VerticalAlign.Center).backgroundColor(Color.White)
//
//       // 表单区域
//       if (this.isLoadingUser) {
//         Column() {
//           Text('正在验证用户信息，请稍候...').fontSize(16).fontColor(Color.Gray)
//         }
//         .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
//       } else if (this.currentUserId === null) {
//         Column() {
//           Text('无法获取用户权限，请重新登录。').fontSize(16).fontColor(Color.Red)
//           Button('去登录').margin({ top: 20 })
//           // .onClick(() => router.pushUrl({ url: 'pages/LoginPage' }))
//         }
//         .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
//       } else {
//         // 替换 Scroll() 内部的整个 Column() 结构
//
//         Scroll() {
//           Column() {
//             // ----------------------------------------------------
//             // 1. 商品名称
//             // ----------------------------------------------------
//             Column() {
//               Text('商品名称').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
//               TextInput({ placeholder: '请输入商品名称 (必填)', text: this.title }) // 【修正 1】: 文本显示使用 this.title
//                 .type(InputType.Normal)
//                 .backgroundColor(Color.White)
//                 .fontSize(16)
//                 .padding(10)
//                 .borderRadius(8)
//                 .margin({ bottom: 20 })
//                 .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
//                   this.title = value;
//                 })
//             }
//             .width('100%')
//
//             // ----------------------------------------------------
//             // 2. 价格
//             // ----------------------------------------------------
//             Column() {
//               Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
//               TextInput({ placeholder: '请输入商品价格 (必填)', text: this.price }) // 【修正 1】: 文本显示使用 this.price
//                 .type(InputType.Number)
//                 .backgroundColor(Color.White)
//                 .fontSize(16)
//                 .padding(10)
//                 .borderRadius(8)
//                 .margin({ bottom: 20 })
//                 .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
//                   this.price = value;
//                 })
//             }
//             .width('100%')
//
//             // ----------------------------------------------------
//             // 3. 封面 URL
//             // ----------------------------------------------------
//             Column() {
//               Text('封面 URL').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
//               TextInput({ placeholder: '请输入商品封面图片链接', text: this.coverUrl }) // 【修正 1】: 文本显示使用 this.coverUrl
//                 .type(InputType.Normal)
//                 .backgroundColor(Color.White)
//                 .fontSize(16)
//                 .padding(10)
//                 .borderRadius(8)
//                 .margin({ bottom: 20 })
//                 .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
//                   this.coverUrl = value;
//                 })
//             }
//             .width('100%')
//
//             // ----------------------------------------------------
//             // 4. 描述 (TextAreaItem)
//             // ----------------------------------------------------
//             Column() {
//               Text('描述').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
//               TextArea({ placeholder: '请输入商品描述', text: this.description }) // 【修正 1】: 文本显示使用 this.description
//                 .backgroundColor(Color.White)
//                 .fontSize(16)
//                 .padding(10)
//                 .borderRadius(8)
//                 .height(100)
//                 .margin({ bottom: 20 })
//                 .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
//                   this.description = value;
//                 })
//             }
//             .width('100%')
//
//             // ----------------------------------------------------
//             // 5. 详细信息 (TextAreaItem)
//             // ----------------------------------------------------
//             Column() {
//               Text('详细信息').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
//               TextArea({ placeholder: '请输入商品详细说明', text: this.detail }) // 【修正 1】: 文本显示使用 this.detail
//                 .backgroundColor(Color.White)
//                 .fontSize(16)
//                 .padding(10)
//                 .borderRadius(8)
//                 .height(100)
//                 .margin({ bottom: 20 })
//                 .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
//                   this.detail = value;
//                 })
//             }
//             .width('100%')
//
//             // 确保底部有足够空间
//             Blank().height(30);
//           }
//           .width('100%').padding(15)
//           .alignItems(HorizontalAlign.Start)
//         }
//         .layoutWeight(1)
//       }
//     }
//     .width('100%').height('100%').backgroundColor('#F5F5F5')
//   }
// }



import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 统一使用 promptAction
import http from '@ohos.net.http'; // 引入 http 模块

import { UserInfo } from '../model/User'; // 假设您有这个模型
import { Post, PostRequest }from '../model/Post' // 假设您有这些模型
import { Binding } from '@kit.ArkUI';

import picker from '@ohos.file.picker';
import fs from '@ohos.file.fs';
import util from '@ohos.util';

import { BASE_URL, UPLOAD_URL } from '../config';
// ----------------------------------------------------------------------
// 【新增】定义后端返回结构 (保持和登录页一致的兼容性)
// ----------------------------------------------------------------------
class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  // 泛型 T 用于接收具体的业务数据结构 (例如 UserInfo 或 Post)
  data: T | null = null;
  success: boolean = false;
}

interface UploadResponseData {
  // 假设后端成功返回的图片 URL 是一个字符串
  url: string;
  // 如果后端直接返回 URL 字符串而不是对象，则直接使用 string
}

class UploadServerResponse {
  code: string | number = "";
  msg: string | null = null;
  // 【关键】data 字段现在是 UploadResponseData 类型或 string 类型 (取决于后端实际返回)
  data: string | null = null;
  success: boolean = false;
}


// ----------------------------------------------------------------------
// 【保留】您模型文件中的接口定义
// ----------------------------------------------------------------------
// import { ApiResponse } from '../model/Response'; // 移除，用 ServerResponse 代替


@Entry
@Component
struct PublishPage {
  // -----------------------
  // 1. 状态和数据存储
  // -----------------------

  @State currentUserId: number | null = null;
  @State currentUsername: string = '';

  @State token: string = '';
  @State message: string = '';

  // 表单输入绑定
  @State title: string = '';
  @State price: string = '';
  @State description: string = '';
  @State detail: string = '';
  @State coverUrl: string = '';

  // 页面状态
  @State isLoadingUser: boolean = true;
  @State isPublishing: boolean = false;

  // 【新增】图片选择和上传的状态
  @State isUploading: boolean = false;
  @State uploadMessage: string = '';

  // 【修改】使用统一配置，移除硬编码的 localhost
  private readonly USER_DETAIL_URL = `${BASE_URL}/accounts`;// 假设这个接口需要 username
  private readonly CREATE_POST_URL: string = `${BASE_URL}/products`;

  // -----------------------
  // 2. 生命周期：获取用户ID
  // -----------------------
  onPageShow() {
    const storedUsername = AppStorage.Get<string>('currentUsername');
    const storedToken = AppStorage.Get<string>('token'); // 【新增】获取 Token

    if (storedUsername && storedToken) { // 【修改】检查 Token
      this.currentUsername = storedUsername;
      this.token = storedToken; // 【新增】赋值 Token
      this.fetchUserId(storedUsername);
    } else {
      promptAction.showToast({ message: '请先登录才能发布商品！' });
      router.pushUrl({ url: 'pages/LoginPage' });
      this.isLoadingUser = false;
    }
  }

  /**
   * 【修改】通过用户名直接使用 http.request 获取用户的真实 ID
   */
  async fetchUserId(username: string) {
    this.isLoadingUser = true;
    let httpRequest = http.createHttp();

    try {
      // 假设获取用户详情的接口是 GET /api/accounts/detail?username=xxx
      // 或者 GET /api/accounts/detail/username (作为路径参数)
      // 这里使用路径参数的方式，请根据实际接口调整
      const url = `${this.USER_DETAIL_URL}/${username}`;
      const token = AppStorage.Get<string>('token') || '';

      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        // ... 其他参数
      });

      if (res.responseCode === 200) {
        // 解析结果
        let result = JSON.parse(res.result.toString()) as ServerResponse<UserInfo>;

        if (result.code == 200 || result.code == "200") {
          // 成功获取到包含 id 的用户信息
          if (result.data && result.data.id) {
            this.currentUserId = result.data.id;
          } else {
            // 虽然状态码200，但数据格式不对，按失败处理
            promptAction.showToast({ message: '用户数据缺失，请重新登录' });
            AppStorage.Delete('currentUsername');
            router.replaceUrl({ url: 'pages/LoginPage' });
          }
        } else {
          // API 返回失败（例如 Token 过期，业务逻辑失败）
          promptAction.showToast({ message: result.msg ?? '获取用户ID失败，请重新登录' });
          AppStorage.Delete('currentUsername');
          router.replaceUrl({ url: 'pages/LoginPage' });
        }
      } else {
        // HTTP 状态码非 200
        promptAction.showToast({ message: `服务器连接成功但返回状态码: ${res.responseCode}` });
        AppStorage.Delete('currentUsername');
        router.replaceUrl({ url: 'pages/LoginPage' });
      }

    } catch (e) {
      console.error('获取用户ID API异常:', JSON.stringify(e));
      promptAction.showToast({ message: '网络请求超时或失败，请检查网络和IP' });
      // 网络异常，清除状态并跳转
      AppStorage.Delete('currentUsername');
      router.replaceUrl({ url: 'pages/LoginPage' });
    } finally {
      this.isLoadingUser = false;
      httpRequest.destroy();
    }
  }

  // -----------------------
  // 3. 业务逻辑：发布新商品
  // -----------------------
  async handlePublish() {
    if (this.currentUserId === null || this.isLoadingUser) {
      promptAction.showToast({ message: '用户信息未加载，请稍候或重新登录' });
      return;
    }

    if (this.isPublishing) return;
    this.isPublishing = true;
    let httpRequest = http.createHttp();

    try {
      const publishedPrice = parseFloat(this.price);

      // 构造请求体 (PostRequest)
      const postRequest: PostRequest = {
        userId: this.currentUserId,
        title: this.title,
        price: publishedPrice,
        description: this.description,
        detail: this.detail,
        // 【修改】使用 coverUrl 字符串，并将其包裹在数组中
        cover: this.coverUrl ? [this.coverUrl] : []
      };

      const token = this.token; // 使用状态中的 token

      const res = await httpRequest.request(
        this.CREATE_POST_URL,
        {
          method: http.RequestMethod.POST,
          header: {
            'Content-Type': 'application/json; charset=UTF-8',
            // 【注意】这里必须与 ProfilePage 一致：使用 'token' 键名
            'token': token
          },
          extraData: JSON.stringify(postRequest),
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 5000,
          readTimeout: 5000,
        }
      );
      if (res.responseCode === 200) {
        // 【修改点】：使用泛型 ServerResponse<number> 进行类型断言
        // 假设成功时 data 包含新创建的商品 ID (number)
        type PublishResult = ServerResponse<number>;
        const result = JSON.parse(res.result.toString()) as PublishResult;

        console.info("发布结果:", JSON.stringify(result));

        // 检查后端自定义的状态码
        if (result.code == 200 || result.code == "200") {
          // ✅ 成功创建
          promptAction.showToast({ message: '商品发布成功！', duration: 3000 });

          // 如果需要新商品的ID
          if (result.data) {
            console.info(`新商品的ID是: ${result.data}`);
          }

          // 跳转回首页
          router.replaceUrl({ url: 'pages/IndexPage' });

        } else {
          // ❌ 业务逻辑失败
          this.message = result.msg ?? '发布失败，请检查数据。';
          promptAction.showToast({ message: this.message });
        }
      } else {
        // ❌ 服务器或 HTTP 协议错误
        this.message = `发布请求失败：服务器错误 ${res.responseCode}`;
        promptAction.showToast({ message: this.message });
      }

    } catch (e) {
      promptAction.showToast({ message: '网络请求超时或失败，发布失败' });
      console.error('Publish Product Error:', JSON.stringify(e));
    } finally {
      this.isPublishing = false;
      httpRequest.destroy();
    }
  }

  async pickAndUploadImage() {
    this.isUploading = true;
    this.uploadMessage = '正在选择和上传图片...';

    // 清空旧的 URL
    this.coverUrl = '';

    try {
      // ① 打开文件选择器 (仿照 RegisterPage.ets)
      const documentPicker = new picker.DocumentViewPicker();
      const options = new picker.DocumentSelectOptions();
      options.maxSelectNumber = 1;
      const result = await documentPicker.select(options);

      if (!result || result.length === 0) {
        this.uploadMessage = "未选择图片";
        this.isUploading = false;
        return;
      }

      const sourceUri = result[0];

      // ② 将文件复制到沙箱 Cache 目录 (标准操作，确保有读取权限)
      const context = getContext(this);
      const cacheDir = context.cacheDir;
      const timeStr = new Date().getTime();
      const fileName = `post_image_${timeStr}.jpg`;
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

      // ③ 读取文件所有内容到内存
      const fileStat = fs.statSync(targetPath);
      const fileContent = new ArrayBuffer(fileStat.size);
      const fileToRead = fs.openSync(targetPath, fs.OpenMode.READ_ONLY);
      fs.readSync(fileToRead.fd, fileContent);
      fs.closeSync(fileToRead);

      // ④ 手动构造 Multipart/form-data 数据包 (仿照 RegisterPage.ets)
      const boundary = '----WebKitFormBoundary' + timeStr;

      // 构造"头部"字符串
      let headerStr = `--${boundary}\r\n`;
      headerStr += `Content-Disposition: form-data; name="file"; filename="${fileName}"\r\n`;
      headerStr += `Content-Type: image/jpeg\r\n`;
      headerStr += `\r\n`; // 头部和正文之间必须有个空行

      // 构造"尾部"字符串
      let footerStr = `\r\n--${boundary}--`;

      // 编码字符串为字节数组
      let textEncoder = new util.TextEncoder();
      let headerBytes = textEncoder.encodeInto(headerStr);
      let footerBytes = textEncoder.encodeInto(footerStr);
      let fileBytes = new Uint8Array(fileContent);

      // 拼接完整数据包 (头 + 文件内容 + 尾)
      let totalSize = headerBytes.length + fileBytes.length + footerBytes.length;
      let fullPayload = new Uint8Array(totalSize);

      fullPayload.set(headerBytes, 0);
      fullPayload.set(fileBytes, headerBytes.length);
      fullPayload.set(footerBytes, headerBytes.length + fileBytes.length);

      // ⑤ 发送请求
      const uploadUrl = UPLOAD_URL; // 使用统一配置
      const httpRequest = http.createHttp();

      try {
        const uploadRes = await httpRequest.request(uploadUrl, {
          method: http.RequestMethod.POST,
          header: {
            "Content-Type": `multipart/form-data; boundary=${boundary}`,
          },
          extraData: fullPayload.buffer,
          connectTimeout: 10000
        });

        httpRequest.destroy();

        // ⑥ 处理后端返回 URL
        if (uploadRes.responseCode === 200) {
          const uploadResult = JSON.parse(uploadRes.result.toString()) as UploadServerResponse;

          if (uploadResult.code == 200 || uploadResult.code == "200") {
            // 确保 data 存在且非空
            if (uploadResult.data) {
              this.coverUrl = uploadResult.data;
              this.uploadMessage = `图片上传成功！`;
              promptAction.showToast({ message: this.uploadMessage });
            } else {
              throw new Error(`图片上传失败: ${uploadResult.msg || '数据为空'}`);
            }
          } else {
            throw new Error(`图片上传失败: ${uploadResult.msg || '未知错误'}`);
          }
        } else {
          throw new Error(`图片服务器响应错误: ${uploadRes.responseCode}`);
        }
      } catch(uploadError) {
        httpRequest.destroy();
        throw new Error(`上传请求失败: ${uploadError}`);
      }

    } catch (e) {
      console.error("图片上传总异常:", e);
      this.uploadMessage = "图片上传失败，请重试";
      promptAction.showToast({ message: this.uploadMessage });
    } finally {
      this.isUploading = false;
    }
  }

  // -----------------------
  // 4. UI 结构 (保持不变)
  // -----------------------
  build() {
    Column() {
      // 导航栏 (保持不变)
      Row() {
        Image($r('app.media.ic_back'))
          .width(24).height(24).margin({ right: 10 })
          .onClick(() => router.back())
        Text('发布新商品')
          .fontSize(20).fontWeight(FontWeight.Bold).layoutWeight(1)

        Button(this.isPublishing ? '发布中...' : '立即发布')
        // 禁用发布按钮直到用户ID加载完成
          .enabled(!this.isPublishing && !this.isLoadingUser && this.currentUserId !== null)
          .height(36).backgroundColor('#f8de75').fontColor(Color.Black)
          .onClick(() => this.handlePublish())
      }
      .width('100%').height(56).padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center).backgroundColor(Color.White)

      // 表单区域
      if (this.isLoadingUser) {
        Column() {
          Text('正在验证用户信息，请稍候...').fontSize(16).fontColor(Color.Gray)
        }
        .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
      } else if (this.currentUserId === null) {
        Column() {
          Text('无法获取用户权限，请重新登录。').fontSize(16).fontColor(Color.Red)
          Button('去登录').margin({ top: 20 })
          // .onClick(() => router.pushUrl({ url: 'pages/LoginPage' }))
        }
        .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
      } else {
        // 替换 Scroll() 内部的整个 Column() 结构

        Scroll() {
          Column() {
            // ----------------------------------------------------
            // 1. 商品名称 (title)
            // ----------------------------------------------------
            Column() {
              Text('商品名称').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品名称 (必填)', text: this.title })
                .type(InputType.Normal)
                .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
                .margin({ bottom: 20 })
                .onChange((value: string) => {
                  this.title = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 2. 价格 (price)
            // ----------------------------------------------------
            Column() {
              Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品价格 (必填)', text: this.price })
                .type(InputType.Number) // 注意：这里使用了数字输入类型
                .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
                .margin({ bottom: 20 })
                .onChange((value: string) => {
                  this.price = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 3. 封面 URL (coverUrl)
            // ----------------------------------------------------
            Column() {
              Text('商品封面图片').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })

              Button(this.isUploading ? '上传中...' : '选择并上传封面')
                .width('100%').height(50)
                .enabled(!this.isUploading) // 上传中禁用按钮
                .backgroundColor(this.isUploading ? Color.Gray : Color.Orange)
                .borderRadius(8)
                .onClick(() => { this.pickAndUploadImage(); })

              // 展示已上传图片
              if (this.coverUrl) {
                Row() {
                  Image(this.coverUrl)
                    .width(80).height(80).objectFit(ImageFit.Cover)
                    .borderRadius(8).margin({ right: 10 })
                  Text('封面图片上传成功').fontColor(Color.Green).fontSize(16)
                }
                .width('100%').margin({ top: 10, bottom: 20 })
              } else if (this.uploadMessage && !this.isUploading) {
                Text(this.uploadMessage).fontColor(Color.Red).margin({ top: 10 })
              }
            }
            .width('100%').margin({ bottom: 20 })

            // ----------------------------------------------------
            // 4. 描述 (description)
            // ----------------------------------------------------
            Column() {
              Text('描述').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextArea({ placeholder: '请输入商品描述', text: this.description })
                .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
                .height(100)
                .margin({ bottom: 20 })
                .onChange((value: string) => {
                  this.description = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 5. 详细信息 (detail)
            // ----------------------------------------------------
            Column() {
              Text('详细信息').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextArea({ placeholder: '请输入商品详细说明', text: this.detail })
                .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
                .height(100)
                .margin({ bottom: 20 })
                .onChange((value: string) => {
                  this.detail = value;
                })
            }
            .width('100%')

            // 确保底部有足够空间
            Blank().height(30);
          }
          .width('100%').padding(15)
          .alignItems(HorizontalAlign.Start)
        }
        .layoutWeight(1)
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}
