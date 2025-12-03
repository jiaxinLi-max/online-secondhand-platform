import router from '@ohos.router';
//导入路由模块 @ohos.router，用于实现页面之间的跳转。在用户点击 “退出登录” 按钮时，将使用该模块跳转到登录页面。
@Entry
@Component
//@Component 作为装饰器，将 ProfilePage 标记为一个组件。
struct ProfilePage {
  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Text('个人中心')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
        //Text 组件，用于显示 “个人中心” 文本，设置字体大小为 25，字体加粗，字体颜色为白色。
        Blank()//使用 Blank 组件作为占位符，用于布局调整。
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f6dd84')
      //使用 Row 组件作为导航栏的容器，设置宽度为 100%，高度为 56，背景颜色为 #f6dd84。
      .padding({ left: 15, right: 15 })
      .alignItems(VerticalAlign.Center)

      // 个人信息区域
      Column() {
        //使用 Column 组件作为个人信息区域的容器，设置宽度为 100%，并添加内边距、背景颜色、圆角、外边距和阴影效果。
        Image($r('app.media.avatar'))
          // Image 组件，显示用户的头像，通过 ('app.media.avatar') 引用资源文件。
          .width(100)
          .height(100)
          .borderRadius(50)
          .margin({ bottom: 20 })
        Text('用户名: admin') // 假设当前登录用户为admin，实际应用中应从状态管理获取
          .fontSize(20)
          .fontWeight(FontWeight.Medium)
          .margin({ bottom: 10 })
        Text('邮箱: admin@example.com') // 假设邮箱，实际应用中应从状态管理获取
          .fontSize(16)
          .fontColor(Color.Gray)
      }
      .width('100%')
      .padding(20)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .backgroundColor(Color.White)
      .borderRadius(10)
      .margin({ top: 20, bottom: 20, left: 15, right: 15 })
      .shadow({
        radius: 5,
        color: Color.Gray,
        offsetX: 0,
        offsetY: 2
      })

      Button('退出登录')
        //使用 Button 组件创建一个 “退出登录” 按钮，设置按钮的宽度、高度、字体大小、字体颜色、背景颜色和圆角。
        .width('80%')
        .height(50)
        .fontSize(18)
        .fontColor(Color.White)
        .backgroundColor(Color.Red)
        .borderRadius(8)
        //为按钮添加 onClick 事件处理函数，当用户点击按钮时，调用 router.replaceUrl 方法跳转到登录页面。
        .onClick(() => {
          router.replaceUrl({
            url: 'pages/LoginPage'
          });
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
export default ProfilePage;

//这段代码定义了一个个人中心页面组件，包含顶部导航栏、个人信息区域和退出登录按钮。用户点击退出登录按钮时，将跳转到登录页面。