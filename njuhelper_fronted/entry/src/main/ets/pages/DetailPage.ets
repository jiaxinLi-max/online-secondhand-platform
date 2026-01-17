import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import http from '@ohos.net.http';
import { Post } from '../model/Post';

import { BASE_URL, UPLOAD_URL } from '../config';

// 服务器响应数据结构
class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
  success: boolean = false;
}

// 路由参数接口
interface RouteParams {
  postId: string | number;
}

// 为订单信息创建类型
class OrderInformation {
  name: string = "";
  phone: string = "";
  address: string = "";
}

// 为订单请求创建类型
class OrderPayload {
  buyer_id: string = "";
  seller_id: string = "";
  product_id: string = "";
  quantity: number = 1;
  information: OrderInformation = new OrderInformation();
  payment_method: string = "ALIPAY";
}

// API响应类型
class OrderResponse {
  code: number = 0;
  data: OrderData | null = null;
  msg: string = "";
}

class OrderData {
  order_id: string = "";
}

class PaymentResponse {
  code: number = 0;
  data: PaymentData | null = null;
  msg: string = "";
}

class PaymentData {
  payment_form: string = "";
  order_id: string = "";
  total_amount: string = "";
  payment_method: string = "";
}

@Entry
@Component
struct DetailPage {
  private readonly BASE_IP: string = "http://localhost:8080";
  private readonly PRODUCTS_API_URL: string = `${BASE_URL}/products`;
  @State token: string = AppStorage.Get<string>('token') || '';
  @State postId: string = '';
  @State postDetail: Post | null = null;
  @State currentUserId: number = AppStorage.Get<number>('currentUserId') || 0;
  @State currentUsername: string = AppStorage.Get<string>('currentUsername') || '';
  @State isLoading: boolean = true;
  @State errorMessage: string = '';
  @State showCheckout: boolean = false;
  @State orderAddress: string = '';
  @State orderName: string = '';
  @State orderPhone: string = '';
  @State orderPaying: boolean = false;

  onPageShow() {
    try {
      this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
      this.token = AppStorage.Get<string>('token') || '';
      this.currentUsername = AppStorage.Get<string>('currentUsername') || '';

      const params = router.getParams() as RouteParams;
      if (params && params.postId) {
        this.postId = params.postId.toString();
        this.fetchPostDetail(this.postId);
      } else {
        this.errorMessage = '错误：未接收到有效的帖子ID。';
        this.isLoading = false;
      }
    } catch (error) {
      console.error('onPageShow error:', error);
      this.errorMessage = '页面初始化出错';
      this.isLoading = false;
    }
  }

