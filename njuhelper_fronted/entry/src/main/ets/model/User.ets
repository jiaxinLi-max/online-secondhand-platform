export class UserInfo {
  id?: number = 0;
  username: string = "";
  name?: string = "";
  role?: string = "";
  avatar?: string = "";
  telephone?: string = "";
  email?: string = "";
  location?: string = "";
  password?: string = ""; // 注册/登录用
  alipayId?: string = ""; // 注册/登录用
}
export class UserInfoRequest {
  id?: number = 0;
  username: string = "";
  name?: string = "";
  role?: string = "";
  avatar?: string = "";
  telephone?: string = "";
  email?: string = "";
  location?: string = "";
  password?: string = ""; // 注册/登录用
  alipayId?: string = ""; // 注册/登录用
}
export class LoginDTO {
  username: string = "";
  password: string = "";
}