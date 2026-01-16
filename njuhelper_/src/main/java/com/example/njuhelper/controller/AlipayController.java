//package com.example.njuhelper.controller;
//
//import com.alibaba.fastjson.JSONObject;
//import com.alipay.api.AlipayApiException;
//import com.alipay.api.AlipayClient;
//import com.alipay.api.DefaultAlipayClient;
//import com.alipay.api.internal.util.AlipaySignature;
//import com.alipay.api.request.AlipayTradePagePayRequest;
//import com.example.njuhelper.configure.AlipayConfig;
//import com.example.njuhelper.service.OrderService;
//import com.example.njuhelper.vo.Alipay;
//import lombok.extern.slf4j.Slf4j;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.beans.factory.annotation.Value;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.PostMapping;
//import org.springframework.web.bind.annotation.RequestMapping;
//import org.springframework.web.bind.annotation.RestController;
//
//import javax.annotation.Resource;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import java.io.IOException;
//import java.util.HashMap;
//import java.util.Map;
//import java.util.stream.Collectors;
//
//@Slf4j
//@RestController
//@RequestMapping("/alipay")
//public class AlipayController {
//    @Value("${alipay.app-id}")
//    private String appId;
//    @Value("${alipay.private-key}")
//    private String privateKey;
//    @Value("${alipay.alipay-public-key}")
//    private String alipayPublicKey;
//    @Value("${alipay.server-url}")
//    private String serverUrl;
//    @Value("${alipay.charset}")
//    private String charset;
//    @Value("${alipay.sign-type}")
//    private String signType;
//    @Value("${alipay.notify-url}")
//    private String notifyUrl;
//    @Value("${alipay.return-url}")
//    private String returnUrl;
//    private static final String FORMAT = "JSON";
//    //vvvyyv9548@sandbox.com    支付邮箱
//
//    @Autowired
//    private AlipayConfig alipayConfig;
//
//    @Resource
//    private OrderService orderService;
//
//
//    @GetMapping("/pay") //subject=xxx&traceNo=xxx&totalAmount=xxx
//    public void pay(Alipay aliPay, HttpServletResponse httpResponse) throws Exception {
//        // 1. 创建Client，通用SDK提供的Client，负责调用支付宝的API
//        AlipayClient alipayClient = new DefaultAlipayClient(serverUrl, appId,
//                privateKey, FORMAT, charset, alipayPublicKey, signType);
//        // 2. 创建 Request并设置Request参数
//        AlipayTradePagePayRequest request = new AlipayTradePagePayRequest();  // 发送请求的 Request类
//        request.setNotifyUrl(notifyUrl);
//        request.setReturnUrl(returnUrl);
//        JSONObject bizContent = new JSONObject();
//        bizContent.put("out_trade_no", aliPay.getTraceNo());  // 我们自己生成的订单编号
//        bizContent.put("total_amount", aliPay.getTotalAmount()); // 订单的总金额
//        bizContent.put("subject", aliPay.getSubject());   // 支付的名称
//        bizContent.put("product_code", "FAST_INSTANT_TRADE_PAY");  // 固定配置
//        request.setBizContent(bizContent.toString());
//        // 执行请求，拿到响应的结果，返回给浏览器
//        String form = "";
//        try {
//            form = alipayClient.pageExecute(request).getBody(); // 调用SDK生成表单
//        } catch (AlipayApiException e) {
//            e.printStackTrace();
//        }
//        httpResponse.setContentType("text/html;charset=" + charset);
//        httpResponse.getWriter().write(form);// 直接将完整的表单html输出到页面
//        httpResponse.getWriter().flush();
//        httpResponse.getWriter().close();
//    }
//    @PostMapping("/notify")  // 注意这里必须是POST接口
//    public String payNotify(HttpServletRequest request) throws Exception {
//        log.info("in notify");
//        if (request.getParameter("trade_status").equals("TRADE_SUCCESS")) {
//            System.out.println("=========支付宝异步回调========");
//            Map<String, String> params = new HashMap<>();
//            Map<String, String[]> requestParams = request.getParameterMap();
//            for (String name : requestParams.keySet()) {
//                params.put(name, request.getParameter(name));
//                // System.out.println(name + " = " + request.getParameter(name));
//            }
//            String sign = params.get("sign");
//            String content = AlipaySignature.getSignCheckContentV1(params);
//            boolean checkSignature = AlipaySignature.rsa256CheckContent(content, sign, alipayPublicKey, "UTF-8"); // 验证签名
//            // 支付宝验签
//            if (checkSignature) {
//                String outTradeNo = params.get("out_trade_no"); // 您的订单号 (包含 OrderId)
//                String alipayTradeNo = params.get("trade_no"); // 支付宝交易号
//                String payTime = params.get("gmt_payment");
//
//                String orderIdStr = outTradeNo.split("_")[0];
//                Integer orderId = Integer.valueOf(orderIdStr);
//
//                // 1. 更新订单状态为 PAID
//                orderService.updateOrderStatus(orderId, alipayTradeNo, payTime);
//
//                // 2. !!! 立即执行转账操作 !!!
//                try {
//                    Map<String, Object> transferResult = orderService.transferToSeller(orderId);
//                    log.info("即时转账尝试完成，结果: {}", transferResult);
//
//                } catch (Exception e) {
//                    log.error("订单ID {} 支付成功，但转账失败！需要人工介入！", orderId, e);
//                    // 异步通知必须尽快返回 'success'，这里的转账失败只能记录日志，不能阻止返回
//                    // 实际生产中应放入消息队列或重试机制处理。
//                }
//
//                // 验签通过 可做自己需要的操作
//                System.out.println("交易名称: " + params.get("subject"));
//                System.out.println("交易状态: " + params.get("trade_status"));
//                System.out.println("支付宝交易凭证号: " + params.get("trade_no"));
//                System.out.println("商户订单号: " + params.get("out_trade_no"));
//                System.out.println("交易金额: " + params.get("total_amount"));
//                System.out.println("买家在支付宝唯一id: " + params.get("buyer_id"));
//                System.out.println("买家付款时间: " + params.get("gmt_payment"));
//                System.out.println("买家付款金额: " + params.get("buyer_pay_amount"));
//            }
//        }
//        return "success";
//    }
//
//    @GetMapping("/returnUrl")
//    public void returnUrl(HttpServletRequest request, HttpServletResponse response)throws IOException, AlipayApiException  {
//        log.info("in returnUrl");
//        // 1. 解析支付宝回调参数（通常是 application/x-www-form-urlencoded）
//        Map<String, String> params = request.getParameterMap().entrySet().stream()
//                .collect(Collectors.toMap(Map.Entry::getKey, e -> e.getValue()[0]));
//
//        // 2. 验证支付宝签名（防止伪造请求）
//        boolean signVerified = AlipaySignature.rsaCheckV1(params, alipayConfig.getAlipayPublicKey(), "UTF-8", "RSA2");
//        if (!signVerified) {
//            response.getWriter().print("fail"); // 签名验证失败，返回 fail
//            return;
//        }
//
//        // 3. 处理业务逻辑（更新订单、减库存等）
//        String outTradeNo = params.get("out_trade_no"); // 您的订单号
//        String alipayTradeNo = params.get("trade_no"); // 支付宝交易号
//        String amount = params.get("total_amount"); // 支付金额
//        String time = params.get("timestamp");
//
//        String orderId = outTradeNo.split("_")[0];
//
//        // 更新订单状态（注意幂等性，防止重复处理）
//        orderService.updateOrderStatus(Integer.valueOf(orderId), alipayTradeNo, time);
//
//        response.getWriter().print("success");
//
//        return;
//    }
//}