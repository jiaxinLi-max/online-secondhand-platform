

import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 统一使用 promptAction
import http from '@ohos.net.http'; // 引入 http 模块

import { UserInfo } from '../model/User'; // 假设您有这个模型
import { Post, PostRequest }from '../model/Post' // 假设您有这些模型
import { Binding } from '@kit.ArkUI';

import { photoAccessHelper } from '@kit.MediaLibraryKit';
import fs from '@ohos.file.fs';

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

  // 【新增】基地址和 API 路径
  private readonly BASE_IP = "http://10.54.52.62:8080";
  private readonly USER_DETAIL_URL = `${this.BASE_IP}/api/accounts`;// 假设这个接口需要 username
  private readonly CREATE_POST_URL: string = `${this.BASE_IP}/api/products`;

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
            console.info('[User Detail Check] User ID successfully retrieved and set.');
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
          router.back();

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
      // ① 创建图片选择器
      const picker = new photoAccessHelper.PhotoViewPicker();

      // ② 配置选项：【关键】maxSelectNumber 设置为 1
      const options: photoAccessHelper.PhotoSelectOptions = {
        MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
        maxSelectNumber: 1
      };

      // ③ 选择图片
      const result = await picker.select(options);

      if (!result || result.photoUris.length === 0) {
        this.uploadMessage = "未选择图片";
        this.isUploading = false;
        return;
      }

      const uri = result.photoUris[0];

      // ④ 读取文件为字节数组 (参照 RegisterPage 逻辑)
      const fileName = `post_image_${Date.now()}.jpg`;

      let file: fs.File | null = null;
      let uploadResultUrl = ''; // 存储后端返回的 URL

      try {
        file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
        const stat = fs.statSync(uri);
        const buffer = new ArrayBuffer(stat.size);
        fs.readSync(file.fd, buffer);
        fs.closeSync(file);
        file = null;

        // ⑤ 上传到你的后端
        // 【注意】请确保这个 URL 是有效的图片上传接口
        const uploadUrl = "http://10.54.48.171:8080/api/images";
        const httpRequest = http.createHttp();

        const uploadRes = await httpRequest.request(uploadUrl, {
          method: http.RequestMethod.POST,
          header: {
            "Content-Type": "application/octet-stream",
            "file-name": fileName
          },
          extraData: buffer,
          expectDataType: http.HttpDataType.STRING
        });

        httpRequest.destroy();

        // ⑥ 处理后端返回 URL
        if (uploadRes.responseCode === 200) {
          const uploadResult = JSON.parse(uploadRes.result.toString()) as UploadServerResponse;

          if (uploadResult.code == 200 || uploadResult.code == "200") {

            // 确保 data 存在且非空
            if (uploadResult.data) {
              // 【关键修改】使用非空断言 '!' 消除 null 的可能性
              uploadResultUrl = uploadResult.data!;
            } else {
              throw new Error(`图片上传失败: ${uploadResult.msg || '数据为空'}`);
            }
          } else {
            throw new Error(`图片上传失败: ${uploadResult.msg || '未知错误'}`);
          }
        } else {
          throw new Error(`图片服务器响应错误: ${uploadRes.responseCode}`);
        }
      } catch(ioError) {
        if (file) {
          fs.closeSync(file);
        }
        const wrappedError = new Error(`文件操作或上传失败: ${ioError}`);

        // 【关键修改点 2】: 抛出标准的 Error 对象
        throw wrappedError;
      }

      // ⑦ 更新状态
      this.coverUrl = uploadResultUrl;
      this.uploadMessage = `图片上传成功！`;
      promptAction.showToast({ message: this.uploadMessage });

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
