import http from '@ohos.net.http';
import promptAction from '@ohos.promptAction';
import { Order, OrderItem } from '../common/Data';
import { BASE_URL } from '../config';

// --- 接口定义 ---

// 1. API返回的订单结构
interface ApiOrder {
  order_id: string;
  buyer_id: string;
  seller_id: string;
  product_id: string;
  quantity: number;
  total_amount: number;
  create_time: string;
  createTime?: string;
  status: 'PENDING' | 'BUYER_CHECKED' | 'SELLER_CHECKED' | 'SUCCEED' | 'FAIL';
  buyer_check: number;
  seller_check: number;
}

// 2. 本地 UI 订单结构
interface UiOrder extends Order {
  buyerCheck: number;
  sellerCheck: number;
  status: 'PENDING' | 'BUYER_CHECKED' | 'SELLER_CHECKED' | 'SUCCEED' | 'FAIL'; // 明确类型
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
  avatar?: string;
  telephone?: string;
  email?: string;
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

// 7. 订单状态响应
interface OrderStatusResponse {
  order_id: string;
  status: string;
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
      if (isNaN(date.getTime())) return timeStr;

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

  hasUser(): boolean {
    return this.currentUserId > 0;
  }

  // 修改后的 getCurrentDisplayOrders 方法，支持"全部"/"进行中"/"已完成"/"失败"分类
  getCurrentDisplayOrders(): UiOrder[] {
    const sourceList = this.currentTab === 'buyer' ? this.buyerOrders : this.sellerOrders;

    console.info(`=== 过滤订单 ===`);
    console.info(`当前Tab: ${this.currentTab}, 子Tab: ${this.subTab}`);
    console.info(`源订单数量: ${sourceList.length}`);

    const filtered = sourceList.filter(order => {
      const status = order.status.toUpperCase(); // 兼容小写
      const isCompleted = status === 'SUCCEED';
      const isFailed = status === 'FAIL';

      switch (this.subTab) {
        case 'completed':
          return isCompleted;
        case 'ongoing':
          return !isCompleted && !isFailed;
          return true;
        default:
          return true;
      }
    });

    console.info(`过滤后订单数量: ${filtered.length}`);
    return filtered;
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
      .backgroundColor('#f6dd84')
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
      .padding({ top: 10, bottom: 10 })
      .justifyContent(FlexAlign.SpaceEvenly)

      // 4. 内容区域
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
          this.renderOrderList(this.getCurrentDisplayOrders());
        }
      }
      .width('100%')
      .layoutWeight(1)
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
      .backgroundColor(this.subTab === tag ? '#FFB74D' : '#F0F0F0')
      .padding({ left: 20, right: 20, top: 6, bottom: 6 })
      .borderRadius(15)
      .onClick(() => {
        if (this.subTab !== tag) {
          this.subTab = tag;

          // 添加这两行代码，根据当前Tab创建新数组引用，强制触发UI更新
          if (this.currentTab === 'buyer') {
            this.buyerOrders = [...this.buyerOrders];
          } else {
            this.sellerOrders = [...this.sellerOrders];
          }
        }
      })
  }


  @Builder renderLoginHint() {
    Column() {
      Text('请先登录以查看订单')
        .fontSize(18)
        .fontColor(Color.Gray)
        .margin({ top: 100 })

      Button('刷新状态')
        .margin({ top: 20 })
        .onClick(() => {
          this.currentUserId = AppStorage.Get<number>('currentUserId') || 0;
          this.currentUsername = AppStorage.Get<string>('currentUsername') || '';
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
        Text(this.subTab === 'ongoing' ? '暂无进行中的订单' : '暂无已完成的订单')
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
                Text(`时间: ${order.time}`).fontSize(12).fontColor(Color.Gray)
                Blank()
                Text(this.getOrderStatusText(order))
                  .fontSize(14)
                  .fontColor(this.getStatusColor(order))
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
        }, (order: UiOrder) => `${order.id}_${order.status}_${this.subTab}`) // 关键修改：加入subTab作为key的一部分
      }
      .width('100%')
      .layoutWeight(1)
      // 添加key以在切换tab时强制刷新整个列表
      .key(`ordersList_${this.currentTab}_${this.subTab}`)
    }
  }


  // 获取订单状态文案
  getOrderStatusText(order: UiOrder): string {
    if (order.status === 'SUCCEED') {
      return "交易成功";
    }
    if (order.status === 'FAIL') {
      return "交易失败";
    }

    // 进行中的状态
    if (this.currentTab === 'buyer') {
      if (order.status === 'PENDING' || order.status === 'SELLER_CHECKED') {
        return "待确认收货";
      }
      if (order.status === 'BUYER_CHECKED') {
        return "等待卖家确认";
      }
    } else {
      if (order.status === 'PENDING' || order.status === 'BUYER_CHECKED') {
        return "待确认交付";
      }
      if (order.status === 'SELLER_CHECKED') {
        return "等待买家确认";
      }
    }
    return "进行中";
  }

  // 获取状态颜色
  getStatusColor(order: UiOrder): string {
    if (order.status === 'SUCCEED') return '#4CAF50'; // 绿色
    if (order.status === 'FAIL') return '#F44336'; // 红色
    return '#FF9800'; // 橙色
  }

  // --- 操作按钮逻辑 ---
  @Builder renderActionButtons(order: UiOrder) {
    if (order.status === 'SUCCEED') {
      Text('已完成')
        .fontSize(14)
        .fontColor('#4CAF50')
        .backgroundColor('#E8F5E9')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .borderRadius(14)
    } else if (order.status === 'FAIL') {
      Text('已取消')
        .fontSize(14)
        .fontColor('#F44336')
        .backgroundColor('#FFEBEE')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .borderRadius(14)
    } else {
      if (this.currentTab === 'buyer') {
        // 买家视角
        if (order.status === 'PENDING' || order.status === 'SELLER_CHECKED') {
          Button('确认收货')
            .height(32)
            .fontSize(14)
            .backgroundColor('#4CAF50')
            .onClick(() => this.updateOrderStatus(order.id, 'buyer'))
        } else if (order.status === 'BUYER_CHECKED') {
          Text('等待卖家确认')
            .fontSize(14)
            .fontColor('#FF9800')
        }
      } else {
        // 卖家视角
        if (order.status === 'PENDING' || order.status === 'BUYER_CHECKED') {
          Button('确认交付')
            .height(32)
            .fontSize(14)
            .backgroundColor('#2196F3')
            .onClick(() => this.updateOrderStatus(order.id, 'seller'))
        } else if (order.status === 'SELLER_CHECKED') {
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
        // 延迟刷新，让后端状态更新
        setTimeout(() => {
          this.loadOrdersData();
        }, 500);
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
        console.info(`=== API响应 ===`);
        console.info(`Code: ${response.code}`);
        console.info(`订单数据: ${JSON.stringify(response.data)}`);

        if ((response.code == 200 || response.code == "200") && response.data) {
          const uiOrders = await this.transformApiOrdersToUiOrders(response.data);
          if (isBuyer) {
            this.buyerOrders = uiOrders;
            console.info(`买家订单数量: ${this.buyerOrders.length}`);
          } else {
            this.sellerOrders = uiOrders;
            console.info(`卖家订单数量: ${this.sellerOrders.length}`);
          }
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
      console.error('加载订单异常:', JSON.stringify(e));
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
      } catch (e) {
        console.error('获取商品详情失败:', JSON.stringify(e));
      }

      const item: OrderItemWithCover = {
        id: Number(apiOrder.product_id),
        name: productName,
        quantity: apiOrder.quantity,
        price: productPrice > 0 ? productPrice : (apiOrder.total_amount / (apiOrder.quantity || 1)),
        cover: productCover
      };

      const rawTime = apiOrder.create_time || apiOrder.createTime;
      const formattedTime = this.formatTime(rawTime);

      // 确保 status 字段正确赋值
      const uiOrder: UiOrder = {
        id: Number(apiOrder.order_id),
        time: formattedTime,
        total: apiOrder.total_amount,
        items: [item],
        buyerCheck: apiOrder.buyer_check || 0,
        sellerCheck: apiOrder.seller_check || 0,
        status: apiOrder.status // 直接使用API返回的status
      };

      console.info(`转换订单 ID=${uiOrder.id}, Status=${uiOrder.status}`);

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
    } catch (e) {
      console.error('获取商品详情异常:', JSON.stringify(e));
    } finally {
      httpRequest.destroy();
    }
    return null;
  }

  // 获取用户信息 (使用新接口)
  async fetchCurrentUserProfile() {
    if (!this.currentUsername || !this.token) {
      promptAction.showToast({ message: '缺少用户名或token' });
      return;
    }

    const httpRequest = http.createHttp();
    const url = `${BASE_URL}/accounts/${this.currentUsername}`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'token': this.token,
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        const result = JSON.parse(res.result as string) as ServerResponse<AccountData>;
        if ((result.code == 200 || result.code == "200") && result.data && result.data.id) {
          const uid = result.data.id;
          AppStorage.SetOrCreate('currentUserId', uid);
          this.currentUserId = uid;
          promptAction.showToast({ message: '用户信息同步成功' });
          this.loadOrdersData();
        } else {
          promptAction.showToast({ message: '获取用户信息失败' });
        }
      } else if (res.responseCode === 401) {
        promptAction.showToast({ message: '登录已过期' });
      }
    } catch (e) {
      console.error('获取用户信息异常:', JSON.stringify(e));
      promptAction.showToast({ message: '网络请求失败' });
    } finally {
      httpRequest.destroy();
    }
  }

  // 可选:查询订单状态 (如果需要实时状态更新)
  async fetchOrderStatus(orderId: number): Promise<string | null> {
    const httpRequest = http.createHttp();
    const url = `${BASE_URL}/orders/${orderId}/status`;

    try {
      const res = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: { 'token': this.token },
        expectDataType: http.HttpDataType.STRING
      });

      if (res.responseCode === 200) {
        const response = JSON.parse(res.result as string) as ServerResponse<OrderStatusResponse>;
        if ((response.code == 200 || response.code == "200") && response.data) {
          return response.data.status;
        }
      }
    } catch (e) {
      console.error('查询订单状态异常:', JSON.stringify(e));
    } finally {
      httpRequest.destroy();
    }
    return null;
  }
}

export default OrdersPage;
