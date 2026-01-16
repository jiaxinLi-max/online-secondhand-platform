// 📁 MyPostsPage.ets

import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { Post } from '../model/Post'; // 假设 Post 模型路径正确
import { UserInfo } from '../model/User';
// 假设 ServerResponse 结构在全局或本文件顶部
class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
  success: boolean = false;
}
@Entry
@Component
struct MyPostsPage {
  @State posts: Post[] = [];
  @State token: string = AppStorage.Get<string>('token') || '';
  @State currentUserId: string | number | null = null;
  @State currentUsername: string = AppStorage.Get<string>('currentUsername') || '';
  @State isLoading: boolean = true;
  @State errorMessage: string = '';
  @State isLoadingUser: boolean = true;

  private readonly BASE_IP: string = "http://localhost:8080";
  // 【新接口应用】：获取当前用户发布的帖子列表
  private readonly MY_POSTS_URL: string = `${this.BASE_IP}/api/products/my`;
  private readonly USER_DETAIL_URL: string = `${this.BASE_IP}/api/accounts`;

  aboutToAppear() {
    // 首次进入页面，先尝试获取 ID，然后加载帖子
    this.fetchUserIdAndLoadPosts();
  }

  onPageShow() {
    // 页面再次显示时，重新获取 ID 并加载帖子
    const isRefreshNeeded = AppStorage.Get<boolean>('myPostsNeedRefresh') || false;

    if (isRefreshNeeded) {
      console.log(`[MyPostsPage] Refresh signaled via AppStorage. Reloading posts.`);
      this.fetchUserIdAndLoadPosts();
    }
  }

  /**
   * 加载当前用户发布的帖子列表 (GET /api/products/my)
   */

  async fetchUserId(): Promise<boolean> {
    this.isLoadingUser = true;
    this.token = AppStorage.Get<string>('token') || '';

    if (!this.currentUsername || !this.token) {
      console.warn('[MyPosts Check] Username or Token is missing. Redirecting.');
      this.isLoadingUser = false;
      this.errorMessage = '请先登录才能查看您发布的帖子。';

      // 清除状态并跳转
      promptAction.showToast({ message: '身份信息缺失，请重新登录' });
      AppStorage.Delete('currentUsername');
      router.replaceUrl({ url: 'pages/LoginPage' });
      return false; // 告知失败
    }

    let httpRequest = http.createHttp();

    try {
      const url = `${this.USER_DETAIL_URL}/${this.currentUsername}`;

      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
      });

