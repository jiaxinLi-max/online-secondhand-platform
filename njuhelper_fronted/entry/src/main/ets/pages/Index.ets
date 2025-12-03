import CartPage from './CartPage';
import HomePage from './HomePage';
import OrdersPage from './OrdersPage';
import ProfilePage from './ProfilePage';

interface currentIndex{
  currentIndex:number;
}

@Entry
@Component
struct Index {
  @State currentIndex: number = 0;

  build() {
    Column() {
      // 主体内容
      Stack() {
        if (this.currentIndex === 0) {
          HomePage()
        } else if (this.currentIndex === 1) {
          CartPage()
        } else if (this.currentIndex === 2) {
          OrdersPage()
        } else if (this.currentIndex === 3) {
          ProfilePage()
<<<<<<< HEAD
=======
        }else if (this.currentIndex === 4) {
          ProfilePage()
>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        }
      }
      .layoutWeight(1)

      // 底部导航栏
      Row() {
        // 首页
        Column() {
          Image($r('app.media.snackIcon'))
            .width(28)
            .height(28)
          Text('首页')
            .fontSize(14)
<<<<<<< HEAD
            .fontColor(this.currentIndex === 0 ? Color.Blue : Color.Gray)
=======
            .fontColor(this.currentIndex === 0 ? Color.Orange : Color.Gray)
>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        }
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.currentIndex = 0;
        })
        .layoutWeight(1)

        // 购物车
        Column() {
          Image($r('app.media.snackIcon'))
            .width(28)
            .height(28)
          Text('购物车')
            .fontSize(14)
<<<<<<< HEAD
            .fontColor(this.currentIndex === 1 ? Color.Blue : Color.Gray)
=======
            .fontColor(this.currentIndex === 1 ? Color.Orange : Color.Gray)
>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        }
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.currentIndex = 1;
        })
        .layoutWeight(1)

        // 订单
        Column() {
          Image($r('app.media.snackIcon'))
            .width(28)
            .height(28)
          Text('订单')
            .fontSize(14)
<<<<<<< HEAD
            .fontColor(this.currentIndex === 2 ? Color.Blue : Color.Gray)
=======
            .fontColor(this.currentIndex === 2 ? Color.Orange : Color.Gray)
>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        }
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.currentIndex = 2;
        })
        .layoutWeight(1)

<<<<<<< HEAD
=======
        // 消息
        // Column() {
        //   Image($r('app.media.snackIcon'))
        //     .width(28)
        //     .height(28)
        //   Text('消息')
        //     .fontSize(14)
        //     .fontColor(this.currentIndex === 4 ? Color.Orange : Color.Gray)
        // }
        // .alignItems(HorizontalAlign.Center)
        // .onClick(() => {
        //   this.currentIndex = 4;
        // })
        // .layoutWeight(1)

>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        // 我的
        Column() {
          Image($r('app.media.snackIcon'))
            .width(28)
            .height(28)
          Text('我的')
            .fontSize(14)
<<<<<<< HEAD
            .fontColor(this.currentIndex === 3 ? Color.Blue : Color.Gray)
=======
            .fontColor(this.currentIndex === 3 ? Color.Orange : Color.Gray)
>>>>>>> e8b981df1b74fb86b67fda1e3e62a83a378589e1
        }
        .alignItems(HorizontalAlign.Center)
        .onClick(() => {
          this.currentIndex = 3;
        })
        .layoutWeight(1)
      }
      .width('100%')
      .height(60)
      .backgroundColor(Color.White)
      .border({ width: { top: 1 }, color: Color.Gray })
      .alignItems(VerticalAlign.Center)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
