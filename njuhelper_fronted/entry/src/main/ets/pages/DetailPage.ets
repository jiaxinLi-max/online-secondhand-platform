import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import http from '@ohos.net.http';
import { Post } from '../model/Post';
import {BASE_URL, SERVER_IP} from '../config';

// 服务器响应数据结构
class ServerResponse<T> {
  code: string | number = "";
  msg: string | null = null;
  data: T | null = null;
  success: boolean = false;
}

// 定义后端接口文档对应的用户数据结构
interface AccountData {
  id: number;
  username: string;
  name: string;
  email?: string;
  telephone?: string;
  contact_info?: string;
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
  code: string | number = 0;
  data: OrderData | null = null;
  msg: string = "";
}

class OrderData {
  order_id: string = "";
}

// 支付响应类型
class PaymentResponse {
  code: string | number = 0;
  data: PaymentData | null = null;
  msg: string = "";
}

class PaymentData {
  order_id: string = "";
  telephone: string = "";
}

@Entry
@Component
struct DetailPage {
  private readonly BASE_IP: string = SERVER_IP;
  private readonly PRODUCTS_API_URL: string = `${this.BASE_IP}/api/products`;
  @State token: string = AppStorage.Get<string>('token') || '';
  @State postId: string = '';
  @State postDetail: Post | null = null;
  @State currentUserId: number = AppStorage.Get<number>('currentUserId') || 0;
  @State currentUsername: string = AppStorage.Get<string>('currentUsername') || '';
  @State isLoading: boolean = true;
  @State errorMessage: string = '';

  // 结算弹窗状态
  @State showCheckout: boolean = false;
  @State orderAddress: string = '';
  @State orderName: string = '';
  @State orderPhone: string = '';
  @State orderPaying: boolean = false;

  // 联系卖家弹窗状态
  @State showEmailPopup: boolean = false;
  @State sellerEmail: string = '';
  @State isContactClicked: boolean = false;

  // 支付信息确认弹窗状态
  @State showPaymentPopup: boolean = false;
  @State paymentContactInfo: string = '';

  // 判断当前用户是否为商品发布者
  private get isCreator(): boolean {
    if (!this.postDetail || !this.postDetail.userId || this.currentUserId === 0) {
      return false;
    }
    return String(this.postDetail.userId) === String(this.currentUserId);
  }

  aboutToAppear() {
    this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
    this.token = AppStorage.Get<string>('token') || '';
    this.currentUsername = AppStorage.Get<string>('currentUsername') || '';

    if (this.currentUserId === 0 && this.token && this.currentUsername) {
      this.fetchCurrentUserProfile();
    }
  }

