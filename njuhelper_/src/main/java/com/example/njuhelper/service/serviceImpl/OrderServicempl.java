package com.example.njuhelper.service.serviceImpl;

import com.alibaba.fastjson.JSONObject;
import com.alipay.api.AlipayClient;
import com.alipay.api.DefaultAlipayClient;
import com.alipay.api.domain.AlipayFundTransUniTransferModel;
import com.alipay.api.domain.Participant;
import com.alipay.api.request.AlipayFundTransUniTransferRequest;
import com.alipay.api.request.AlipayTradePagePayRequest;
import com.alipay.api.response.AlipayFundTransUniTransferResponse;
import com.alipay.api.response.AlipayTradePagePayResponse;
import com.example.njuhelper.configure.AlipayConfig;
import com.example.njuhelper.po.Account;
import com.example.njuhelper.po.Order;
import com.example.njuhelper.repository.AccountRepository;
import com.example.njuhelper.repository.OrderRepository;
import com.example.njuhelper.repository.ProductRepository;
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
    AccountRepository accountRepository;

    @Autowired
    ProductRepository productRepository;

    @Autowired
    private AlipayConfig alipayConfig;

    @Override
    public OrderVO createOrder(OrderVO orderVO) {
        Order order = orderVO.toPO();
        log.info(orderVO.getBuyer_id().toString());
        order.setBuyer(accountRepository.findById(orderVO.getBuyer_id()).get());
        order.setSeller(accountRepository.findById(orderVO.getSeller_id()).get());
        order.setProduct(productRepository.findById(orderVO.getProduct_id()).get());
        BigDecimal totalAmount = order.getProduct().getPrice();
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

    @Override
    public Map<String, Object> transferToSeller(Integer orderId) throws Exception {
        Order order = orderRepository.findById(orderId).orElseThrow(
                () -> new NoSuchElementException("Order not found with ID: " + orderId)
        );

        // 1. 初始化 AlipayClient
        AlipayClient alipayClient = new DefaultAlipayClient(
                alipayConfig.getServerUrl(),
                alipayConfig.getAppId(),
                alipayConfig.getPrivateKey(),
                "json",
                "UTF-8",
                alipayConfig.getAlipayPublicKey(),
                "RSA2"
        );

        // 获取卖家信息，假设Order PO中的seller关联了Account PO
        // 并且 Account PO 中有存储卖家的支付宝用户ID (如 alipayUserId)
        Account seller = order.getSeller();
        if (seller == null || seller.getAlipayId() == null) {
            throw new Exception("Seller's Alipay User ID not found.");
        }

        // 2. 构建请求 Model
        AlipayFundTransUniTransferModel model = new AlipayFundTransUniTransferModel();

        // 商家侧唯一订单号，用于转账记录。建议使用新的唯一ID，与支付订单号区分。
        String transferOutBizNo = "T" + orderId + "_" + UUID.randomUUID().toString().replace("-", "");
        model.setOutBizNo(transferOutBizNo);

        //发起转账前，将商家侧单号和状态记录到订单 **
        order.setTransferOutBizNo(transferOutBizNo);
        order.setTransferStatus("TRANSFER_PENDING"); // 标记为处理中
        orderRepository.save(order);

        // 转账总金额
        model.setTransAmount(order.getTotalAmount().setScale(2).toString());

        // 业务场景：DIRECT_TRANSFER（单笔无密转账）
        model.setBizScene("DIRECT_TRANSFER");

        // 产品码：TRANS_ACCOUNT_NO_PWD（单笔无密转账到支付宝账户）
        model.setProductCode("TRANS_ACCOUNT_NO_PWD");

        // 订单标题
        model.setOrderTitle("二手交易佣金转账 - 订单ID:" + orderId);

        // 收款方信息
        Participant payeeInfo = new Participant();
        // **沙箱测试时，请替换为沙箱买家账号的 USER_ID**
        payeeInfo.setIdentity(seller.getAlipayId());
        payeeInfo.setIdentityType("ALIPAY_USER_ID"); // 建议使用支付宝用户ID
        // payeeInfo.setName(seller.getRealName()); // 可选，用于校验收款方真实姓名
        model.setPayeeInfo(payeeInfo);

        // 业务备注
        model.setRemark("二手商品交易款项转账");

        // 3. 创建 Request 并执行
        AlipayFundTransUniTransferRequest request = new AlipayFundTransUniTransferRequest();
        request.setBizModel(model);

        // 异步通知 URL：如果需要接收转账结果通知，需要设置
        // request.setNotifyUrl(alipayConfig.getTransferNotifyUrl());

        AlipayFundTransUniTransferResponse response = alipayClient.execute(request);

        Map<String, Object> resultMap = new HashMap<>();

        if (response.isSuccess()) {
            log.info("转账成功，订单ID: {}，支付宝转账单号: {}", orderId, response.getOrderId());
            //更新订单或新增转账记录，标记为已转账/已结算
            order.setTransferStatus("TRANSFER_SUCCESS");
            order.setAlipayTransferId(response.getOrderId());
            order.setTransferTime(new Timestamp(System.currentTimeMillis())); // 记录转账完成时间
            orderRepository.save(order);

            resultMap.put("status", "SUCCESS");
            resultMap.put("transferId", response.getOrderId());
        } else {
            log.error("转账失败，订单ID: {}，错误码: {}，错误信息: {}", orderId, response.getCode(), response.getSubMsg());
            //记录转账失败，并触发告警或人工处理
            order.setTransferStatus("TRANSFER_FAILED");
            orderRepository.save(order);

            resultMap.put("status", "FAILED");
            resultMap.put("code", response.getCode());
            resultMap.put("msg", response.getSubMsg());
        }

        resultMap.put("orderId", orderId);
        resultMap.put("outBizNo", transferOutBizNo);
        resultMap.put("amount", model.getTransAmount());

        return resultMap;
    }
}
