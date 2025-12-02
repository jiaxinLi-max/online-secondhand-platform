import router from '@ohos.router';
import { categories, snacks, cartItems, Snack, CartItem, Category } from '../common/Data';
import {PostApi} from '../api/PostApi'
import {UserApi} from '../api/UserApi'
import { Post, PostRequest } from '../model/Post';

@Entry
@Component
struct HomePage {
  @State selectedCategory: number = 0;
  @State searchText: string = '';
  // @State currentSnacks: Snack[] = [];

  @State posts: Post[] = [];

  aboutToAppear() {
    this.loadPosts();
  }

  async loadPosts() {
    try {
      const response = await PostApi.getProductList();

      if (response.code === "200" && response.data) {

        this.posts = response.data;
        console.log(`成功加载 ${this.posts.length} 条帖子。`);
      } else {
        // 打印实际的错误码和信息
        console.error('加载帖子失败:', response.code, response.msg);
        // 可以在这里添加 Toast 提示用户加载失败
      }
    } catch (e) {
      console.error('API 请求异常:', JSON.stringify(e));
    }
  }

  async handleAddPostClick() {
    // 构造一个示例帖子数据。注意：userId是必填的
    const samplePostData: PostRequest = {
      userId: 999, // 请使用一个有效的用户ID
      title: `新品发布 - ${new Date().toLocaleTimeString()}`,
      price: 100.00,
      description: '通过导航栏按钮添加的测试商品',
      cover: ['https://s3-ap-southeast-1.amazonaws.com/media.fdmt.io/wp-content/uploads/2021/08/17150917/hongmeng-os-header-825x510-1.jpg'], // 使用示例图片URL
      detail: '这是一个测试发布的新商品详情',
    };

    try {
      const response = await PostApi.createProduct(samplePostData);

      if (response.code === "200" && response.data) {
        console.log('商品添加成功:', JSON.stringify(response.data));
        // **关键步骤：刷新列表以显示新添加的商品**
        await this.loadPosts();
      } else {
        console.error('商品添加失败:', response.msg);
        // 实际应用中：显示 Toast 提示用户
      }
    } catch (e) {
      console.error('调用添加商品API异常:', JSON.stringify(e));
      // 实际应用中：显示网络异常提示
    }
  }

  // filterSnacks() {
  //   let filtered = [...snacks];
  //
  //   // 分类过滤
  //   if (this.selectedCategory !== 0) {
  //     filtered = filtered.filter(snack => snack.categoryId === this.selectedCategory);
  //   }
  //
  //   // 搜索过滤
  //   if (this.searchText.trim()) {
  //     const keyword = this.searchText.toLowerCase();
  //     filtered = filtered.filter(snack =>
  //       snack.name.toLowerCase().includes(keyword)
  //     );
  //   }
  //
  //   this.currentSnacks = filtered;
  // }


  // addToCart(snack: Snack) {
  //   let existingItem = cartItems.find(item => item.id === snack.id);
  //   if (existingItem) {
  //     existingItem.quantity++;
  //   } else {
  //     cartItems.push({
  //       id: snack.id,
  //       name: snack.name,
  //       price: snack.price,
  //       image: snack.image,
  //       categoryId: snack.categoryId,
  //       isInCart: snack.isInCart,
  //       quantity: 1
  //     });
  //   }
  //   // Update the isInCart status for the snack in the global snacks array
  //   let snackIndex = snacks.findIndex(s => s.id === snack.id);
  //   if (snackIndex !== -1) {
  //     snacks[snackIndex].isInCart = true;
  //   }
  //   this.filterSnacks(); // Re-filter to update the UI with the new isInCart status
  //   console.log('收藏:', JSON.stringify(cartItems));
  // }


  build() {
    Column() {
      // 顶部导航栏
      // Row() {
      //   Text('首页')
      //     .fontSize(25)
      //     .fontWeight(FontWeight.Bold)
      //     .fontColor(Color.White)
      // }
      // .width('100%')
      // .height(56)
      // .backgroundColor('#f8de75')
      // .padding({ left: 15, right: 15 })
      // .alignItems(VerticalAlign.Center)

      Row() {
        Text('首页')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)

        // 新增：添加商品的按钮
        Button('发布')
          .height(36)
          .width(80)
          .borderRadius(18)
          .fontSize(16)
          .backgroundColor(Color.White)
          .fontColor('#f8de75') // 与导航栏背景形成反色对比
          .onClick(() => {
            this.handleAddPostClick(); // 绑定到新的 API 调用方法
          })
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f8de75')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)
      .justifyContent(FlexAlign.SpaceBetween)

      // // 搜索框
      // Row() {
      //   TextInput()
      //     .placeholder('搜索商品')
      //     .backgroundColor(Color.White)
      //     .width('90%')
      //     .height(40)
      //     .margin({ top: 8, bottom: 8 })
      //     .borderRadius(20)
      //     .padding({ left: 30, right: 30 })
      //     .fontSize(16)
      // }
      // .width('100%')
      // .justifyContent(FlexAlign.Center)

      // 主内容区域
      Row() {  // 使用Row实现横向标签栏
        Text('全部')
          .fontSize(this.selectedCategory === 0 ? 20 : 16)
          .fontWeight(this.selectedCategory === 0 ? FontWeight.Bold : FontWeight.Normal)
          .fontColor(this.selectedCategory === 0 ? Color.Red : Color.Black)
          .padding(10)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            this.selectedCategory = 0;
            this.loadPosts();
          })
          // ForEach(categories, (category:Category) => {
          //     Text(category.name)
          //       .fontSize(this.selectedCategory === category.id ? 20 : 16)
          //       .fontWeight(this.selectedCategory === category.id ? FontWeight.Bold : FontWeight.Normal)
          //       .fontColor(this.selectedCategory === category.id ? Color.Red : Color.Black)
          //       .padding(10)
          //       // .width('100%')
          //       .textAlign(TextAlign.Center)
          //       .onClick(() => {
          //         this.selectedCategory = category.id;
          //         this.filterSnacks();
          //       })
          // })
      }
      // .padding(12)
      .width('100%')