  async fetchPostDetail(id: string) {
    this.isLoading = true;
    this.errorMessage = '';
    this.postDetail = null;

    if (!this.token) {
      this.errorMessage = '无法加载详情：请先登录';
      this.isLoading = false;
      try {
        promptAction.showToast({ message: this.errorMessage });
      } catch (error) {
        console.error('Toast error:', error);
      }
      return;
    }

    const httpRequest = http.createHttp();
    const url = `${this.PRODUCTS_API_URL}/${id}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        const responseText = res.result as string;
        const response = JSON.parse(responseText) as ServerResponse<Post>;

        if ((response.code == 200 || response.code == "200") && response.data) {
          this.postDetail = response.data;
          console.log(`成功加载商品ID: ${id}`);
        } else {
          this.errorMessage = response.msg || `获取详情失败，错误码: ${response.code}`;
          try {
            promptAction.showToast({ message: this.errorMessage });
          } catch (error) {
            console.error('Toast error:', error);
          }
        }
      } else {
        this.errorMessage = `服务器错误：${res.responseCode}`;
        try {
          promptAction.showToast({ message: this.errorMessage });
        } catch (error) {
          console.error('Toast error:', error);
        }
      }
    } catch (e) {
      this.errorMessage = '网络请求异常，无法获取详情。';
      try {
        promptAction.showToast({ message: this.errorMessage });
      } catch (error) {
        console.error('Toast error:', error);
      }
      console.error('Fetch Post Detail Error:', String(e));
    } finally {
      httpRequest.destroy();
      this.isLoading = false;
    }
  }

  handleBuyNow() {
    if (!this.postDetail) {
      try {
        promptAction.showToast({ message: "商品未加载，无法下单" });
      } catch (error) {
        console.error('Toast error:', error);
      }
      return;
    }
    this.showCheckout = true;
  }

  async confirmCheckout() {
    if (!this.orderAddress || !this.orderName || !this.orderPhone) {
      try {
        promptAction.showToast({ message: "请填写完整的收货信息" });
      } catch (error) {
        console.error('Toast error:', error);
      }
      return;
    }

    this.orderPaying = true;
    const httpRequest = http.createHttp();

    const orderInfo = new OrderInformation();
    orderInfo.name = this.orderName;
    orderInfo.phone = this.orderPhone;
    orderInfo.address = this.orderAddress;

    const orderPayload = new OrderPayload();
    orderPayload.buyer_id = '1'; //暂时修改
    orderPayload.seller_id = this.postDetail?.userId.toString() || '';
    orderPayload.product_id = this.postId;
    orderPayload.quantity = 1;
    orderPayload.information = orderInfo;
    orderPayload.payment_method = "ALIPAY";

    try {
      const fullUrl = `${BASE_URL}/orders/checkout`;
      console.log('Request URL:', fullUrl);
      console.log('Request Payload:', JSON.stringify(orderPayload));

      const res = await httpRequest.request(`${BASE_URL}/orders/checkout`, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        extraData: JSON.stringify(orderPayload),
        expectDataType: http.HttpDataType.STRING
      });

      console.log(JSON.stringify(res));

      const responseText = res.result as string;
      const json = JSON.parse(responseText) as OrderResponse;

      if (json.code == 200 && json.data && json.data.order_id) {
        const orderId = json.data.order_id;
        console.log('try to pay', orderId);

        const payRes = await httpRequest.request(`${this.BASE_IP}/api/orders/${orderId}/pay`, {
          method: http.RequestMethod.POST,
          header: { 'token': this.token },
          expectDataType: http.HttpDataType.STRING
        });

        const payResponseText = payRes.result as string;
        const payJson = JSON.parse(payResponseText) as PaymentResponse;

        console.log(JSON.stringify(payRes));

        if (payJson.code == 200) {
          try {
            promptAction.showToast({ message: "支付成功！" });
          } catch (error) {
            console.error('Toast error:', error);
          }
          this.showCheckout = false;
        } else {
          try {
            promptAction.showToast({ message: "支付失败：" + (payJson.msg || "") });
          } catch (error) {
            console.error('Toast error:', error);
          }
        }
      } else {
        try {
          promptAction.showToast({ message: "下单失败：" + (json.msg || "") });
        } catch (error) {
          console.error('Toast error:', error);
        }
      }
    } catch (e) {
      console.error("支付异常", e);
      try {
        promptAction.showToast({ message: "下单或支付异常" });
      } catch (error) {
        console.error('Toast error:', error);
      }
    } finally {
      httpRequest.destroy();
      this.orderPaying = false;
    }
  }

  @Builder DetailNavBar() {
    Row() {
      Image($r('app.media.ic_back'))
        .width(24).height(24).margin({ right: 10 })
        .onClick(() => { router.back(); })

      Text(this.postDetail?.title || '帖子详情')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Black)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%')
    .height(56)
    .padding({ left: 15, right: 15 })
    .alignItems(VerticalAlign.Center)
    .backgroundColor(Color.White)
  }

  private get isCreator(): boolean {
    return this.postDetail !== null && this.postDetail.userId === this.currentUserId;
  }

  build() {
    Column() {
      this.DetailNavBar()

      if (this.isLoading) {
        Column() {
          Text('加载中...')
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)

      } else if (this.errorMessage) {
        Column() {
          Text('加载失败：' + this.errorMessage)
            .fontColor(Color.Red)
            .fontSize(18)

          Button('返回')
            .margin({ top: 20 })
            .onClick(() => router.back())
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)

      } else if (this.postDetail) {
        Scroll() {
          Column() {
            // 1. 轮播图/封面图区域
            if (this.postDetail.cover && this.postDetail.cover.length > 0) {
              Swiper() {
                ForEach(this.postDetail.cover, (url: string) => {
                  Image(url)
                    .width('100%')
                    .aspectRatio(1)
                    .objectFit(ImageFit.Cover)
                }, (url: string) => url)
              }
              .width('100%')
              .height(360)
              .indicator(true)
              .autoPlay(true)
            } else {
              Image($r('app.media.default_detail'))
                .width('100%')
                // .aspectRatio(1)
                // .objectFit(ImageFit.Cover)
            }

            // 2. 核心信息区域：价格和标题
            Column() {
              Text(`¥ ${this.postDetail.price.toFixed(2)}`)
                .fontSize(36)
                .fontWeight(FontWeight.Bold)
                .fontColor(Color.Blue)
                .margin({ bottom: 10 })

              Text(this.postDetail.title)
                .fontSize(24)
                .fontWeight(FontWeight.Medium)
                .maxLines(2)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .margin({ bottom: 15 })

              Text(this.postDetail.description || '暂无描述')
                .fontSize(16)
                .fontColor(Color.Gray)
                .margin({ bottom: 20 })
            }
            .width('100%')
            .padding(15)
            .backgroundColor(Color.White)
            .alignItems(HorizontalAlign.Start)
            .margin({ bottom: 10 })

            // 3. 详细说明区域
            Column() {
              Text('详细信息')
                .fontSize(20)
                .fontWeight(FontWeight.Medium)
                .margin({ bottom: 10 })

              Text(this.postDetail.detail || '暂无详细说明')
                .fontSize(16)
                .lineHeight(24)
                .fontColor(Color.Black)
                .margin({ bottom: 10 })

              Text(`卖家 ID：${this.postDetail.userId}`)
                .fontSize(14)
                .fontColor(Color.Blue)
                .margin({ top: 15 })

              if (this.isCreator) {
                Text(`您是本商品的卖家（${this.currentUsername}）`)
                  .fontSize(14)
                  .fontColor(Color.Green)
                  .margin({ top: 5 })
              }
            }
            .width('100%')
            .padding(15)
            .backgroundColor(Color.White)
            .alignItems(HorizontalAlign.Start)
            .margin({ bottom: 100 })
          }
          .width('100%')
        }
        .layoutWeight(1)

        // --- 底部操作栏：在显示结算弹层时隐藏 ---
        Row() {
          if (this.isCreator) {
            // 卖家操作按钮 (可按需添加)
          } else if (!this.showCheckout) {
            Button('联系卖家')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(Color.Gray)
              .margin({ right: 10 })

            Button('立即购买')
              .layoutWeight(1)
              .height(50)
              .backgroundColor(0xF8DE75)
              .fontColor(Color.Black)
              .onClick(() => this.handleBuyNow())
          }
        }
        .width('100%')
        .padding(15)
        .backgroundColor(Color.White)
      }

      // —— 底部结算弹层 ——
      if (this.showCheckout && this.postDetail) {
        Stack() {
          // ✅ 背景遮罩
          Column()
            .width('100%')
            .height('100%')
            // .backgroundColor('#66000000')
            .onClick(() => this.showCheckout = false)

          // ✅ 底部浮层（60% 高度）
          Column() {
            // 商品信息
            Row() {
              Image(this.postDetail.cover?.[0] && this.postDetail.cover[0].length > 0
                ? this.postDetail.cover[0]
                : $r('app.media.default_detail'))
                .width(80)
                .height(80)
                .borderRadius(8)
                .backgroundColor(Color.Gray)

              Column() {
                Text(this.postDetail.title)
                  .fontSize(18)
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text(`¥${this.postDetail.price.toFixed(2)}`)
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .margin({ top: 6 })
              }
              .margin({ left: 12 })
            }
            .width('100%')
            .padding(16)

            // 收货信息输入区
            Column() {
              TextInput({ placeholder: '收货人姓名', text: this.orderName })
                .width('100%')
                .height(40)
                .backgroundColor('#F7F7F7')
                .borderRadius(20)
                .padding({ left: 16, right: 16 })
                .onChange(v => this.orderName = v)
                .margin({ bottom: 10 })

              TextInput({ placeholder: '联系电话', text: this.orderPhone })
                .width('100%')
                .height(40)
                .backgroundColor('#F7F7F7')
                .borderRadius(20)
                .padding({ left: 16, right: 16 })
                .onChange(v => this.orderPhone = v)
                .margin({ bottom: 10 })

              TextInput({ placeholder: '收货地址', text: this.orderAddress })
                .width('100%')
                .height(40)
                .backgroundColor('#F7F7F7')
                .borderRadius(20)
                .padding({ left: 16, right: 16 })
                .onChange(v => this.orderAddress = v)
            }
            .width('100%')
            .padding({ left: 16, right: 16, bottom: 10 })

            // 支付方式
            Row() {
              Row() {
                Image($r('app.media.snackIcon'))
                  .width(24).height(24)
                  .margin({ right: 8 })
                Text('支付宝支付').fontSize(16)
              }

              Blank()

              Image($r('app.media.snackIcon'))
                .width(20).height(20)
            }
            .width('100%')
            .padding({ left: 16, right: 16, top: 14, bottom: 14 })
            .backgroundColor('#F7F7F7')
            .borderRadius(10)
            .margin({ top: 10 })

            // ✅ 支付按钮
            Button(`立即支付 ¥${this.postDetail.price.toFixed(2)}`)
              .width('100%')
              .height(50)
              .margin({ top: 20, bottom: 10, left: 16, right: 16 })
              .backgroundColor(Color.Red)
              .fontColor(Color.White)
              .enabled(!this.orderPaying)
              .onClick(() => this.confirmCheckout())
          }
          .width('100%')
          .height('60%') // ✅ 底部浮层只占60%
          .backgroundColor(Color.White)
          .borderRadius({ topLeft: 16, topRight: 16 })
          .align(Alignment.Bottom) // ✅ 固定在底部
        }
        .width('100%')
        .height('100%')
        .backgroundColor($r('sys.color.dialog_outer_border_color'))  // 半透明背景
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
