import router from '@ohos.router';
import prompt from '@ohos.prompt';
// 导入 Post 模型和 PostApi，确保路径正确
import {  PostApi} from '../api/PostApi';
import { ApiResponse } from '../model/Response';
import {Post , PostRequest} from '../model/Post';

@Entry
@Component
struct EditPage {
  // -----------------------
  // 1. 状态和数据存储 (表单绑定)
  // -----------------------
  // 路由参数存储
  @State postId: string = '';
  @State userId: number = 0; // 必须保留 userId 用于 API 调用

  // 表单输入绑定
  @State title: string = '';
  @State price: string = ''; // Input 默认绑定 string，保存时再转 number
  @State description: string = '';
  @State detail: string = '';
  @State coverUrl: string = ''; // 简化处理，只编辑第一张封面图 URL

  // 页面状态
  @State isSaving: boolean = false;

  // -----------------------
  // 2. 生命周期：接收路由参数并初始化表单
  // -----------------------
  onPageShow() {
    let params = router.getParams();

    interface EditRouteParams {
      postId: string;
      initialPostData: Post; // 接收详情页传递过来的帖子完整数据
    }

    if (params) {
      const routeParams = params as EditRouteParams;
      const initialData = routeParams.initialPostData;

      if (initialData && routeParams.postId) {
        this.postId = routeParams.postId;
        this.userId = initialData.userId || 0;

        // 初始化表单字段
        this.title = initialData.title || '';
        this.price = initialData.price ? initialData.price.toFixed(2) : '0.00';
        this.description = initialData.description || '';
        this.detail = initialData.detail || '';
        this.coverUrl = (initialData.cover && initialData.cover.length > 0) ? initialData.cover[0] : '';
      } else {
        prompt.showToast({ message: '数据加载失败，请重试' });
        router.back();
      }
    }
  }

  // -----------------------
  // 3. 业务逻辑：保存修改
  // -----------------------
  async handleSave() {
    // 基础校验
    if (!this.title || !this.price || this.userId === 0) {
      prompt.showToast({ message: '标题和价格为必填项' });
      return;
    }
    if (this.isSaving) return;
    this.isSaving = true;

    // 构造请求体 (PostRequest)
    const updatedPrice = parseFloat(this.price);
    if (isNaN(updatedPrice) || updatedPrice < 0) {
      prompt.showToast({ message: '价格输入不合法' });
      this.isSaving = false;
      return;
    }

    const postRequest: PostRequest = {
      id: this.postId,
      userId: this.userId,
      title: this.title,
      price: updatedPrice,
      description: this.description,
      detail: this.detail,
      cover: this.coverUrl ? [this.coverUrl] : []
    };

    try {
      const response: ApiResponse<string> = await PostApi.updateProduct(postRequest);

      if (response.code === "200") {
        prompt.showToast({ message: '商品信息更新成功！' });
        // 【关键步骤】：返回详情页（或首页），让用户看到更新后的数据
        router.back();
      } else {
        prompt.showToast({ message: response.msg || '更新失败，请检查网络' });
      }
    } catch (e) {
      prompt.showToast({ message: '网络请求异常，更新失败' });
      console.error('Update Product Error:', e);
    } finally {
      this.isSaving = false;
    }
  }

  // -----------------------
  // 4. UI 结构
  // -----------------------
  build() {
    Column() {
      // 导航栏
      Row() {
        Image($r('app.media.ic_back'))
          .width(24).height(24).margin({ right: 10 })
          .onClick(() => router.back())
        Text('编辑商品信息')
          .fontSize(20).fontWeight(FontWeight.Bold).layoutWeight(1)
        Button(this.isSaving ? '保存中...' : '保存')
          .height(36).backgroundColor('#f8de75').fontColor(Color.Black)
          .enabled(!this.isSaving)
          .onClick(() => this.handleSave())
      }
      .width('100%').height(56).padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center).backgroundColor(Color.White)

      // 表单区域
      Scroll() {
        Column() {
          // ----------------------------------------------------
          // 1. 标题 (InputItem 替代)
          // ----------------------------------------------------
          Column() {
            Text('标题').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextInput({ placeholder: '请输入商品标题', text: this.title })
              .type(InputType.Normal)
              .backgroundColor(Color.White)
              .fontSize(16)
              .padding(10)
              .borderRadius(8)
              .margin({ bottom: 20 })
              .onChange((value: string) => {
                this.title = value; // 使用 onChange 手动更新 @State
              })
          }
          .width('100%')

          // ----------------------------------------------------
          // 2. 价格 (InputItem 替代)
          // ----------------------------------------------------
          Column() {
            Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextInput({ placeholder: '请输入商品价格', text: this.price })
              .type(InputType.Number)
              .backgroundColor(Color.White)
              .fontSize(16)
              .padding(10)
              .borderRadius(8)
              .margin({ bottom: 20 })
              .onChange((value: string) => {
                this.price = value; // 使用 onChange 手动更新 @State
              })
          }
          .width('100%')

          // ----------------------------------------------------
          // 3. 封面 URL (InputItem 替代)
          // ----------------------------------------------------
          Column() {
            Text('封面 URL').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            // 注意：这里我们假设封面图逻辑简化为只编辑第一张 URL
            TextInput({ placeholder: '请输入商品封面图片链接', text: this.coverUrl })
              .type(InputType.Normal)
              .backgroundColor(Color.White)
              .fontSize(16)
              .padding(10)
              .borderRadius(8)
              .margin({ bottom: 20 })
              .onChange((value: string) => {
                this.coverUrl = value; // 使用 onChange 手动更新 @State
              })
          }
          .width('100%')

          // ----------------------------------------------------
          // 4. 描述 (TextAreaItem 替代)
          // ----------------------------------------------------
          Column() {
            Text('描述').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextArea({ placeholder: '请输入商品描述', text: this.description })
              .backgroundColor(Color.White)
              .fontSize(16)
              .padding(10)
              .borderRadius(8)
              .height(100)
              .margin({ bottom: 20 })
              .onChange((value: string) => {
                this.description = value; // 使用 onChange 手动更新 @State
              })
          }
          .width('100%')

          // ----------------------------------------------------
          // 5. 详细信息 (TextAreaItem 替代)
          // ----------------------------------------------------
          Column() {
            Text('详细信息').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextArea({ placeholder: '请输入商品详细说明', text: this.detail })
              .backgroundColor(Color.White)
              .fontSize(16)
              .padding(10)
              .borderRadius(8)
              .height(100)
              .margin({ bottom: 20 })
              .onChange((value: string) => {
                this.detail = value; // 使用 onChange 手动更新 @State
              })
          }
          .width('100%')

          // 确保底部有足够空间
          Blank().height(30);

          // 【重要】：如果您的 EditPage 有 Save 按钮，请确保它位于 Scroll 之外或在底部可见。

        }
        .width('100%').padding(15)
        .alignItems(HorizontalAlign.Start)
      }
      .layoutWeight(1)
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}