import router from '@ohos.router';

@Component
export struct BottomNavBar {
  @State activeIndex: number = 0;

  build() {
    Row() {
      // 首页
      Column() {
        Image($r('app.media.startIcon'))
          .width(28)
          .height(28)
        Text('首页')
          .fontSize(14)
          .fontColor(this.activeIndex === 0 ? Color.Blue : Color.Gray)
      }
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        this.activeIndex = 0;
        router.replaceUrl({ url: 'pages/HomePage' });
      })
      .layoutWeight(1)

      // 购物车
      Column() {
        Image($r('app.media.startIcon'))
          .width(28)
          .height(28)
        Text('购物车')
          .fontSize(14)
          .fontColor(this.activeIndex === 1 ? Color.Blue : Color.Gray)
      }
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        this.activeIndex = 1;
        router.replaceUrl({ url: 'pages/CartPage' });
      })
      .layoutWeight(1)

      // 我的
      Column() {
        Image($r('app.media.startIcon'))
          .width(28)
          .height(28)
        Text('我的')
          .fontSize(14)
          .fontColor(this.activeIndex === 2 ? Color.Blue : Color.Gray)
      }
      .alignItems(HorizontalAlign.Center)
      .onClick(() => {
        console.info("点击我的按钮了");
        this.activeIndex = 2;
        router.replaceUrl({ url: 'pages/ProfilePage' });
      })
      .layoutWeight(1)
    }
    .width('100%')
    .height(60)
    .backgroundColor(Color.White)
    .border({ width: { top: 1 }, color: Color.Gray })
    .alignItems(VerticalAlign.Center)
  }
}
export default BottomNavBar;