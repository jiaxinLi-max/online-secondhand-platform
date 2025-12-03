// 📁 pages/PublishPage.ets

import router from '@ohos.router';
import prompt from '@ohos.prompt';
import { PostApi} from '../api/PostApi';
import { UserApi } from '../api/UserApi'; // 引入 UserApi
import { ApiResponse } from '../model/Response';
import { UserInfo } from '../model/User'; // 引入您的 UserInfo 模型
import { Post, PostRequest }from '../model/Post'
import { Binding } from '@kit.ArkUI';

@Entry
@Component
struct PublishPage {
  // -----------------------
  // 1. 状态和数据存储
  // -----------------------

  // 存储从 API 获取的真实用户ID
  @State currentUserId: number | null = null;
  @State currentUsername: string = '';
  //
  // @State currentUserId: number | null = 1;
  // @State currentUsername: string = 'debug_user';

  // 表单输入绑定
  @State title: string = '';
  @State price: string = '';
  @State description: string = '';
  @State detail: string = '';
  @State coverUrl: string = '';

  // 页面状态
  @State isLoadingUser: boolean = true;
  @State isPublishing: boolean = false;

  // @State isLoadingUser: boolean = false;
  // @State isPublishing: boolean = false;

  // -----------------------
  // 2. 生命周期：获取用户ID
  // -----------------------
  onPageShow() {
    // 假设您在登录成功后，将用户名存储到了 AppStorage['current_username']
    const storedUsername = AppStorage.Get<string>('currentUsername');

    if (storedUsername) {
      this.currentUsername = storedUsername;
      this.fetchUserId(storedUsername);
    } else {
      prompt.showToast({ message: '请先登录才能发布商品！' });
      router.pushUrl({ url: 'pages/LoginPage' });
      this.isLoadingUser = false;
    }
  }

  /**
   * 通过用户名调用 UserApi 获取用户的真实 ID
   */
  async fetchUserId(username: string) {
    this.isLoadingUser = true;
    try {
      // 调用您提供的获取用户详情接口
      const response: ApiResponse<UserInfo> = await UserApi.getUserDetail(username);

      if (response.code === "200" && response.data && response.data.id) {
        this.currentUserId = response.data.id;
        // 成功，保持状态
      } else {
        // API 返回失败（例如用户不存在，Token过期）
        prompt.showToast({ message: response.msg || '获取用户ID失败，请重新登录' });
        // 清除凭证并跳转
        AppStorage.Delete('currentUsername');
        // 可选：AppStorage.Delete('token');
        router.replaceUrl({ url: 'pages/LoginPage' }); // 使用 replaceUrl 避免回退
      }
    } catch (e) {
      console.error('获取用户ID API异常:', String(e));
      prompt.showToast({ message: '网络异常，无法验证用户信息' });
      // 网络异常，清除状态并跳转
      AppStorage.Delete('currentUsername');
      router.replaceUrl({ url: 'pages/LoginPage' });
    } finally {
      this.isLoadingUser = false;
    }
  }

  // -----------------------
  // 3. 业务逻辑：发布新商品
  // -----------------------
  async handlePublish() {
    if (this.currentUserId === null || this.isLoadingUser) {
      prompt.showToast({ message: '用户信息未加载，请稍候或重新登录' });
      return;
    }

    if (this.isPublishing) return;
    this.isPublishing = true;
    const publishedPrice = parseFloat(this.price);

    // 构造请求体 (PostRequest)
    const postRequest: PostRequest = {
      userId: this.currentUserId, // 使用从 API 获取的真实 ID
      title: this.title,
      price: publishedPrice,
      description: this.description,
      detail: this.detail,
      cover: this.coverUrl ? [this.coverUrl] : []
    };

    try {
      const response: ApiResponse<Post> = await PostApi.createProduct(postRequest);

      if (response.code === "200" && response.data) {
        prompt.showToast({ message: '商品发布成功！' });
        router.back();
      } else {
        prompt.showToast({ message: response.msg || '发布失败，请检查网络或数据' });
      }
    } catch (e) {
      prompt.showToast({ message: '网络请求异常，发布失败' });
      console.error('Publish Product Error:', String(e));
    } finally {
      this.isPublishing = false;
    }
  }

  // -----------------------
  // 4. UI 结构 (增加加载提示)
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
            // 1. 商品名称
            // ----------------------------------------------------
            Column() {
              Text('商品名称').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品名称 (必填)', text: this.title }) // 【修正 1】: 文本显示使用 this.title
                .type(InputType.Normal)
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .margin({ bottom: 20 })
                .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
                  this.title = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 2. 价格
            // ----------------------------------------------------
            Column() {
              Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品价格 (必填)', text: this.price }) // 【修正 1】: 文本显示使用 this.price
                .type(InputType.Number)
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .margin({ bottom: 20 })
                .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
                  this.price = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 3. 封面 URL
            // ----------------------------------------------------
            Column() {
              Text('封面 URL').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品封面图片链接', text: this.coverUrl }) // 【修正 1】: 文本显示使用 this.coverUrl
                .type(InputType.Normal)
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .margin({ bottom: 20 })
                .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
                  this.coverUrl = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 4. 描述 (TextAreaItem)
            // ----------------------------------------------------
            Column() {
              Text('描述').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextArea({ placeholder: '请输入商品描述', text: this.description }) // 【修正 1】: 文本显示使用 this.description
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .height(100)
                .margin({ bottom: 20 })
                .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
                  this.description = value;
                })
            }
            .width('100%')

            // ----------------------------------------------------
            // 5. 详细信息 (TextAreaItem)
            // ----------------------------------------------------
            Column() {
              Text('详细信息').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextArea({ placeholder: '请输入商品详细说明', text: this.detail }) // 【修正 1】: 文本显示使用 this.detail
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .height(100)
                .margin({ bottom: 20 })
                .onChange((value: string) => { // 【修正 2】: 使用 onChange 手动更新 @State 变量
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


