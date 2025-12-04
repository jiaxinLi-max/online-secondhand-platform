// 📁 MyPostsPage.ets

import router from '@ohos.router';
import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { Post } from '../model/Post'; // 假设 Post 模型路径正确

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
  @State isLoading: boolean = true;
  @State errorMessage: string = '';

  private readonly BASE_IP: string = "http://10.54.52.62:8080";
  // 【新接口应用】：获取当前用户发布的帖子列表
  private readonly MY_POSTS_URL: string = `${this.BASE_IP}/api/products/my`;

  aboutToAppear() {
    this.loadMyPosts();
  }

  // 确保每次切到此 Tab 或从详情页返回时刷新数据
  onPageShow() {
    this.loadMyPosts();
  }

  /**
   * 加载当前用户发布的帖子列表 (GET /api/products/my)
   */
  async loadMyPosts() {
    this.isLoading = true;
    this.token = AppStorage.Get<string>('token') || '';
    this.errorMessage = '';

    if (!this.token) {
      this.errorMessage = '请先登录才能查看您发布的帖子。';
      this.isLoading = false;
      return;
    }

    let httpRequest = http.createHttp();

    try {
      const res = await httpRequest.request(this.MY_POSTS_URL, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING,
      });

      httpRequest.destroy();

      if (res.responseCode === 200) {
        const response = JSON.parse(res.result.toString()) as ServerResponse<Post[]>;

        if (response.code == 200 || response.code == "200" && response.data) {
          this.posts = response.data!;
        } else {
          this.errorMessage = response.msg ?? '加载我的帖子列表失败';
        }
      } else {
        this.errorMessage = `服务器错误: ${res.responseCode}`;
      }
    } catch (e) {
      httpRequest.destroy();
      this.errorMessage = '网络请求失败或超时。';
    } finally {
      this.isLoading = false;
    }
  }

  build() {
    // 顶层容器使用 Column { ... }，与 HomePage 的顶层 Column() 效果一致
    Column( ){
      // 1. 顶部导航栏 (与 HomePage 结构完全一致)
      Row() {
        Text('我的帖子')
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

      // 2. 主内容区域 (使用条件渲染处理各种状态)
      if (this.errorMessage) {
        // 修正为 Column {} 或 Column({})
        Column({}) {
          Text(this.errorMessage).fontColor(Color.Red).margin({ top: 50 })
          Button('重新加载').margin({ top: 20 }).onClick(() => this.loadMyPosts())
        }
        .layoutWeight(1).width('100%').justifyContent(FlexAlign.Center)

      } else if (this.posts.length === 0) {
        // ✅ 修正：使用 Column({}) 保留括号并解决报错
        Column({}) {
          Text('您还没有发布任何帖子。').margin({ top: 50 })
          Button('去发布').margin({ top: 20 }).onClick(() => router.pushUrl({ url: 'pages/PublishPage', params: { operation: 'create' } }))
        }
        .layoutWeight(1).width('100%').justifyContent(FlexAlign.Center)

      } else {
        // 正常列表展示 (与 HomePage 的 Row + Scroll/Grid 结构一致)
        Row() {
          Scroll() {
            Grid() {
              ForEach(this.posts, (post: Post) => {
                GridItem() {
                  Column() {
                    // ... (卡片 UI 保持与 HomePage 相似) ...
                    Image(post.cover && post.cover.length > 0 ? post.cover[0] : $r('app.media.snackIcon'))
                      .width(80).height(80).borderRadius(10).objectFit(ImageFit.Cover)

                    Text(post.title)
                      .fontSize(16).fontWeight(FontWeight.Medium).margin({ top: 5 })
                      .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text(`¥${post.price.toFixed(2)}`)
                      .fontSize(14).fontColor(Color.Red).margin({ top: 2 })

                    Text('编辑/删除')
                      .width(80).height(30).borderRadius(15)
                      .backgroundColor(Color.Black)
                      .fontColor(Color.White).fontSize(14).margin({ top: 5 })
                  }
                  .width('100%').height('100%')
                  .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
                  .backgroundColor(Color.White).borderRadius(10).padding(10)
                  .shadow({ radius: 5, color: Color.Gray, offsetX: 0, offsetY: 2 })
                  .onClick(() => {
                    // 跳转到我的帖子详情页（有编辑/删除）
                    router.pushUrl({ url: 'pages/EditPage', params: { postId: post.id } });
                  })
                }
              }, (post: Post) => post.id)
            }
            .columnsTemplate('1fr 1fr')
            .rowsTemplate('auto')
            .columnsGap(10).rowsGap(10).width('100%').padding(10)
          }
          .layoutWeight(1).width('100%')
        }
        .width('100%')
        .layoutWeight(1) // 确保内容区占据剩余空间
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F5F5')
  }
}

export default MyPostsPage;