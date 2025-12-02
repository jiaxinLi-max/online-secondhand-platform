package com.example.njuhelper.service.serviceImpl;

import com.alibaba.fastjson.JSONObject;
import com.alipay.api.AlipayClient;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.api.request.AlipayTradePagePayRequest;
import com.alipay.api.response.AlipayTradePagePayResponse;
import com.example.njuhelper.configure.AlipayConfig;
import com.example.njuhelper.po.Order;
import com.example.njuhelper.repository.OrderRepository;
import com.example.njuhelper.service.OrderService;
import com.example.njuhelper.vo.OrderVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.*;

@Slf4j
@Service
public class OrderServicempl implements OrderService {
    @Autowired
    OrderRepository orderRepository;

    @Autowired
    private AlipayConfig alipayConfig;

    @Override
    public OrderVO createOrder(OrderVO orderVO) {
        BigDecimal totalAmount = BigDecimal.ZERO.plus();
        Order order = orderVO.toPO();

        //校验库存
        //TODO:还没写

        order.setTotalAmount(totalAmount.multiply(BigDecimal.valueOf(order.getQuantity())));
        order.setPaymentMethod("ALIPAY");
        order.setStatus("PENDING");
        order.setCreateTime(new Timestamp(System.currentTimeMillis()));
        Date lockTime = new Date();
        order.setLockTime(lockTime);
        Order savedOrder = orderRepository.save(order);
        return savedOrder.toVO();
    }

    @Override
    public Map<String, Object> payOrder(Integer orderId) throws Exception {
        AlipayClient alipayClient = new DefaultAlipayClient(
                alipayConfig.getServerUrl(),
                alipayConfig.getAppId(),
                alipayConfig.getPrivateKey(),
                "json",
                "UTF-8",
                alipayConfig.getAlipayPublicKey(),
                "RSA2"
        );

        // 2. 创建 Request并设置Request参数
        AlipayTradePagePayRequest request = new AlipayTradePagePayRequest();  // 发送请求的 Request类
        request.setNotifyUrl(alipayConfig.getNotifyUrl());
        request.setReturnUrl(alipayConfig.getReturnUrl());


        JSONObject bizContent = new JSONObject();
        String outTradeNo = orderId + "_" + UUID.randomUUID().toString().replace("-", "");
        bizContent.put("out_trade_no", outTradeNo);  // 我们自己生成的订单编号
        bizContent.put("total_amount", orderRepository.findById(orderId).get().getTotalAmount().setScale(2).toString()); // 订单的总金额// 支付的名称
        bizContent.put("subject", "订单支付");
        bizContent.put("product_code", "FAST_INSTANT_TRADE_PAY");  // 固定配置
        request.setBizContent(bizContent.toString());

        // 执行请求，拿到响应的结果，返回给浏览器
        AlipayTradePagePayResponse paymentForm = alipayClient.pageExecute(request);

        Map<String, Object> response = new HashMap<>();
        response.put("payment_form", paymentForm);
        response.put("order_id", orderId);
        response.put("total_amount", orderRepository.findById(orderId).get().getTotalAmount());
        response.put("payment_method", "Alipay");

        return response;

    }

    @Override
    public void updateOrderStatus(Integer orderId, String alipayTradeNo, String payTime) {
        Order order = orderRepository.findById(orderId).get();
        if ("PAID".equals(order.getStatus())) {
            return; // 幂等处理
        }
        order.setStatus("PAID");
        order.setAlipayTradeNo(alipayTradeNo);
        order.setPayTime(payTime);
        log.info("status change");
        orderRepository.save(order);
    }
}
