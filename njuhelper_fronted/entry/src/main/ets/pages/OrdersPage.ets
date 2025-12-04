import { orders, Order, OrderItem } from '../common/Data';
@Entry
@Component
struct OrdersPage {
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





      // 订单列表
      if (orders.length === 0) {
        Text('暂无订单')
          .fontSize(18)
          .fontColor(Color.Gray)
          .margin({ top: 50 })
          .alignSelf(ItemAlign.Center)
      } else {
        List() {
          ForEach(orders, (order: Order) => {
            ListItem() {
              Column() {
                Row() {
                  Text(`下单时间: ${order.time}`)
                    .fontSize(16)
                  Blank()
                  Text(`总计: ¥${order.total.toFixed(2)}`)
                    .fontSize(16)
                    .fontColor(Color.Red)
                }
                .margin({ bottom: 5 })
                // 商品明细
                ForEach(order.items, (item:OrderItem) => {
                  Row() {
                    Text(item.name)
                      .fontSize(15)
                    Blank()
                    Text(`x${item.quantity}`)
                      .fontSize(15)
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
          })
        }
        .width('100%')
        .padding(15)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

export default OrdersPage; 