// model/Post.ets

/**
 * 帖子（商品）数据模型
 * 对应后端 /api/products 接口返回的数据结构。
 */
export interface Post {
  id: string;            // 商品/帖子ID
  userId: number;        // 用户ID
  title: string;         // 商品名称/标题
  price: number;         // 商品价格 (对应后端 BigDecimal，前端使用 number)
  description?: string;  // 商品描述 (可选)
  cover?: string[];      // 封面图片URLs (可选)
  detail?: string;       // 商品详细说明 (可选)
}

/**
 * 创建/更新帖子时的请求体数据模型
 */
export interface PostRequest {
  id?: string;                       // 更新时需提供
  userId: number;                    // 用户ID
  title: string;                     // 商品名称/标题
  price: number;                     // 商品价格
  description?: string;              // 商品描述 (可选)
  cover?: string[];                  // 封面图片URLs (可选)
  detail?: string;                   // 商品详细说明 (可选)
  specificationsSet?: Set<string>;   // 商品规格说明集合 (增加商品时可选)
}