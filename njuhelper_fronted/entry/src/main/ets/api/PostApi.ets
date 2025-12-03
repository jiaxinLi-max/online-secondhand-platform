import http from '@ohos.net.http';
import { HttpUtil } from '../utils/HttpUtil';
import { ApiResponse } from '../model/Response';
import { Post, PostRequest } from '../model/Post'; // 导入我们之前定义的 Post 模型

const PRODUCT_PATH: string = '/api/products';

export class PostApi {

  // 1. 获取商品列表
  // 方法: GET /api/products
  static async getProductList(): Promise<ApiResponse<Post[]>> {
    return HttpUtil.request<ApiResponse<Post[]>>(
      PRODUCT_PATH,
      http.RequestMethod.GET
    );
  }

  // 2. 获取指定商品信息
  // 方法: GET /api/products/{id}
  static async getProductDetail(id: string): Promise<ApiResponse<Post>> {
    return HttpUtil.request<ApiResponse<Post>>(
      `${PRODUCT_PATH}/${id}`,
      http.RequestMethod.GET
    );
  }

  // 3. 增加商品
  // 方法: POST /api/products
  static async createProduct(post: PostRequest): Promise<ApiResponse<Post>> {
    return HttpUtil.request<ApiResponse<Post>>(
      PRODUCT_PATH,
      http.RequestMethod.POST,
      post
    );
  }

  // 4. 更新商品信息
  // 方法: PUT /api/products
  static async updateProduct(post: PostRequest): Promise<ApiResponse<string>> {
    // PUT 请求体包含完整的更新数据
    return HttpUtil.request<ApiResponse<string>>(
      PRODUCT_PATH,
      http.RequestMethod.PUT,
      post
    );
  }

  // 5. 删除商品
  // 方法: DELETE /api/products/{id}
  static async deleteProduct(id: string): Promise<ApiResponse<string>> {
    return HttpUtil.request<ApiResponse<string>>(
      `${PRODUCT_PATH}/${id}`,
      http.RequestMethod.DELETE
    );
  }
}