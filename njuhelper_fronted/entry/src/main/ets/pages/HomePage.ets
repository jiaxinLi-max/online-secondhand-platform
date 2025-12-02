import router from '@ohos.router';
import { categories, snacks, cartItems, Snack, CartItem, Category } from '../common/Data';
import {PostApi} from '../api/PostApi'
@Entry
@Component
struct HomePage {
  @State selectedCategory: number = 0;
  @State searchText: string = '';
  @State currentSnacks: Snack[] = [];

  aboutToAppear() {
    this.filterSnacks();
  }

  filterSnacks() {
    let filtered = [...snacks];

    // 分类过滤
    if (this.selectedCategory !== 0) {
      filtered = filtered.filter(snack => snack.categoryId === this.selectedCategory);
    }

    // 搜索过滤
    if (this.searchText.trim()) {
      const keyword = this.searchText.toLowerCase();
      filtered = filtered.filter(snack =>
        snack.name.toLowerCase().includes(keyword)
      );
    }

    this.currentSnacks = filtered;
  }


  addToCart(snack: Snack) {
    let existingItem = cartItems.find(item => item.id === snack.id);
    if (existingItem) {
      existingItem.quantity++;
    } else {
      cartItems.push({
        id: snack.id,
        name: snack.name,
        price: snack.price,
        image: snack.image,
        categoryId: snack.categoryId,
        isInCart: snack.isInCart,
        quantity: 1
      });
    }
    // Update the isInCart status for the snack in the global snacks array
    let snackIndex = snacks.findIndex(s => s.id === snack.id);
    if (snackIndex !== -1) {
      snacks[snackIndex].isInCart = true;
    }
    this.filterSnacks(); // Re-filter to update the UI with the new isInCart status
    console.log('收藏:', JSON.stringify(cartItems));
  }


  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Text('商城')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f8de75')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)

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
            // .width('100%')
            .textAlign(TextAlign.Center)
            .onClick(() => {
              this.selectedCategory = 0;
              this.filterSnacks();
            })
          ForEach(categories, (category:Category) => {
              Text(category.name)
                .fontSize(this.selectedCategory === category.id ? 20 : 16)
                .fontWeight(this.selectedCategory === category.id ? FontWeight.Bold : FontWeight.Normal)
                .fontColor(this.selectedCategory === category.id ? Color.Red : Color.Black)
                .padding(10)
                // .width('100%')
                .textAlign(TextAlign.Center)
                .onClick(() => {
                  this.selectedCategory = category.id;
                  this.filterSnacks();
                })
          })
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
            ForEach(this.currentSnacks, (snack: Snack) => {
              GridItem() {
                Column() {
                  Image($r(snack.image))
                    .width(80)
                    .height(80)
                    .borderRadius(10)
                  Text(snack.name)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .margin({ top: 5 })
                  Text(`¥${snack.price.toFixed(2)}`)
                    .fontSize(14)
                    .fontColor(Color.Red)
                    .margin({ top: 2 })
                  Button('+')
                    .width(50)
                    .height(30)
                    .borderRadius(15)
                    .backgroundColor(snack.isInCart ? Color.Gray : Color.Green)
                    .fontColor(Color.White)
                    .fontSize(20)
                    .margin({ top: 5 })
                    .enabled(!snack.isInCart) // Disable button if already in cart
                    .onClick(() => {
                      this.addToCart(snack);
                    })
                }
                .width('100%')
                .height('100%')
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
              }
            })
          }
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

