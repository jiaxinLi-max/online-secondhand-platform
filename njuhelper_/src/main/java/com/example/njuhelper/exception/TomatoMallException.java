package com.example.njuhelper.exception;

/**
 * 定义Exception
 */
public class TomatoMallException extends RuntimeException {
  private final String code;

  public TomatoMallException(String message, String code) {
    super(message);
    this.code = code;
  }

  public String getCode() {
    return code;
  }

  public static TomatoMallException usernameAlreadyExists(){return new TomatoMallException("用户名已存在","000");}

  public static TomatoMallException usernameOrPasswordError(){return new TomatoMallException("用户名或密码错误","400");}

  public static TomatoMallException userNotExist(){return new TomatoMallException("用户不存在","000");}


  public static TomatoMallException notLogin(){return new TomatoMallException("未登录","401");}


}