      if (res.responseCode === 200) {
        let result = JSON.parse(res.result.toString()) as ServerResponse<UserInfo>;

        // 日志打印和 ID 检查 (与您提供的逻辑完全一致)
        const fetchedId = result.data ? result.data.id : 'N/A (result.data is null/undefined)';
        console.info(`[User Detail Check] Fetched ID value: ${fetchedId}`);

        if (result.code == 200 || result.code == "200") {
          if (result.data && result.data.id) {
            this.currentUserId = result.data.id; // 成功设置 ID
            console.info('[User Detail Check] User ID successfully retrieved.');
            return true; // 告知成功
          } else {
            // 数据格式不对（缺少 ID）
            console.warn('[User Detail Check] ID is missing or empty, treating as failure.');
            promptAction.showToast({ message: '用户数据缺失，请重新登录' });
            AppStorage.Delete('currentUsername');
            router.replaceUrl({ url: 'pages/LoginPage' });
            return false;
          }
        } else {
          // API 返回业务失败
          promptAction.showToast({ message: result.msg ?? '获取用户ID失败，请重新登录' });
          AppStorage.Delete('currentUsername');
          router.replaceUrl({ url: 'pages/LoginPage' });
          return false;
        }
      } else {
        // HTTP 状态码非 200
        promptAction.showToast({ message: `服务器连接成功但返回状态码: ${res.responseCode}` });
        AppStorage.Delete('currentUsername');
        router.replaceUrl({ url: 'pages/LoginPage' });
        return false;
      }

    } catch (e) {
      console.error('获取用户ID API异常:', JSON.stringify(e));
      promptAction.showToast({ message: '网络请求超时或失败，请检查网络和IP' });
      AppStorage.Delete('currentUsername');
      router.replaceUrl({ url: 'pages/LoginPage' });
      return false;
    } finally {
      this.isLoadingUser = false;
      httpRequest.destroy();
    }
  }
  // 📁 MyPostsPage.ets - 新增协调方法

  async fetchUserIdAndLoadPosts() {
    this.isLoading = true; // 开启总体加载状态

    // 1. 调用 fetchUserId 获取 ID，并等待结果
    const isIdFetched = await this.fetchUserId();

    if (!isIdFetched) {
      // 如果 fetchUserId 失败（已经处理了跳转），则停止后续加载
      this.isLoading = false;
      return;
    }

    // 2. ID 获取成功，继续加载帖子列表
    // ----------------------------------------------------

    // 确保 ID 和 token 在状态中已更新
    const finalUrl = `${this.MY_POSTS_URL}/${this.currentUserId}`;
    console.log(`Final Request URL (Posts): ${finalUrl}`);

    let httpRequest = http.createHttp();

    try {
      const res = await httpRequest.request(finalUrl, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING,
      });

      httpRequest.destroy();

      // 3. 帖子列表 API 响应处理 (保持您想要的健壮性结构)
      if (res.responseCode === 200) {
        const response = JSON.parse(res.result.toString()) as ServerResponse<Post[]>;

        if (response.code == 200 || response.code == "200") {
          this.posts = response.data || [];
          this.errorMessage = this.posts.length === 0 ? '您还没有发布任何帖子。' : '';
        } else {
          // 业务失败
          promptAction.showToast({ message: response.msg ?? '加载我的帖子列表失败' });
          AppStorage.Delete('currentUsername');
          router.replaceUrl({ url: 'pages/LoginPage' });
        }
      } else {
        // HTTP 错误
        this.errorMessage = `服务器错误: ${res.responseCode}`;
        promptAction.showToast({ message: `加载帖子失败，状态码: ${res.responseCode}` });
        AppStorage.Delete('currentUsername');
        router.replaceUrl({ url: 'pages/LoginPage' });
      }
    } catch (e) {
      httpRequest.destroy();
      this.errorMessage = '网络请求失败或超时。';
      promptAction.showToast({ message: '网络请求超时或失败。' });
      AppStorage.Delete('currentUsername');
      router.replaceUrl({ url: 'pages/LoginPage' });
    } finally {
      this.isLoading = false;
    }
  }

  // 📁 MyPostsPage.ets (build 方法修改)

  // 📁 MyPostsPage.ets (build 方法修改，重点关注 GridItem 和 Grid 设置)

  build() {
    Column() {
      // 1. 顶部导航栏
      Row() {
        Text('我的商品')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .margin({ left: 15 })

        Button('发布')
          .height(36)
          .width(80)
          .borderRadius(18)
          .fontSize(16)
          .backgroundColor(Color.White)
          .fontColor('#f8de75')
          .onClick(() => {
            router.pushUrl({ url: 'pages/PublishPage', params: { operation: 'create' } });
          })
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f8de75')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.SpaceBetween)

      // 2. 主内容区域
      if (this.isLoading || this.isLoadingUser) {
        Column() {
          Text('正在加载您的帖子...').fontColor(Color.Gray).margin({ top: 50 })
        }
        .layoutWeight(1).width('100%').justifyContent(FlexAlign.Center)

      } else if (this.errorMessage && this.posts.length === 0) {
        Column() {
          Text(this.errorMessage).fontColor(Color.Red).margin({ top: 50 })
          Button('重新加载').margin({ top: 20 }).onClick(() => this.fetchUserIdAndLoadPosts())
        }
        .layoutWeight(1).width('100%').justifyContent(FlexAlign.Center)

      } else if (this.posts.length === 0) {
        Column() {
          Text('您还没有发布任何帖子。').margin({ top: 50 })
          Button('去发布').margin({ top: 20 }).onClick(() => router.pushUrl({ url: 'pages/PublishPage', params: { operation: 'create' } }))
        }
        .layoutWeight(1).width('100%').justifyContent(FlexAlign.Center)

      } else {
        // ✅ 正常列表展示（修复：用 Column + layoutWeight 让 Scroll 内容靠上）
        Column() {
          Scroll() {
            Grid() {
              ForEach(this.posts, (post: Post) => {
                GridItem() {
                  Column() {
                    Image(post.cover && post.cover.length > 0 ? post.cover[0] : $r('app.media.default_detail'))
                      .width(120).height(80).borderRadius(10).objectFit(ImageFit.Cover)

                    Text(post.title)
                      .fontSize(16).fontWeight(FontWeight.Medium).margin({ top: 5 })
                      .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text(`¥${post.price.toFixed(2)}`)
                      .fontSize(14).fontColor(Color.Red).margin({ top: 2 })

                    Row() {
                      Text('编辑/删除')
                        .fontColor(Color.White)
                        .fontSize(14)
                    }
                    .width(90)
                    .height(30)
                    .backgroundColor(0xF8DE75)
                    .borderRadius(15)
                    .margin({ top: 5 })
                    .alignItems(VerticalAlign.Center)
                    .justifyContent(FlexAlign.Center)
                  }
                  .width('100%')
                  .height(180)
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                  .backgroundColor(Color.White)
                  .borderRadius(10)
                  .padding(10)
                  .shadow({
                    radius: 5,
                    color: Color.Gray,
                    offsetX: 0,
                    offsetY: 2
                  })
                  .onClick(() => {
                    router.pushUrl({ url: 'pages/EditPage', params: { postId: post.id } });
                  })
                }
              }, (post: Post) => post.id)
            }
            .columnsTemplate('1fr 1fr')
            .columnsGap(10).rowsGap(10)
            .width('100%')
            .padding(10)
          }
          .width('100%')
        }
        .layoutWeight(1) // ✅ 关键：撑满剩余空间，Scroll 内容不再垂直居中
        .width('100%')
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}

export default MyPostsPage;