  onPageShow() {
    try {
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

  async fetchCurrentUserProfile() {
    const httpRequest = http.createHttp();
    const url = `${this.BASE_IP}/api/accounts/${this.currentUsername}`;
    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING
      });
      if (res.responseCode === 200) {
        const result = JSON.parse(res.result as string) as ServerResponse<AccountData>;
        if ((result.code == 200 || result.code == "200") && result.data && result.data.id) {
          const uid = result.data.id;
          AppStorage.SetOrCreate('currentUserId', uid);
          this.currentUserId = uid;
        }
      }
    } catch (e) {
      console.error('补全用户信息失败:', JSON.stringify(e));
    } finally {
      httpRequest.destroy();
    }
  }

  async fetchPostDetail(id: string) {
    this.isLoading = true;
    this.errorMessage = '';
    this.postDetail = null;

    if (!this.token) {
      this.errorMessage = '无法加载详情：请先登录';
      this.isLoading = false;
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
        if ((String(response.code) === "200") && response.data) {
          this.postDetail = response.data;
        } else {
          this.errorMessage = response.msg || `获取详情失败，错误码: ${response.code}`;
        }
      } else {
        this.errorMessage = `服务器错误：${res.responseCode}`;
      }
    } catch (e) {
      this.errorMessage = '网络请求异常，无法获取详情。';
    } finally {
      httpRequest.destroy();
      this.isLoading = false;
    }
  }

  handleBuyNow() {
    if (!this.postDetail) {
      promptAction.showToast({ message: "商品未加载，无法下单" });
      return;
    }

    // --- 核心修改：点击时进行强制校验 ---
    // 即使按钮没有隐藏，点击时也必须拦截
    const sellerIdStr = String(this.postDetail.userId);
    const currentUserIdStr = String(this.currentUserId);

    if (sellerIdStr === currentUserIdStr) {
      promptAction.showToast({
        message: "这是您的商品，无法购买",
        duration: 2000
      });
      return; // 终止后续逻辑
    }
    // ----------------------------------

    if (this.currentUserId <= 0) {
      if (this.currentUsername) {
        promptAction.showToast({ message: "正在同步用户信息，请稍后重试..." });
        this.fetchCurrentUserProfile();
      } else {
        promptAction.showToast({ message: "请先登录后再进行购买" });
      }
      return;
    }
    this.showCheckout = true;
  }

  async confirmCheckout() {
    if (this.currentUserId <= 0) {
      promptAction.showToast({ message: "用户信息异常，请重新登录" });
      return;
    }

    if (!this.orderAddress || !this.orderName || !this.orderPhone) {
      promptAction.showToast({ message: "请填写完整的收货信息" });
      return;
    }

    this.orderPaying = true;
    const httpRequest = http.createHttp();

    const orderInfo = new OrderInformation();
    orderInfo.name = this.orderName;
    orderInfo.phone = this.orderPhone;
    orderInfo.address = this.orderAddress;

    const orderPayload = new OrderPayload();
    orderPayload.buyer_id = this.currentUserId.toString();
    orderPayload.seller_id = this.postDetail?.userId.toString() || '';
    orderPayload.product_id = this.postId;
    orderPayload.quantity = 1;
    orderPayload.information = orderInfo;
    orderPayload.payment_method = "ALIPAY";

    try {
      console.info("正在提交订单...");
      const res = await httpRequest.request(`${this.BASE_IP}/api/orders/checkout`, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json',
          'token': this.token
        },
        extraData: JSON.stringify(orderPayload),
        expectDataType: http.HttpDataType.STRING
      });

      const responseText = res.result as string;
      const json = JSON.parse(responseText) as OrderResponse;

      if ((json.code == 200 || json.code == "200") && json.data && json.data.order_id) {
        const orderId = json.data.order_id;
        console.info(`订单创建成功，ID: ${orderId}，开始发起支付...`);

        const payRes = await httpRequest.request(`${this.BASE_IP}/api/orders/${orderId}/pay`, {
          method: http.RequestMethod.POST,
          header: { 'token': this.token },
          expectDataType: http.HttpDataType.STRING
        });

        const payResponseText = payRes.result as string;
        const payJson = JSON.parse(payResponseText) as PaymentResponse;

        if ((payJson.code == 200 || payJson.code == "200") && payJson.data) {
          this.paymentContactInfo = payJson.data.telephone || "暂无联系方式";
          this.showCheckout = false;
          this.showPaymentPopup = true;
        } else {
          promptAction.showToast({ message: "获取支付信息失败：" + (payJson.msg || "") });
        }
      } else {
        promptAction.showToast({ message: "下单失败：" + (json.msg || "库存不足或系统错误") });
      }
    } catch (e) {
      console.error("支付流程异常", JSON.stringify(e));
      promptAction.showToast({ message: "网络或服务器异常" });
    } finally {
      httpRequest.destroy();
      this.orderPaying = false;
    }
  }

  handlePaymentComplete() {
    this.showPaymentPopup = false;
    promptAction.showToast({
      message: "您已成功购买该商品！",
      duration: 2000
    });
  }

  async handleContactSeller() {
    if (!this.postDetail || !this.postDetail.userId) {
      promptAction.showToast({ message: "无法获取卖家ID" });
      return;
    }

    // --- 补充逻辑：联系卖家也加上判断 ---
    if (String(this.postDetail.userId) === String(this.currentUserId)) {
      promptAction.showToast({ message: "这是您自己的商品" });
      return;
    }

    this.isContactClicked = true;
    const httpRequest = http.createHttp();
    try {
      const sellerId = this.postDetail.userId.toString();
      const url = `${this.BASE_IP}/api/accounts?id=${sellerId}`;
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING
      });
      if (res.responseCode === 200) {
        const responseText = res.result as string;
        const response = JSON.parse(responseText) as ServerResponse<AccountData>;
        if (String(response.code) === "200") {
          const data = response.data;
          if (data) {
            this.sellerEmail = data.email || data.contact_info || data.telephone || "该卖家未设置联系方式";
          } else {
            this.sellerEmail = "该卖家未设置联系方式";
          }
          this.showEmailPopup = true;
        } else {
          promptAction.showToast({ message: response.msg || "获取卖家信息失败" });
        }
      }
    } catch (e) {
      promptAction.showToast({ message: "无法联系卖家" });
    } finally {
      httpRequest.destroy();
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
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .layoutWeight(1)

      if (this.isCreator) {
        Text('我的商品')
          .fontSize(12)
          .fontColor(Color.White)
          .backgroundColor('#FF5722')
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .borderRadius(12)
          .margin({ left: 8 })
      }
    }
    .width('100%').height(56).padding({ left: 15, right: 15 }).alignItems(VerticalAlign.Center).backgroundColor(Color.White)
  }

  build() {
    Stack() {
      Column() {
        this.DetailNavBar()

        if (this.isLoading) {
          Column() { Text('加载中...') }.width('100%').height('100%').justifyContent(FlexAlign.Center)
        } else if (this.errorMessage) {
          Column() {
            Text('加载失败：' + this.errorMessage).fontColor(Color.Red).fontSize(18)
            Button('返回').margin({ top: 20 }).onClick(() => router.back())
          }
          .width('100%').height('100%').justifyContent(FlexAlign.Center)
        } else if (this.postDetail) {
          Scroll() {
            Column() {
              if (this.postDetail.cover && this.postDetail.cover.length > 0) {
                Swiper() {
                  ForEach(this.postDetail.cover, (url: string) => {
                    Image(url).width('100%').aspectRatio(1).objectFit(ImageFit.Cover)
                  }, (url: string) => url)
                }
                .width('100%').height(360).indicator(true).autoPlay(true)
              } else {
                Image($r('app.media.default_detail')).width('100%')
              }

              Column() {
                Text(`¥ ${this.postDetail.price.toFixed(2)}`).fontSize(36).fontWeight(FontWeight.Bold).fontColor(Color.Blue).margin({ bottom: 10 })
                Text(this.postDetail.title).fontSize(24).fontWeight(FontWeight.Medium).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ bottom: 15 })
                Text(this.postDetail.description || '暂无描述').fontSize(16).fontColor(Color.Gray).margin({ bottom: 20 })
              }
              .width('100%').padding(15).backgroundColor(Color.White).alignItems(HorizontalAlign.Start).margin({ bottom: 10 })

              Column() {
                Text('详细信息').fontSize(20).fontWeight(FontWeight.Medium).margin({ bottom: 10 })
                Text(this.postDetail.detail || '暂无详细说明').fontSize(16).lineHeight(24).fontColor(Color.Black).margin({ bottom: 10 })
                Text(`卖家 ID：${this.postDetail.userId}`).fontSize(14).fontColor(Color.Blue).margin({ top: 15 })
                if (this.isCreator) {
                  Text(`您是本商品的卖家（${this.currentUsername}）`).fontSize(14).fontColor(Color.Green).margin({ top: 5 })
                }
              }
              .width('100%').padding(15).backgroundColor(Color.White).alignItems(HorizontalAlign.Start).margin({ bottom: 100 })
            }
            .width('100%')
          }
          .layoutWeight(1)

          // 即使按钮显示，逻辑层也会拦截
          if (!this.isCreator) {
            Row() {
              if (!this.showCheckout) {
                Button('联系卖家')
                  .layoutWeight(1).height(50).backgroundColor(this.isContactClicked ? '#FFA94D' : '#F8B75D').fontColor(Color.White).margin({ right: 10 })
                  .onClick(() => this.handleContactSeller())
                Button('立即购买')
                  .layoutWeight(1).height(50).backgroundColor(0xF8DE75).fontColor(Color.Black)
                  .onClick(() => this.handleBuyNow())
              }
            }
            .width('100%').padding(15).backgroundColor(Color.White)
          }
        }
      }
      .width('100%').height('100%').backgroundColor('#F5F5F5')

      if (this.showCheckout && this.postDetail) {
        Stack() {
          Column().width('100%').height('100%').backgroundColor('#66000000').onClick(() => this.showCheckout = false)
          Column() {
            Row() {
              Image(this.postDetail.cover?.[0] && this.postDetail.cover[0].length > 0 ? this.postDetail.cover[0] : $r('app.media.default_detail')).width(80).height(80).borderRadius(8).backgroundColor(Color.Gray)
              Column() {
                Text(this.postDetail.title).fontSize(18).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                Text(`¥${this.postDetail.price.toFixed(2)}`).fontSize(22).fontWeight(FontWeight.Bold).margin({ top: 6 })
              }
              .margin({ left: 12 })
            }
            .width('100%').padding(16)

            Column() {
              TextInput({ placeholder: '收货人姓名', text: this.orderName }).width('100%').height(40).backgroundColor('#F7F7F7').borderRadius(20).padding({ left: 16, right: 16 }).onChange(v => this.orderName = v).margin({ bottom: 10 })
              TextInput({ placeholder: '联系电话', text: this.orderPhone }).width('100%').height(40).backgroundColor('#F7F7F7').borderRadius(20).padding({ left: 16, right: 16 }).onChange(v => this.orderPhone = v).margin({ bottom: 10 })
              TextInput({ placeholder: '收货地址', text: this.orderAddress }).width('100%').height(40).backgroundColor('#F7F7F7').borderRadius(20).padding({ left: 16, right: 16 }).onChange(v => this.orderAddress = v)
            }
            .width('100%').padding({ left: 16, right: 16, bottom: 10 })

            Button(`立即支付 ¥${this.postDetail.price.toFixed(2)}`)
              .width('100%').height(50).margin({ top: 20, bottom: 10, left: 16, right: 16 }).backgroundColor(Color.Red).fontColor(Color.White).enabled(!this.orderPaying)
              .onClick(() => this.confirmCheckout())
          }
          .width('100%').height('60%').backgroundColor(Color.White).borderRadius({ topLeft: 16, topRight: 16 })
        }
        .width('100%').height('100%').alignContent(Alignment.Bottom).zIndex(100)
      }

      if (this.showEmailPopup) {
        Stack() {
          Column().width('100%').height('100%').backgroundColor('#66000000').onClick(() => this.showEmailPopup = false)
          Column() {
            Text('卖家联系方式').fontSize(18).fontWeight(FontWeight.Bold).margin({ bottom: 10 })
            Text('请长按下方信息进行复制').fontSize(14).fontColor(Color.Gray).margin({ bottom: 8 })
            Text(this.sellerEmail).fontSize(18).fontColor(Color.Blue).margin({ bottom: 20 }).fontWeight(FontWeight.Medium).copyOption(CopyOptions.LocalDevice)
            Button('关闭').width('80%').height(40).backgroundColor(Color.Gray).fontColor(Color.White).onClick(() => this.showEmailPopup = false)
          }
          .padding(20).width('85%').backgroundColor(Color.White).borderRadius(12).shadow({ radius: 20, color: 'rgba(0,0,0,0.2)', offsetY: 10 })
        }
        .width('100%').height('100%').alignContent(Alignment.Center).zIndex(200)
      }

      if (this.showPaymentPopup) {
        Stack() {
          Column().width('100%').height('100%').backgroundColor('#66000000').onClick(() => this.showPaymentPopup = false)
          Column() {
            Text('请联系卖家付款').fontSize(18).fontWeight(FontWeight.Bold).margin({ bottom: 15 })
            Text('卖家联系方式/收款码：').fontSize(14).fontColor(Color.Gray).margin({ bottom: 8 })
            Text(this.paymentContactInfo).fontSize(24).fontColor(Color.Red).fontWeight(FontWeight.Bold).margin({ bottom: 20 }).copyOption(CopyOptions.LocalDevice)

            Row() {
              Button('取消').layoutWeight(1).height(40).backgroundColor('#E0E0E0').fontColor(Color.Black).margin({ right: 10 }).onClick(() => this.showPaymentPopup = false)
              Button('支付完成').layoutWeight(1).height(40).backgroundColor(Color.Green).fontColor(Color.White).onClick(() => this.handlePaymentComplete())
            }
            .width('100%')
          }
          .padding(20).width('85%').backgroundColor(Color.White).borderRadius(12).shadow({ radius: 20, color: 'rgba(0,0,0,0.2)', offsetY: 10 })
        }
        .width('100%').height('100%').alignContent(Alignment.Center).zIndex(300)
      }
    }
    .width('100%').height('100%')
  }
}
