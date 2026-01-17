import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { Order, OrderItem } from '../common/Data';
import { BASE_URL } from '../config'; // 引入配置

// --- 接口定义 ---

// 1. API返回的订单结构 (兼容 snake_case 和 camelCase)
interface ApiOrder {
  order_id: string;
  buyer_id: string;
  seller_id: string;
  product_id: string;
  quantity: number;
  total_amount: number;
  create_time: string; // 后端可能返回这个
  createTime?: string; // 或者这个
  status: string;
  buyer_check: number;
  seller_check: number;
}

// 2. 本地 UI 订单结构，继承自 Common 的 Order
interface UiOrder extends Order {
  buyerCheck: number;
  sellerCheck: number;
  originalStatus: string;
}

// 3. 后端通用响应结构
class ServerResponse<T> {
  code: number | string = 0;
  msg: string = "";
  data: T | null = null;
}

// 4. 用户信息结构
interface AccountData {
  id: number;
  username: string;
  name: string;
}

// 5. 商品简要信息结构
interface ProductInfo {
  id: number | string;
  title: string;
  price: number;
  cover: string[];
}

// 6. 扩展 OrderItem 以支持图片
interface OrderItemWithCover extends OrderItem {
  cover?: string[];
}

@Entry
@Component
struct OrdersPage {
  // 一级 Tab: 买家/卖家
  @State currentTab: 'buyer' | 'seller' = 'buyer';
  // 二级 Tab: 进行中/已完成
  @State subTab: 'ongoing' | 'completed' = 'ongoing';

  @State buyerOrders: UiOrder[] = [];
  @State sellerOrders: UiOrder[] = [];
  @State isLoading: boolean = false;

  // 用户状态
  @State currentUserId: number = AppStorage.Get<number>('currentUserId') || 0;
  @State currentUsername: string = AppStorage.Get<string>('currentUsername') || '';
  private token: string = AppStorage.Get<string>('token') || '';

  // 辅助方法: 格式化时间
  formatTime(timeStr: string | undefined): string {
    if (!timeStr) return '未知时间';
    try {
      const date = new Date(timeStr);
      if (isNaN(date.getTime())) return timeStr; // 如果解析失败，返回原字符串

      const year = date.getFullYear();
      const month = (date.getMonth() + 1).toString().padStart(2, '0');
      const day = date.getDate().toString().padStart(2, '0');
      const hours = date.getHours().toString().padStart(2, '0');
      const minutes = date.getMinutes().toString().padStart(2, '0');

      return `${year}-${month}-${day} ${hours}:${minutes}`;
    } catch (e) {
      return timeStr;
    }
  }

  // 监听用户更新
  onUserUpdated() {
    this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
    if (this.hasUser()) {
      this.loadOrdersData();
    }
  }

  hasUser(): boolean {
    return this.currentUserId > 0;
  }

  // --- 核心逻辑：获取当前展示的订单列表 ---
  getCurrentDisplayOrders(): UiOrder[] {
    const sourceList = this.currentTab === 'buyer' ? this.buyerOrders : this.sellerOrders;

    return sourceList.filter(order => {
      // 判断订单是否已完成 (双方都确认)
      const isCompleted = (order.buyerCheck === 1 && order.sellerCheck === 1);

      if (this.subTab === 'completed') {
        return isCompleted;
      } else {
        return !isCompleted;
      }
    });
  }

