import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 【修改】：使用 promptAction 替代 prompt
import http from '@ohos.net.http';
import { Post, PostRequest } from '../model/Post';


class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
}

@Entry
@Component
struct EditPage {

  private readonly BASE_IP: string = "http://10.54.52.62:8080";
  private readonly PRODUCTS_URL: string = `${this.BASE_IP}/api/products`;
  // -----------------------
  // 1. 状态和数据存储 (表单绑定)
  // -----------------------
  // 路由参数存储
  @State postId: string = '';
  @State userId: number = 0;
  @State title: string = '';
  @State price: string = '';
  @State description: string = '';
  @State detail: string = '';
  @State coverUrl: string = '';

  @State isSaving: boolean = false;
  @State token: string = AppStorage.Get<string>('token') || '';

  // -----------------------
  // 2. 生命周期：接收路由参数并初始化表单
  // -----------------------
  onPageShow() {
    this.token = AppStorage.Get<string>('token') || '';
    let params = router.getParams();

    interface EditRouteParams {
      postId: string;
      initialPostData: Post;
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
        promptAction.showToast({ message: '数据加载失败，请重试' });
        router.back();
      }
    }
  }

  // -----------------------
  // 3. 业务逻辑：保存修改
  // -----------------------
  async handleSave() {
    if (!this.title || !this.price || this.userId === 0) {
      promptAction.showToast({ message: '标题、价格和用户ID为必填项' });
      return;
    }
    if (!this.token) {
      promptAction.showToast({ message: '请先登录' });
      return;
    }
    if (this.isSaving) return;
    this.isSaving = true;

    const updatedPrice = parseFloat(this.price);
    if (isNaN(updatedPrice) || updatedPrice < 0) {
      promptAction.showToast({ message: '价格输入不合法' });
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

    let httpRequest = http.createHttp();

    try {
      const res = await httpRequest.request(this.PRODUCTS_URL, {
        method: http.RequestMethod.PUT, // PUT 方法
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        extraData: postRequest,
        expectDataType: http.HttpDataType.STRING,
      });
      httpRequest.destroy();

      if (res.responseCode === 200) {
        const response = JSON.parse(res.result.toString()) as ServerResponse<string>;

        if (response.code === 200 || response.code === "200") {
          promptAction.showToast({ message: '商品信息更新成功！' });
          router.back();
        } else {
          promptAction.showToast({ message: response.msg || '更新失败，请检查数据' });
        }
      } else {
        promptAction.showToast({ message: `服务器错误: ${res.responseCode}` });
      }

    } catch (e) {
      httpRequest.destroy();
      promptAction.showToast({ message: '网络请求异常，更新失败' });
    } finally {
      this.isSaving = false;
    }
  }

  async handleDelete() {
    if (!this.postId || !this.token) {
      promptAction.showToast({ message: '数据或登录状态缺失，无法删除。' });
      return;
    }

    // 1. 弹出确认对话框
    const confirmed = await new Promise<boolean>(resolve => {
      promptAction.showDialog({
        title: '确认删除',
        message: `您确定要删除帖子 "${this.title}" 吗？该操作不可撤销。`,
        buttons: [
          { text: '取消', color: '#666666' },
          { text: '确定', color: '#FF0000' }
        ]
      })
        .then(result => {
          resolve(result.index === 1);
        })
        .catch(() => resolve(false));
    });

    if (!confirmed) {
      return;
    }

    // 2. 执行删除
    this.isSaving = true;

    let httpRequest = http.createHttp();
    const url = `${this.PRODUCTS_URL}/${this.postId}`; // DELETE /api/products/{id}

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.DELETE, // DELETE 方法
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING,
      });
      httpRequest.destroy();

      if (res.responseCode === 200) {
        // 成功处理（不严格检查返回体结构，只依赖 HTTP 200）
        promptAction.showToast({ message: '商品删除成功！' });
        router.back(); // 返回到 MyPostsPage
      } else {
        let msg = `删除失败：服务器错误 ${res.responseCode}`;
        try {
          const response = JSON.parse(res.result.toString()) as ServerResponse<string>;
          if (response.code != 200) {
            msg = response.msg || `删除失败，错误码: ${response.code}`;
          }
        } catch (e) {
          // JSON 解析失败，使用默认 HTTP 错误信息
        }
        promptAction.showToast({ message: msg });
      }

    } catch (e) {
      httpRequest.destroy();
      promptAction.showToast({ message: '网络请求异常，删除失败' });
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

        // 【新增】：删除按钮
        Button('删除')
          .height(36).width(60)
          .backgroundColor(Color.Red)
          .fontColor(Color.White)
          .enabled(!this.isSaving)
          .margin({ right: 10 })
          .onClick(() => this.handleDelete())

        // 保存按钮
        Button(this.isSaving ? '保存中...' : '保存')
          .height(36).width(60)
          .backgroundColor('#f8de75')
          .fontColor(Color.Black)
          .enabled(!this.isSaving)
          .onClick(() => this.handleSave())
      }
      .width('100%').height(56).padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center).backgroundColor(Color.White)

      // 表单区域
      Scroll() {
        Column() {
          // ... (所有表单输入项：标题、价格、封面 URL、描述、详细信息) ...

          Column() {
            Text('标题').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextInput({ placeholder: '请输入商品标题', text: this.title })
              .type(InputType.Normal).backgroundColor(Color.White).fontSize(16).padding(10)
              .borderRadius(8).margin({ bottom: 20 })
              .onChange((value: string) => { this.title = value; })
          }.width('100%')

          Column() {
            Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextInput({ placeholder: '请输入商品价格', text: this.price })
              .type(InputType.Number).backgroundColor(Color.White).fontSize(16).padding(10)
              .borderRadius(8).margin({ bottom: 20 })
              .onChange((value: string) => { this.price = value; })
          }.width('100%')

          Column() {
            Text('封面 URL').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextInput({ placeholder: '请输入商品封面图片链接', text: this.coverUrl })
              .type(InputType.Normal).backgroundColor(Color.White).fontSize(16).padding(10)
              .borderRadius(8).margin({ bottom: 20 })
              .onChange((value: string) => { this.coverUrl = value; })
          }.width('100%')

          Column() {
            Text('描述').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextArea({ placeholder: '请输入商品描述', text: this.description })
              .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
              .height(100).margin({ bottom: 20 })
              .onChange((value: string) => { this.description = value; })
          }.width('100%')

          Column() {
            Text('详细信息').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
            TextArea({ placeholder: '请输入商品详细说明', text: this.detail })
              .backgroundColor(Color.White).fontSize(16).padding(10).borderRadius(8)
              .height(100).margin({ bottom: 20 })
              .onChange((value: string) => { this.detail = value; })
          }.width('100%')

          Blank().height(30);

        }
        .width('100%').padding(15)
        .alignItems(HorizontalAlign.Start)
      }
      .layoutWeight(1)
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}