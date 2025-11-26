import router from '@ohos.router';
import { cartItems, snacks, Snack, CartItem, orders, OrderItem, Order } from '../common/Data';
import prompt from '@ohos.prompt';


@Component
struct CartPage {
  @State cartList: CartItem[] = cartItems;
  @State totalPrice: number = 0;

  aboutToAppear() {
    this.calculateTotalPrice();
  }

  calculateTotalPrice() {
    this.totalPrice = this.cartList.reduce((sum, item) => sum + item.price * item.quantity, 0);
  }

  deleteItem(id: number) {
    // Find the snack in the global snacks array and set isInCart to false
    let snackInGlobal = snacks.find(snack => snack.id === id);
    if (snackInGlobal) {
      snackInGlobal.isInCart = false;
    }
    this.cartList = this.cartList.filter(item => item.id !== id);
    cartItems.splice(0, cartItems.length, ...this.cartList); // Update global cartItems
    this.calculateTotalPrice();
  }

  increaseQuantity(id: number) {
    let item = this.cartList.find(item => item.id === id);
    if (item) {
      item.quantity++;
      this.calculateTotalPrice();
      this.cartList = [...this.cartList]; // 强制刷新
    }
  }

  decreaseQuantity(id: number) {
    let item = this.cartList.find(item => item.id === id);
    if (item && item.quantity > 1) {
      item.quantity--;
      this.calculateTotalPrice();
      this.cartList = [...this.cartList]; // 强制刷新
    } else if (item && item.quantity === 1) {
      this.deleteItem(id);
      this.cartList = [...this.cartList]; // 强制刷新
    }
  }

  checkout() {
    // Clear isInCart status for all items in the cart from the global snacks array
    this.cartList.forEach(item => {
      let snackInGlobal = snacks.find(snack => snack.id === item.id);
      if (snackInGlobal) {
        snackInGlobal.isInCart = false;
      }
    });
    // 新增：生成订单
    if (this.cartList.length > 0) {
      const now = new Date();
      const order: Order = {
        id: Date.now(),
        items: this.cartList.map(item => ({
          id: item.id,
          name: item.name,
          price: item.price,
          quantity: item.quantity
        } as OrderItem)),
        total: this.totalPrice,
        time: `${now.getFullYear()}-${(now.getMonth()+1).toString().padStart(2,'0')}-${now.getDate().toString().padStart(2,'0')} ${now.getHours().toString().padStart(2,'0')}:${now.getMinutes().toString().padStart(2,'0')}:${now.getSeconds().toString().padStart(2,'0')}`
      };
      orders.push(order);
      
      // 显示结算成功提示
      prompt.showToast({
        message: '结算成功！总金额：¥' + this.totalPrice.toFixed(2),
        duration: 3000
      });
    }
    this.cartList = [];
    cartItems.splice(0, cartItems.length); // Clear global cartItems
    this.calculateTotalPrice();
    // router.replaceUrl({
    //   url: 'pages/HomePage'
    // });
    console.log('结算成功，购物车已清空！');
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Text('购物车')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
        Blank()
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f6dd84')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)

      // 购物车列表
      List() {
        ForEach(this.cartList, (item: CartItem) => {
          ListItem() {
            Row() {
              Image($r(item.image))
                .width(50)
                .height(50)
                .borderRadius(5)
                .margin({ right: 5 })
              Column() {
                Text(item.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                Text(`¥${item.price.toFixed(2)}`)
                  .fontSize(16)
                  .fontColor(Color.Red)
                  .margin({ top: 5 })
              }
              Blank()
              Row() {
                // 减号
                Text('-')
                  .fontSize(24)
                  .width(30)
                  .height(30)
                  .backgroundColor(Color.Gray)
                  .fontColor(Color.White)
                  .borderRadius(15)
                  .textAlign(TextAlign.Center)
                  .onClick(() => this.decreaseQuantity(item.id))
                // 数量
                Text(`${item.quantity}`)
                  .fontSize(18)
                  .margin({ left: 10, right: 10 })
                // 加号
                Text('+')
                  .fontSize(24)
                  .width(30)
                  .height(30)
                  .backgroundColor(Color.Green)
                  .fontColor(Color.White)
                  .borderRadius(15)
                  .textAlign(TextAlign.Center)
                  .onClick(() => this.increaseQuantity(item.id))
                // 删除
                Button('删除')
                  .width(60)
                  .height(30)
                  .borderRadius(8)
                  .backgroundColor(Color.Red)
                  .fontColor(Color.White)
                  .fontSize(14)
                  .margin({ left: 10 })
                  .onClick(() => this.deleteItem(item.id))
              }
            }
            .width('100%')
            .padding(10)
            .backgroundColor(Color.White)
            .borderRadius(10)
            .margin({ bottom: 10 })
            .shadow({
              radius: 5,
              color: Color.Gray,
              offsetX: 0,
              offsetY: 2
            })
          }
        })
      }
      .width('100%')
      .layoutWeight(1) // 占据剩余空间
      .padding(15)

      // 底部结算区域
      Row() {
        Text(`总计: ¥${this.totalPrice.toFixed(2)}`)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
        Blank()
        Button('结算')
          .width(100)
          .height(40)
          .fontSize(18)
          .fontColor(Color.White)
          .backgroundColor(Color.Orange)
          .borderRadius(8)
          .onClick(() => this.checkout())
      }
      .width('100%')
      .height(60)
      .backgroundColor('#f6dd84')
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

export default CartPage;