  build() {
    Column() {
      // 1. 顶部标题栏
      Row() {
        Text('订单管理')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
      }
      .width('100%')
      .height(56)
      .backgroundColor('#f6dd84') // 主题色
      .alignItems(VerticalAlign.Center)
      .padding({ left: 15 })

      // 2. 一级标签栏 (我买到的 / 我卖出的)
      Row() {
        this.TabItem('我买到的', 'buyer', $r('app.media.snackIcon'))
        this.TabItem('我卖出的', 'seller', $r('app.media.snackIcon'))
      }
      .backgroundColor(Color.White)
      .width('100%')
      .padding({ top: 10, bottom: 5 })

      // --- 分割线 ---
      Divider()
        .vertical(false)
        .strokeWidth(1)
        .color('#F0F0F0')
        .width('100%')

      // 3. 二级标签栏 (进行中 / 已完成)
      Row() {
        this.SubTabItem('进行中', 'ongoing')
        this.SubTabItem('已完成', 'completed')
      }
      .width('100%')
      .backgroundColor(Color.White)
      .padding({ top: 10, bottom: 10 }) // 增加内边距
      .justifyContent(FlexAlign.SpaceEvenly)

      // 4. 内容区域
      // --- 背景色根据 subTab 变化 ---
      Column() {
        if (!this.hasUser()) {
          this.renderLoginHint();
        } else if (this.isLoading) {
          Column() {
            LoadingProgress().width(40).height(40).color(Color.Blue)
            Text('正在加载订单...').fontSize(16).fontColor(Color.Gray).margin({ top: 10 })
          }
          .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
        } else {
          // 使用封装的 Getter 获取过滤后的列表
          this.renderOrderList(this.getCurrentDisplayOrders());
        }
      }
      .width('100%')
      .layoutWeight(1)
      // 动态背景色: 进行中为 #F5F5F5, 已完成为稍深的 #EEEEEE
      .backgroundColor(this.subTab === 'ongoing' ? '#F5F5F5' : '#EEEEEE')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  // --- UI 组件封装 ---

  @Builder TabItem(title: string, tab: 'buyer' | 'seller', icon: Resource) {
    Column() {
      Image(icon).width(32).height(32).margin({ bottom: 4 })
      Text(title)
        .fontSize(16)
        .fontWeight(this.currentTab === tab ? FontWeight.Bold : FontWeight.Normal)
        .fontColor(this.currentTab === tab ? Color.Black : Color.Gray)

      // 选中指示器
      if (this.currentTab === tab) {
        Row().width(40).height(3).backgroundColor('#f6dd84').margin({ top: 4 })
      }
    }
    .layoutWeight(1)
    .onClick(() => {
      if (this.currentTab !== tab) {
        this.currentTab = tab;
        if (this.hasUser()) this.loadOrdersData();
      }
    })
  }

  @Builder SubTabItem(title: string, tag: 'ongoing' | 'completed') {
    Text(title)
      .fontSize(14)
      .fontColor(this.subTab === tag ? Color.White : '#666')
      .backgroundColor(this.subTab === tag ? '#FFB74D' : '#F0F0F0') // 选中橙色，未选中灰色
      .padding({ left: 20, right: 20, top: 6, bottom: 6 })
      .borderRadius(15)
      .onClick(() => {
        this.subTab = tag;
      })
  }

  @Builder renderLoginHint() {
    Column() {
      Text('请先登录以查看订单')
        .fontSize(18)
        .fontColor(Color.Gray)
        .margin({ top: 100 })

      if (this.currentUsername && !this.currentUserId) {
        Text(`当前检测到用户名: ${this.currentUsername}，但未获取ID`)
          .fontSize(14).fontColor(Color.Red).margin({ top: 10 })
      }

      Button('刷新状态 / 同步信息')
        .margin({ top: 20 })
        .onClick(() => {
          this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
          this.token = AppStorage.Get<string>('token') || '';

          if (this.currentUserId <= 0 && this.currentUsername) {
            promptAction.showToast({ message: '正在同步用户信息...' });
            this.fetchCurrentUserProfile();
          } else if (this.hasUser()) {
            this.loadOrdersData();
            promptAction.showToast({ message: '状态已更新' });
          } else {
            promptAction.showToast({ message: '未检测到登录信息' });
          }
        })
    }
    .width('100%').layoutWeight(1).alignItems(HorizontalAlign.Center)
  }

  @Builder renderOrderList(orders: UiOrder[]) {
    if (orders.length === 0) {
      Column() {
        Image($r('app.media.snackIcon')).width(80).height(80).opacity(0.3).margin({ bottom: 10 })
        Text('暂无相关订单')
          .fontSize(16)
          .fontColor(Color.Gray)
        Button('刷新')
          .margin({ top: 20 })
          .backgroundColor('#E0E0E0')
          .fontColor(Color.Black)
          .height(36)
          .onClick(() => this.loadOrdersData())
      }
      .width('100%').layoutWeight(1).justifyContent(FlexAlign.Center)
    } else {
      List() {
        ForEach(orders, (order: UiOrder) => {
          ListItem() {
            Column() {
              // 订单头部
              Row() {
                // --- 使用格式化后的时间 ---
                Text(`时间: ${order.time}`).fontSize(12).fontColor(Color.Gray)
                Blank()
                Text(this.getOrderStatusText(order))
                  .fontSize(14)
                  .fontColor('#FF9800')
                  .fontWeight(FontWeight.Medium)
              }
              .width('100%')
              .padding({ bottom: 10, left: 15, right: 15, top: 15 })
              .border({ width: { bottom: 1 }, color: '#F0F0F0' })

              // 商品列表
              ForEach(order.items, (item: OrderItem) => {
                Row() {
                  Image(
                    (item as OrderItemWithCover).cover && (item as OrderItemWithCover).cover!.length > 0
                      ? (item as OrderItemWithCover).cover![0]
                      : $r('app.media.default_detail')
                  )
                    .width(70)
                    .height(70)
                    .objectFit(ImageFit.Cover)
                    .borderRadius(6)
                    .backgroundColor('#f0f0f0')
                    .margin({ right: 12 })

                  Column() {
                    Text(item.name)
                      .fontSize(16)
                      .fontColor(Color.Black)
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .margin({ bottom: 4 })

                    Row() {
                      Text(`¥${item.price.toFixed(2)}`)
                        .fontSize(16)
                        .fontWeight(FontWeight.Bold)
                        .fontColor(Color.Red)
                      Blank()
                      Text(`x${item.quantity}`)
                        .fontSize(14)
                        .fontColor(Color.Gray)
                    }
                    .width('100%')
                  }
                  .layoutWeight(1)
                  .alignItems(HorizontalAlign.Start)
                }
                .width('100%')
                .padding(15)
              })

              // 底部合计与操作栏
              Row() {
                Text(`总计: ¥${order.total.toFixed(2)}`)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)

                Blank()

                // --- 状态操作按钮 ---
                this.renderActionButtons(order)
              }
              .width('100%')
              .padding({ left: 15, right: 15, bottom: 15, top: 5 })
              .alignItems(VerticalAlign.Center)
            }
            .backgroundColor(Color.White)
            .borderRadius(12)
            .margin({ left: 12, right: 12, bottom: 12 })
            .shadow({ radius: 4, color: 'rgba(0,0,0,0.05)', offsetY: 2 })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
  }

  // 获取订单状态文案
  getOrderStatusText(order: UiOrder): string {
    if (order.buyerCheck === 1 && order.sellerCheck === 1) {
      return "交易成功";
    }
    if (this.currentTab === 'buyer') {
      if (order.buyerCheck === 0) return "待收货";
      if (order.buyerCheck === 1 && order.sellerCheck === 0) return "等待卖家确认";
    } else {
      if (order.sellerCheck === 0) return "待发货/确认";
      if (order.sellerCheck === 1 && order.buyerCheck === 0) return "等待买家确认";
    }
    return "进行中";
  }

  // --- 操作按钮逻辑 ---
  @Builder renderActionButtons(order: UiOrder) {
    if (order.buyerCheck === 1 && order.sellerCheck === 1) {
      // 已完成
      Text('已完成')
        .fontSize(14)
        .fontColor(Color.Gray)
        .backgroundColor('#F5F5F5')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .borderRadius(14)
    } else {
      if (this.currentTab === 'buyer') {
        // 买家视角
        if (order.buyerCheck === 0) {
          Button('确认收货')
            .height(32)
            .fontSize(14)
            .backgroundColor(Color.Red)
            .onClick(() => this.updateOrderStatus(order.id, 'buyer'))
        } else {
          Text('等待卖家确认')
            .fontSize(14)
            .fontColor('#FF9800')
        }
      } else {
        // 卖家视角
        if (order.sellerCheck === 0) {
          Button('确认交货')
            .height(32)
            .fontSize(14)
            .backgroundColor(Color.Blue)
            .onClick(() => this.updateOrderStatus(order.id, 'seller'))
        } else {
          Text('等待买家确认')
            .fontSize(14)
            .fontColor('#FF9800')
        }
      }
    }
  }

  // --- 逻辑处理区域 ---

  aboutToAppear() {
    this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
    this.currentUsername = AppStorage.Get<string>('currentUsername') || '';
    this.token = AppStorage.Get<string>('token') || '';

    if (this.hasUser()) {
      this.loadOrdersData();
    } else if (this.currentUsername && this.token) {
      this.fetchCurrentUserProfile();
    }
  }

  // 更新订单状态 API
  async updateOrderStatus(orderId: number, role: 'buyer' | 'seller') {
    const httpRequest = http.createHttp();
    const endpoint = role === 'buyer'
      ? `/orders/${orderId}/checkByBuyer`
      : `/orders/${orderId}/checkBySeller`;

    const url = `${BASE_URL}${endpoint}`;

    try {
      promptAction.showToast({ message: "正在提交请求..." });

      const res = await httpRequest.request(url, {
        method: http.RequestMethod.PUT,
        header: {
          'token': this.token,
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        promptAction.showToast({ message: "操作成功" });
        this.loadOrdersData();
      } else {
        promptAction.showToast({ message: `操作失败: ${res.responseCode}` });
      }
    } catch (e) {
      console.error('状态更新异常:', JSON.stringify(e));
      promptAction.showToast({ message: "网络请求失败" });
    } finally {
      httpRequest.destroy();
    }
  }

  // 加载订单列表
  async loadOrdersData() {
    if (!this.hasUser()) return;

    this.isLoading = true;
    const isBuyer = this.currentTab === 'buyer';
    const httpRequest = http.createHttp();

    const endpoint = isBuyer
      ? `/orders/search/mybuy/${this.currentUserId}`
      : `/orders/search/mysell/${this.currentUserId}`;

    const url = `${BASE_URL}${endpoint}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'token': this.token,
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING,
        connectTimeout: 10000,
        readTimeout: 10000
      });

      if (res.responseCode === 200) {
        const response = JSON.parse(res.result as string) as ServerResponse<ApiOrder[]>;
        if ((response.code == 200 || response.code == "200") && response.data) {
          const uiOrders = await this.transformApiOrdersToUiOrders(response.data);
          if (isBuyer) this.buyerOrders = uiOrders;
          else this.sellerOrders = uiOrders;
        } else {
          if (isBuyer) this.buyerOrders = [];
          else this.sellerOrders = [];
        }
      } else {
        if (res.responseCode === 401) {
          promptAction.showToast({ message: "登录已过期，请重新登录" });
        }
      }
    } catch (e) {
      promptAction.showToast({ message: "加载订单失败" });
    } finally {
      httpRequest.destroy();
      this.isLoading = false;
    }
  }

  // 数据转换
  async transformApiOrdersToUiOrders(apiOrders: ApiOrder[]): Promise<UiOrder[]> {
    const promises = apiOrders.map(async (apiOrder) => {
      let productName = "商品信息";
      let productPrice = 0;
      let productCover: string[] = [];

      try {
        const productInfo = await this.fetchProductDetail(apiOrder.product_id);
        if (productInfo) {
          productName = productInfo.title;
          productPrice = productInfo.price;
          if (productInfo.cover && productInfo.cover.length > 0) {
            productCover = productInfo.cover;
          }
        }
      } catch (e) { }

      const item: OrderItemWithCover = {
        id: Number(apiOrder.product_id),
        name: productName,
        quantity: apiOrder.quantity,
        price: productPrice > 0 ? productPrice : (apiOrder.total_amount / (apiOrder.quantity || 1)),
        cover: productCover
      };

      // --- 时间安全处理 ---
      const rawTime = apiOrder.create_time || apiOrder.createTime;
      const formattedTime = this.formatTime(rawTime);

      const uiOrder: UiOrder = {
        id: Number(apiOrder.order_id),
        time: formattedTime, // 使用格式化后的时间
        total: apiOrder.total_amount,
        items: [item],
        buyerCheck: apiOrder.buyer_check || 0,
        sellerCheck: apiOrder.seller_check || 0,
        originalStatus: apiOrder.status
      };
      return uiOrder;
    });
    return Promise.all(promises);
  }

  // 获取商品详情
  async fetchProductDetail(productId: string): Promise<ProductInfo | null> {
    if (!productId) return null;
    const httpRequest = http.createHttp();
    const url = `${BASE_URL}/products/${productId}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING
      });
      if (res.responseCode === 200) {
        const response = JSON.parse(res.result as string) as ServerResponse<ProductInfo>;
        if ((response.code == 200 || response.code == "200") && response.data) {
          return response.data;
        }
      }
    } catch (e) { } finally {
      httpRequest.destroy();
    }
    return null;
  }

  // 补全用户信息
  async fetchCurrentUserProfile() {
    const httpRequest = http.createHttp();
    const url = `${BASE_URL}/accounts/${this.currentUsername}`;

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
          this.loadOrdersData();
        }
      }
    } catch (e) { } finally {
      httpRequest.destroy();
    }
  }
}

export default OrdersPage;
