import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 【修改】：使用 promptAction 替代 prompt
import http from '@ohos.net.http';
import { Post, PostRequest } from '../model/Post';

import { photoAccessHelper } from '@kit.MediaLibraryKit';
import fs from '@ohos.file.fs';

import { BASE_URL, UPLOAD_URL } from '../config';
class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
}

class UploadServerResponse {
  code: string | number = "";
  msg: string | null = null;
  data: string | null = null; // 假设 data 字段直接返回 URL 字符串
  success: boolean = false;
}

@Entry
@Component
struct EditPage {

  private readonly PRODUCTS_URL: string = `${BASE_URL}/products`;
  private readonly UPLOAD_IMAGE_URL: string = UPLOAD_URL;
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

  @State errorMessage: string = '';
  @State isLoadingDetail: boolean = false;

  @State isSaving: boolean = false;
  @State token: string = AppStorage.Get<string>('token') || '';

  @State isUploading: boolean = false;
  @State uploadMessage: string = '';
  // -----------------------
  // 2. 生命周期：接收路由参数并初始化表单
  // -----------------------
  onPageShow() {
    this.token = AppStorage.Get<string>('token') || '';
    let params = router.getParams();

    interface EditRouteParams {
      postId: string;
    }

    if (params) {
      const routeParams = params as EditRouteParams;

      if (routeParams.postId) {
        this.postId = routeParams.postId;
        this.loadPostDetail(this.postId);

      } else {
        this.errorMessage = '无法加载帖子详情，缺少帖子 ID。';
        promptAction.showToast({ message: this.errorMessage });
      }
    }
  }

  // 📁 EditPage.ets (新增方法)