      Row() {
        // // 左侧分类栏
        // Column() {
        //   List() {
        //     ListItem() {
        //       Text('全部')
        //         .fontSize(this.selectedCategory === 0 ? 20 : 16)
        //         .fontWeight(this.selectedCategory === 0 ? FontWeight.Bold : FontWeight.Normal)
        //         .fontColor(this.selectedCategory === 0 ? Color.Red : Color.Black)
        //         .padding(10)
        //         .width('100%')
        //         .textAlign(TextAlign.Center)
        //         .onClick(() => {
        //           this.selectedCategory = 0;
        //           this.filterSnacks();
        //         })
        //     }
        //     ForEach(categories, (category:Category) => {
        //       ListItem() {
        //         Text(category.name)
        //           .fontSize(this.selectedCategory === category.id ? 20 : 16)
        //           .fontWeight(this.selectedCategory === category.id ? FontWeight.Bold : FontWeight.Normal)
        //           .fontColor(this.selectedCategory === category.id ? Color.Red : Color.Black)
        //           .padding(10)
        //           .width('100%')
        //           .textAlign(TextAlign.Center)
        //           .onClick(() => {
        //             this.selectedCategory = category.id;
        //             this.filterSnacks();
        //           })
        //       }
        //     })
        //   }
        //   .width('100%')
        //   .height('100%')
        //   .backgroundColor(Color.White)
        // }
        // .width('30%')
        // .height('100%')
        // .backgroundColor(Color.Gray)

        // 右侧商品展示区域
        Scroll() {
          Grid() {
            // 1. 替换数据源：从 currentSnacks 替换为 posts
            ForEach(this.posts, (post: Post) => { // 替换 Snack 为 Post 模型
              GridItem() {
                Column() {
                  // 2. 替换图片：使用帖子封面 (假设 post.cover[0] 是封面图)
                  // Image(post.cover[0])
                  //   .width(80)
                  //   .height(80)
                  //   .borderRadius(10)
                  //   .objectFit(ImageFit.Cover)

                  // 3. 替换标题：使用帖子标题 (title)
                  Text(post.title)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .margin({ top: 5 })
                    .maxLines(1) // 限制一行显示，防止挤压布局
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  // 4. 替换价格：使用帖子价格 (price)
                  Text(`¥${post.price.toFixed(2)}`)
                    .fontSize(14)
                    .fontColor(Color.Red)
                    .margin({ top: 2 })

                  // 5. 替换底部按钮：使用 Text 占位或显示用户名 (假设 PostApi 返回的 Post 包含 userId)
                  // 这里我们简单显示一个 "想要" 按钮样式
                  Text('想要')
                    .width(50)
                    .height(30)
                    .borderRadius(15)
                    .backgroundColor(0xF8DE75) // 使用咸鱼主题色作为按钮背景
                    .fontColor(Color.White)
                    .fontSize(14)
                    .margin({ top: 5 })
                  // 移除 enabled 和 addToCart 逻辑

                  // 【可选】：如果需要跳转详情页，将 onClick 放在 GridItem 外层 Column 上
                }
                .width('100%')
                .height('100%')
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
                .backgroundColor(Color.White)
                .borderRadius(10)
                .padding(10)
                .shadow({ // 保留卡片阴影样式
                  radius: 5,
                  color: Color.Gray,
                  offsetX: 0,
                  offsetY: 2
                })
                .onClick(() => {
                  // 点击卡片，路由跳转到帖子详情页
                  router.pushUrl({ url: 'pages/DetailPage', params: { postId: post.id } });
                })
              }
            })
          }
          // 保留 Grid 的两列布局和间距样式
          .columnsTemplate('1fr 1fr')
          .rowsTemplate('1fr 1fr 1fr')
          .columnsGap(10)
          .rowsGap(10)
          .width('100%')
          .height('100%')
          .padding(10)
        }
        .width('100%')
        .height('100%')
      }
      .width('100%')
      .height('calc(100% - 110vp)') // 调整高度适应新增搜索框
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}


export default HomePage;

