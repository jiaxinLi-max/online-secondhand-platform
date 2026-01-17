import { Order, OrderItem } from '../common/Data';

@Entry
@Component
struct OrdersPage {
  @State currentTab: 'buyer' | 'seller' = 'buyer'
  @State buyerOrders: Order[] = []
  @State sellerOrders: Order[] = []

  build() {
    Column() {
      // 顶部栏
      Row() {
        Text('订单')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f6dd84')
      .alignItems(VerticalAlign.Center)
      .padding({ left: 15 })

      // 标签栏：整行显示，单个项目占满一整行，高度拉高
      Column() {
        // 我买到的
        Row() {
          Image($r('app.media.snackIcon'))
            .width(48)
            .height(48)
            .margin({ right: 12 })
          Text('我买到的')
            .fontSize(18)
            .fontWeight(FontWeight.Medium)
            .fontColor(this.currentTab === 'buyer' ? Color.Black : Color.Gray)
        }
        .height(64)
        .padding({ left: 20 })
        .backgroundColor(this.currentTab === 'buyer' ? '#FFF5CC' : Color.White)
        .alignItems(VerticalAlign.Center)
        .onClick(() => this.currentTab = 'buyer')

        // 我卖出的
        Row() {
          Image($r('app.media.snackIcon'))
            .width(48)
            .height(48)
            .margin({ right: 12 })
          Text('我卖出的')
            .fontSize(18)
            .fontWeight(FontWeight.Medium)
            .fontColor(this.currentTab === 'seller' ? Color.Black : Color.Gray)
        }
        .height(64)
        .padding({ left: 20 })
        .backgroundColor(this.currentTab === 'seller' ? '#FFF5CC' : Color.White)
        .alignItems(VerticalAlign.Center)
        .onClick(() => this.currentTab = 'seller')
      }
      .backgroundColor(Color.White)
      .width('100%')
      .margin({ bottom: 12 })

      // 订单列表区域
      if ((this.currentTab === 'buyer' ? this.buyerOrders : this.sellerOrders).length === 0) {
        Text('暂无订单')
          .fontSize(18)
          .fontColor(Color.Gray)
          .margin({ top: 50 })
          .alignSelf(ItemAlign.Center)
      } else {
        List() {
          ForEach(
            this.currentTab === 'buyer' ? this.buyerOrders : this.sellerOrders,
            (order: Order) => {
              ListItem() {
                Column() {
                  Row() {
                    Text(`下单时间: ${order.time}`).fontSize(16)
                    Blank()
                    Text(`总计: ¥${order.total.toFixed(2)}`)
                      .fontSize(16)
                      .fontColor(Color.Red)
                  }
                  .margin({ bottom: 5 })

                  ForEach(order.items, (item: OrderItem) => {
                    Row() {
                      Text(item.name).fontSize(15)
                      Blank()
                      Text(`x${item.quantity}`).fontSize(15)
                      Text(`¥${item.price.toFixed(2)}`)
                        .fontSize(15)
                        .fontColor(Color.Gray)
                    }
                    .margin({ left: 10, right: 10, bottom: 2 })
                  })
                }
                .backgroundColor('#FAFAFA')
                .borderRadius(8)
                .padding(10)
                .margin({ bottom: 10 })
                .shadow({ radius: 3, color: Color.Gray, offsetX: 0, offsetY: 1 })
              }
            }
          )
        }
        .width('100%')
        .padding(15)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  aboutToAppear() {
    // 可调用接口填充订单
  }
}

export default OrdersPage;
