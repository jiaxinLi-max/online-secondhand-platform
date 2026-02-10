// 定义统一的接口返回结构
export class ApiResponse<T> {
  code: string = "";
  msg: string | null = null;
  // 如果 data 可能为 null，必须声明为 T | null
  data: T | null = null;
}