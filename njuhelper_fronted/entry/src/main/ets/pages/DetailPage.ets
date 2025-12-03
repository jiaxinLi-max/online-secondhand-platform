import router from '@ohos.router';
import prompt from '@ohos.prompt';
import { PostApi } from '../api/PostApi'; // 导入 PostApi 和 Post 模型
import { ApiResponse } from '../model/Response'; // 假设您有 ApiResponse 模型
import { Post } from '../model/Post'

interface RouteParams {
  postId: string | number;
}

interface EditPageParams {
  postId: string;
  initialPostData: Post;
}
@Entry
@Component
struct DetailPage {


  // 1. 接收路由参数 postId
  @State postId: string = '';

  // 2. 存储帖子详情数据
  @State postDetail: Post | null = null;

  @State currentUserId: number = 0;
  @State currentUsername: string = '';

  // 3. 存储加载状态和错误信息
  @State isLoading: boolean = true;
  @State errorMessage: string = '';

  // 路由参数会自动注入到此变量
  // 必须定义 onPageShow 才能接收 router.pushUrl 传递的 params
  onPageShow() {
    let params = router.getParams();

    // **【关键修正】使用类型断言将 params 视为 RouteParams 类型**
    if (params) {
      const routeParams = params as RouteParams;

      if (routeParams.postId) {
        // 现在可以直接安全地访问 postId 属性
        this.postId = routeParams.postId.toString();
        this.fetchPostDetail(this.postId);
      } else {
        this.errorMessage = '错误：未接收到有效的帖子ID。';
        this.isLoading = false;
      }
    } else {
      this.errorMessage = '错误：未接收到路由参数。';
      this.isLoading = false;
    }
  }

  /**
   * 根据 ID 调用 API 获取帖子详情
   * @param id 帖子ID
   */
  async fetchPostDetail(id: string) {
    this.isLoading = true;
    this.errorMessage = '';
    this.postDetail = null;

    try {
      const response: ApiResponse<Post> = await PostApi.getProductDetail(id);

      // 检查 API 响应码
      if (response.code === "200" && response.data) {
        this.postDetail = response.data;
      } else {
        this.errorMessage = response.msg || `获取详情失败，错误码: ${response.code}`;
      }
    } catch (e) {
      this.errorMessage = '网络请求异常，无法获取详情。';
      console.error('Fetch Post Detail Error:', JSON.stringify(e));
    } finally {
      this.isLoading = false;
    }
  }

  /**
   * 【新增】删除帖子逻辑
   */
  async handleDeletePost() {
    if (!this.postDetail || !this.postId) return;

    if (await this.confirmDelete()) {
      try {
        const response: ApiResponse<string> = await PostApi.deleteProduct(this.postId);

        if (response.code === "200") {
          console.log('删除成功:', response.data);
          // 删除成功后，返回首页
          router.back();
        } else {
          this.errorMessage = response.msg || '删除失败，请重试。';
        }
      } catch (e) {
        this.errorMessage = '删除请求异常。';
        console.error('Delete Post Error:', JSON.stringify(e));
      }
    }
  }

  /**
   * 模拟确认删除弹窗 (需要 AlertDialog 等组件，这里使用 console 占位)
   */
  async confirmDelete(): Promise<boolean> {
    return new Promise(resolve => {
      AlertDialog.show({
        // 弹窗标题
        title: '删除确认',
        // 弹窗内容
        message: '确定要删除这个商品吗？此操作不可撤销。',
        // 确定按钮
        primaryButton: {
          value: '确定',
          action: () => {
            resolve(true); // 用户点击确定，Promise resolve(true)
          }
        },
        // 取消按钮
        secondaryButton: {
          value: '取消',
          action: () => {
            resolve(false); // 用户点击取消，Promise resolve(false)
          }
        },
        // 如果用户点击背景区域，默认为取消操作
        cancel: () => {
          resolve(false);
        }
      });
    });
  }

  handleEditPost() {
    if (!this.postDetail) {
      prompt.showToast({ message: "帖子数据未加载，请稍后重试" });
      console.warn("handleEditPost: 帖子数据未加载，无法进入编辑页面。");
      return;
    }

    const paramsToPass: EditPageParams = {
      postId: this.postId,
      // 强制序列化以确保安全传递
      initialPostData: JSON.parse(JSON.stringify(this.postDetail))
    };

    try {
      router.pushUrl({
        url: 'pages/EditPage',
        params: paramsToPass
      })
        .then(() => {
          console.log(`handleEditPost: 成功跳转到 EditPage，Post ID: ${this.postId}`);
        })
        // 关键修正：在 catch 块中显式处理 error 变量的类型
        .catch((e: Error) => { // 显式声明 e 的类型为 Error
          prompt.showToast({ message: '跳转编辑页面失败，请检查配置' });
          // 使用 e.message 或将其转换为字符串进行日志记录
          console.error(`handleEditPost: 跳转 EditPage 失败，错误信息: ${e.message}`);
        });
    } catch (e) {
      prompt.showToast({ message: '路由调用异常' });
      // 对同步抛出的异常也进行类型断言或转字符串
      const errorMessage = (e instanceof Error) ? e.message : String(e);
      console.error(`handleEditPost: 路由调用异常: ${errorMessage}`);
    }
  }