  /**
   * 加载帖子详情并填充表单 (GET /api/products/{id})
   */
  async loadPostDetail(postId: string) {
    this.isLoadingDetail = true;
    this.errorMessage = '';

    if (!this.token) {
      this.errorMessage = '请先登录才能编辑帖子。';
      this.isLoadingDetail = false;
      return;
    }

    let httpRequest = http.createHttp();
    // 使用路径参数：/api/products/{postId}
    const url = `${this.PRODUCTS_URL}/${postId}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING,
      });
      httpRequest.destroy();

      if (res.responseCode === 200) {
        // 假设后端返回的是 ServerResponse<Post>
        const response = JSON.parse(res.result.toString()) as ServerResponse<Post>;

        if (response.code == 200 || response.code == "200" && response.data) {
          const post = response.data!;

          // 成功获取数据，初始化表单
          this.userId = post.userId || 0;
          this.title = post.title || '';
          this.price = post.price ? post.price.toFixed(2) : '0.00';
          this.description = post.description || '';
          this.detail = post.detail || '';
          this.coverUrl = (post.cover && post.cover.length > 0) ? post.cover[0] : '';

          console.info('[EditPage] Post detail loaded successfully.');
        } else {
          // 业务失败
          this.errorMessage = response.msg ?? '加载帖子详情失败';
          promptAction.showToast({ message: this.errorMessage });
        }
      } else {
        // HTTP 错误
        this.errorMessage = `服务器错误: ${res.responseCode}`;
        promptAction.showToast({ message: this.errorMessage });
      }
    } catch (e) {
      httpRequest.destroy();
      this.errorMessage = '网络请求失败或超时。';
      promptAction.showToast({ message: this.errorMessage });
    } finally {
      this.isLoadingDetail = false;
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

      // ④ 读取文件为字节数组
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
        const uploadUrl = this.UPLOAD_IMAGE_URL; // 使用状态中定义的 URL
        const httpRequest = http.createHttp();

        const uploadRes = await httpRequest.request(uploadUrl, {
          method: http.RequestMethod.POST,
          header: {
            "Content-Type": "application/octet-stream",
            "file-name": fileName,
            // 【注意】图片上传接口如果需要 Token，也要在这里添加：
            // 'token': this.token
          },
          extraData: buffer,
          expectDataType: http.HttpDataType.STRING
        });

        httpRequest.destroy();

        // ⑥ 处理后端返回 URL
        if (uploadRes.responseCode === 200) {
          const uploadResult = JSON.parse(uploadRes.result.toString()) as UploadServerResponse;

          if (uploadResult.code == 200 || uploadResult.code == "200") {

            if (uploadResult.data) {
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
          AppStorage.Set('myPostsNeedRefresh', !(AppStorage.Get('myPostsNeedRefresh') as boolean));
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
        AppStorage.Set('myPostsNeedRefresh', !(AppStorage.Get('myPostsNeedRefresh') as boolean));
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
          .height(36)
          .width(60)
          .backgroundColor(Color.Red)
          .fontColor(Color.White)
          .enabled(!this.isSaving)
          .margin({ right: 10 })
          .onClick(() => this.handleDelete())

        // 保存按钮
        Button(this.isSaving ? '保存中...' : '保存')
          .height(36)
          .width(60)
          .backgroundColor('#f8de75')
          .fontColor(Color.Black)
          .enabled(!this.isSaving)
          .onClick(() => this.handleSave())
      }
      .width('100%')
      .height(56)
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)
      .backgroundColor(Color.White)

      // 表单区域

      if (this.isLoadingDetail) {
        // 显示加载中状态
        Column() {
          Text('正在加载帖子详情...').fontSize(16).fontColor(Color.Gray)
        }
        .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)

      } else if (this.errorMessage) {
        // 显示错误信息 (与 MyPostsPage 保持一致)
        Column({}) {
          Text(this.errorMessage).fontColor(Color.Red).margin({ top: 50 })
          Button('重新加载').margin({ top: 20 }).onClick(() => this.loadPostDetail(this.postId))
        }
        .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)

      } else {
        Scroll() {
          Column() {
            // ... (所有表单输入项：标题、价格、封面 URL、描述、详细信息) ...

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
                  this.title = value;
                })
            }.width('100%')

            Column() {
              Text('价格 (¥)').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })
              TextInput({ placeholder: '请输入商品价格', text: this.price })
                .type(InputType.Normal) // <--- 修改为 Normal，允许显示小数点
                .backgroundColor(Color.White)
                .fontSize(16)
                .padding(10)
                .borderRadius(8)
                .margin({ bottom: 20 })
                // 如果你想限制只能输入数字和小数点，可以在 onChange 里做正则过滤
                .onChange((value: string) => {
                  // 可选：限制只能输入数字和小数点 (简单的正则过滤)
                  // const filteredValue = value.replace(/[^0-9.]/g, '');
                  // this.price = filteredValue;
                  this.price = value;
                })
            }.width('100%')

            Column() {
              Text('商品封面图片').fontSize(16).fontWeight(FontWeight.Medium).margin({ bottom: 8 })

              Button(this.isUploading ? '上传中...' : '选择并上传新封面') // 按钮文本改为“新封面”
                .width('100%').height(50)
                .enabled(!this.isUploading) // 上传中禁用按钮
                .backgroundColor(this.isUploading ? Color.Gray : Color.Orange)
                .borderRadius(8)
                .onClick(() => { this.pickAndUploadImage(); })

              // 预览已上传图片或当前帖子图片
              if (this.coverUrl) {
                Row() {
                  Image(this.coverUrl)
                    .width(80).height(80).objectFit(ImageFit.Cover)
                    .borderRadius(8).margin({ right: 10 })
                  Text('当前/新封面图片已设置').fontColor(Color.Green).fontSize(16)
                }
                .width('100%').margin({ top: 10, bottom: 20 })
              } else if (this.uploadMessage && !this.isUploading) {
                // 显示上传失败的提示
                Text(this.uploadMessage).fontColor(Color.Red).margin({ top: 10 })
              }
            }
            .width('100%').margin({ bottom: 20 })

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
                  this.description = value;
                })
            }.width('100%')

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
                  this.detail = value;
                })
            }.width('100%')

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