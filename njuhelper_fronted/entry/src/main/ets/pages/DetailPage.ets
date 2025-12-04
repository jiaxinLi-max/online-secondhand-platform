import router from '@ohos.router';
import promptAction from '@ohos.promptAction'; // 使用 promptAction 替换 prompt
import http from '@ohos.net.http'; // 引入 http 模块
// import { PostApi } from '../api/PostApi'; // ❌ 移除 PostApi 依赖
// import { ApiResponse } from '../model/Response'; // ❌ 移除 ApiResponse 依赖
import { Post } from '../model/Post';


class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
  success: boolean = false;
}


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


  private readonly BASE_IP: string = "http://10.54.52.62:8080";
  private readonly PRODUCTS_API_URL: string = `${this.BASE_IP}/api/products`;
  @State token: string = AppStorage.Get<string>('token') || '';
  // 1. 接收路由参数 postId
  @State postId: string = '';

  // 2. 存储帖子详情数据
  @State postDetail: Post | null = null;

  @State currentUserId: number = AppStorage.Get<number>('currentUserId') || 0; // 假设从 AppStorage 获取
  @State currentUsername: string = AppStorage.Get<string>('currentUsername') || '';

  // 3. 存储加载状态和错误信息
  @State isLoading: boolean = true;
  @State errorMessage: string = '';

  // 路由参数会自动注入到此变量
  // 必须定义 onPageShow 才能接收 router.pushUrl 传递的 params
  onPageShow() {

    this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
    this.token = AppStorage.Get<string>('token') || '';
    this.currentUsername = AppStorage.Get<string>('currentUsername') || '';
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

    if (!this.token) {
      this.errorMessage = '无法加载详情：请先登录';
      this.isLoading = false;
      promptAction.showToast({ message: this.errorMessage });
      return;
    }

    let httpRequest = http.createHttp();
    const url = `${this.PRODUCTS_API_URL}/${id}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING,
      });
      httpRequest.destroy();

      if (res.responseCode === 200) {
        type DetailResponse = ServerResponse<Post>;
        const response = JSON.parse(res.result.toString()) as DetailResponse;

        if (response.code == 200 || response.code == "200" && response.data) {
          this.postDetail = response.data!; // 非空断言

          const creatorId = this.postDetail.userId;
          const currentId = this.currentUserId;

          console.log(`[ID CHECK] Creator ID: ${creatorId}, Type: ${typeof creatorId}`);
          console.log(`[ID CHECK] Current ID: ${currentId}, Type: ${typeof currentId}`);
          console.log(`[ID CHECK] Equality Check (===): ${creatorId === currentId}`);

          // 打印 isCreator 的最终结果
          console.log(`[ID CHECK] isCreator result: ${this.isCreator}`);

          console.log(`成功加载商品ID: ${id}`);
        } else {
          this.errorMessage = response.msg || `获取详情失败，错误码: ${response.code}`;
          promptAction.showToast({ message: this.errorMessage }); // 增加提示
        }
      } else {
        this.errorMessage = `服务器错误：${res.responseCode}`;
        promptAction.showToast({ message: this.errorMessage }); // 增加提示
      }
    } catch (e) {
      httpRequest.destroy();
      this.errorMessage = '网络请求异常，无法获取详情。';
      promptAction.showToast({ message: this.errorMessage }); // 增加提示
      console.error('Fetch Post Detail Error:', String(e));
    } finally {
      this.isLoading = false;
    }
  }

  /**
   * 【新增】删除帖子逻辑
   */
  // async handleDeletePost() {
  //   // 确保有数据、有 ID 且是创建者
  //   if (!this.postDetail || !this.postId || !this.isCreator) return;
  //
  //   if (await this.confirmDelete()) {
  //     let httpRequest = http.createHttp();
  //     const url = `${this.PRODUCTS_API_URL}/${this.postId}`;
  //
  //     try {
  //       const res = await httpRequest.request(url, {
  //         method: http.RequestMethod.DELETE,
  //         header: { 'token': this.token },
  //         expectDataType: http.HttpDataType.STRING,
  //       });
  //       httpRequest.destroy();
  //
  //       if (res.responseCode === 200) {
  //         type DeleteResponse = ServerResponse<string>;
  //         const response = JSON.parse(res.result.toString()) as DeleteResponse;
  //
  //         if (response.code == 200 || response.code == "200") {
  //           promptAction.showToast({ message: '商品删除成功！' });
  //           router.back();
  //         } else {
  //           this.errorMessage = response.msg || '删除失败，请重试。';
  //           promptAction.showToast({ message: this.errorMessage });
  //         }
  //       } else {
  //         this.errorMessage = `删除请求失败：服务器错误 ${res.responseCode}`;
  //         promptAction.showToast({ message: this.errorMessage });
  //       }
  //     } catch (e) {
  //       httpRequest.destroy();
  //       this.errorMessage = '删除请求异常。';
  //       promptAction.showToast({ message: this.errorMessage });
  //       console.error('Delete Post Error:', String(e));
  //     }
  //   }
  // }
  //
  // /**
  //  * 模拟确认删除弹窗 (需要 AlertDialog 等组件，这里使用 console 占位)
  //  */
  // async confirmDelete(): Promise<boolean> {
  //   return new Promise(resolve => {
  //     AlertDialog.show({
  //       title: '删除确认',
  //       message: '确定要删除这个商品吗？此操作不可撤销。',
  //       primaryButton: {
  //         value: '确定',
  //         action: () => { resolve(true); }
  //       },
  //       secondaryButton: {
  //         value: '取消',
  //         action: () => { resolve(false); }
  //       },
  //       cancel: () => { resolve(false); }
  //     });
  //   });
  // }
  //
  // handleEditPost() {
  //   if (!this.postDetail) {
  //     promptAction.showToast({ message: "帖子数据未加载，请稍后重试" });
  //     return;
  //   }
  //
  //   const paramsToPass: EditPageParams = {
  //     postId: this.postId,
  //     initialPostData: JSON.parse(JSON.stringify(this.postDetail))
  //   };
  //
  //   router.pushUrl({
  //     url: 'pages/EditPage',
  //     params: paramsToPass
  //   })
  //     .then(() => {
  //       console.log(`handleEditPost: 成功跳转到 EditPage，Post ID: ${this.postId}`);
  //     })
  //     .catch((e: Error) => {
  //       promptAction.showToast({ message: '跳转编辑页面失败' });
  //       console.error(`handleEditPost: 跳转 EditPage 失败，错误信息: ${e.message}`);
  //     });
  // }

  // 顶部导航栏，带返回按钮
  @Builder DetailNavBar() {
    Row() {
      Image($r('app.media.ic_back'))
        .width(24).height(24).margin({ right: 10 })
        .onClick(() => { router.back(); })

      Text(this.postDetail?.title || '帖子详情')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Black)
        .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%').height(56).padding({ left: 15, right: 15 }).alignItems(VerticalAlign.Center).backgroundColor(Color.White)
  }

  private get isCreator(): boolean {
    return this.postDetail !== null && this.postDetail.userId === this.currentUserId;
  }

  build() {
    Column() {
      this.DetailNavBar();

      if (this.isLoading) {
        Column() { Text('加载中...') }
        .width('100%').height('100%').justifyContent(FlexAlign.Center)

      } else if (this.errorMessage) {
        Column() {
          Text('加载失败：' + this.errorMessage).fontColor(Color.Red).fontSize(18)
          Button('返回').margin({ top: 20 }).onClick(() => router.back())
        }
        .width('100%').height('100%').justifyContent(FlexAlign.Center)

      } else if (this.postDetail) {
        Scroll() {
          Column() {
            // 1. 轮播图/封面图区域
            if (this.postDetail.cover && this.postDetail.cover.length > 0) {
              Swiper() {
                ForEach(this.postDetail.cover, (url: string) => {
                  Image(url)
                    .width('100%').aspectRatio(1).objectFit(ImageFit.Cover)
                }, (url: string) => url)
              }
              .width('100%').height(360).indicator(true).autoPlay(true)
            } else {
              Text('（无封面图片）').width('100%').height(200).backgroundColor(Color.Gray).fontColor(Color.White)
                .textAlign(TextAlign.Center).lineHeight(200)
            }

            // 2. 核心信息区域：价格和标题
            Column() {
              Text(`¥ ${this.postDetail.price.toFixed(2)}`).fontSize(36).fontWeight(FontWeight.Bold).fontColor(Color.Red).margin({ bottom: 10 })
              Text(this.postDetail.title).fontSize(24).fontWeight(FontWeight.Medium).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ bottom: 15 })
              Text(this.postDetail.description || '暂无描述').fontSize(16).fontColor(Color.Gray).margin({ bottom: 20 })
            }
            .width('100%').padding(15).backgroundColor(Color.White).alignItems(HorizontalAlign.Start).margin({ bottom: 10 })

            // 3. 详细说明区域
            Column() {
              Text('详细信息').fontSize(20).fontWeight(FontWeight.Medium).margin({ bottom: 10 })
              Text(this.postDetail.detail || '暂无详细说明').fontSize(16).lineHeight(24).fontColor(Color.Black).margin({ bottom: 10 })
              Text(`卖家 ID：${this.postDetail.userId}`).fontSize(14).fontColor(Color.Blue).margin({ top: 15 })

              if (this.isCreator) {
                Text(`您是本商品的卖家（${this.currentUsername}）`).fontSize(14).fontColor(Color.Green).margin({ top: 5 })
              }
            }
            .width('100%').padding(15).backgroundColor(Color.White).alignItems(HorizontalAlign.Start).margin({ bottom: 100 })
          }
          .width('100%')
        }
        .layoutWeight(1)

        // --- 底部操作栏 ---
        Row() {
          if (this.isCreator) {
            // Button('修改').layoutWeight(1).height(50).backgroundColor(Color.Gray).margin({ right: 10 }).onClick(() => this.handleEditPost())
            // Button('删除').layoutWeight(1).height(50).backgroundColor(Color.Red).fontColor(Color.White).onClick(() => this.handleDeletePost())
          } else {
            Button('联系卖家').layoutWeight(1).height(50).backgroundColor(Color.Gray).margin({ right: 10 })
            Button('我想要').layoutWeight(1).height(50).backgroundColor(0xF8DE75).fontColor(Color.Black)
          }
        }
        .width('100%').padding(15).backgroundColor(Color.White)
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}