  // 顶部导航栏，带返回按钮
  @Builder DetailNavBar() {
    Row() {
      // 返回按钮
      Image($r('app.media.ic_back')) // 假设您项目中有 ic_back 资源
        .width(24).height(24).margin({ right: 10 })
        .onClick(() => {
          router.back(); // 返回上一页
        })

      // 页面标题
      Text(this.postDetail?.title || '帖子详情')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Black)
        .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%')
    .height(56)
    .padding({ left: 15, right: 15 })
    .alignItems(VerticalAlign.Center)
    .backgroundColor(Color.White)
  }

  private get isCreator(): boolean {
    // 这里使用 return 语句
    return this.postDetail !== null && this.postDetail.userId === this.currentUserId;
  }

  build() {
    Column() {
      this.DetailNavBar(); // 顶部导航栏

      if (this.isLoading) {
        // 加载中状态
        Column() {
          Text('加载中...')
        }
        .width('100%').height('100%').justifyContent(FlexAlign.Center)

      } else if (this.errorMessage) {
        // 错误状态
        Column() {
          Text('加载失败：' + this.errorMessage).fontColor(Color.Red).fontSize(18)
          Button('返回').margin({ top: 20 }).onClick(() => router.back())
        }
        .width('100%').height('100%').justifyContent(FlexAlign.Center)

      } else if (this.postDetail) {

        // 详情展示区域
        Scroll() {
          Column() {
            // -----------------------------------------------------------------
            // 1. 【轮播图/封面图区域】
            // -----------------------------------------------------------------
            if (this.postDetail.cover && this.postDetail.cover.length > 0) {
              Swiper() {
                ForEach(this.postDetail.cover, (url: string) => {
                  Image(url) // 假设 URL 是有效的
                    .width('100%')
                    .aspectRatio(1) // 保持 1:1 比例
                    .objectFit(ImageFit.Cover)
                }, (url: string) => url)
              }
              .width('100%').height(360) // 固定高度
              .indicator(true)
              .autoPlay(true)
            } else {
              // 无图时的占位符
              Text('（无封面图片）')
                .width('100%').height(200)
                .backgroundColor(Color.Gray).fontColor(Color.White)
                .textAlign(TextAlign.Center).lineHeight(200)
            }

            // -----------------------------------------------------------------
            // 2. 【核心信息区域：价格和标题】
            // -----------------------------------------------------------------
            Column() {
              // 价格
              Text(`¥ ${this.postDetail.price.toFixed(2)}`)
                .fontSize(36).fontWeight(FontWeight.Bold)
                .fontColor(Color.Red)
                .margin({ bottom: 10 })

              // 标题
              Text(this.postDetail.title)
                .fontSize(24).fontWeight(FontWeight.Medium)
                .maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis })
                .margin({ bottom: 15 })

              // 描述
              Text(this.postDetail.description)
                .fontSize(16).fontColor(Color.Gray)
                .margin({ bottom: 20 })
            }
            .width('100%').padding(15)
            .backgroundColor(Color.White).alignItems(HorizontalAlign.Start)
            .margin({ bottom: 10 }) // 分隔

            // -----------------------------------------------------------------
            // 3. 【详细说明区域】
            // -----------------------------------------------------------------
            Column() {
              Text('详细信息')
                .fontSize(20).fontWeight(FontWeight.Medium)
                .margin({ bottom: 10 })

              Text(this.postDetail.detail)
                .fontSize(16).lineHeight(24)
                .fontColor(Color.Black)
                .margin({ bottom: 10 })

              // 修正后的代码：使用 userId 代替 user.username
              Text(`卖家 ID：${this.postDetail.userId}`)
                .fontSize(14).fontColor(Color.Blue)
                .margin({ top: 15 })

              // (可选) 如果需要显示当前用户是否是卖家
              if (this.postDetail.userId === this.currentUserId) {
                Text(`您是本商品的卖家（${this.currentUsername}）`)
                  .fontSize(14).fontColor(Color.Green)
                  .margin({ top: 5 })
              }
            }
            .width('100%').padding(15)
            .backgroundColor(Color.White).alignItems(HorizontalAlign.Start)
            .margin({ bottom: 100 }) // 确保底部有足够空间，不被操作栏遮挡

          } // End of inner Column
          .width('100%')
        }
        .layoutWeight(1) // 占据剩余空间

        // --- 底部操作栏 ---
        Row() {
          // ✅ 【正确位置】：在这里只使用 if 语句来控制 UI 渲染
          if (this.isCreator) {
            // 当前用户是创建者：显示修改和删除按钮
            Button('修改')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(Color.Gray)
              .margin({ right: 10 })
              .onClick(() => this.handleEditPost())

            Button('删除')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(Color.Red)
              .fontColor(Color.White)
              .onClick(() => this.handleDeletePost())

          } else {
            // 当前用户不是创建者：显示联系和购买按钮
            Button('联系卖家')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(Color.Gray)
              .margin({ right: 10 })

            Button('我想要')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(0xF8DE75)
              .fontColor(Color.Black)
          }
        }
        .width('100%')
        .padding(15)
        .backgroundColor(Color.White)
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}
