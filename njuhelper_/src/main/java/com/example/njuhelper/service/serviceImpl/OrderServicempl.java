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
import org.springframework.web.bind.annotation.PathVariable;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.*;
import java.util.stream.Collectors;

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
        String telephone = orderRepository.findByOrderId(orderId).getSeller().getTelephone();

        Map<String, Object> response = new HashMap<>();
        response.put("order_id", orderId);
        response.put("telephone", telephone);

        return response;
    }

    @Override
    public String checkByBuyer(Integer orderId){
        Order order = orderRepository.findByOrderId(orderId);
        order.setBuyerCheck(true);
        orderRepository.save(order);
        return "确认成功";
    }

    @Override
    public String checkBySeller(Integer orderId){
        Order order = orderRepository.findByOrderId(orderId);
        order.setSellerCheck(true);
        orderRepository.save(order);
        return "确认成功";
    }

    @Override
    public Map<String, Object> getStatus(Integer orderId){
        Order order = orderRepository.findById(orderId).get();
        Map<String, Object> res = new HashMap<>();
        if(order.getBuyerCheck() && order.getSellerCheck()){
            order.setStatus("SUCCEED");
            res.put("status", "SUCCEED");
        } else if (order.getSellerCheck()) {
            order.setStatus("SELLER_CHECKED");
            res.put("status", "SELLER_CHECKED");
        } else if (order.getBuyerCheck()) {
            order.setStatus("BUYER_CHECKER");
            res.put("status", "BUYER_CHECKER");
        }
        res.put("paidAmount", order.getTotalAmount());
        res.put("paidAt", order.getPayTime());
        orderRepository.save(order);
        return res;
    }

    @Override
    public List<OrderVO> getMyBuy(Integer buyer_id){
        List<Order> orders = orderRepository.findByBuyer_Id(buyer_id);
        List<OrderVO> res = orders.stream()
                .map(Order::toVO)
                .collect(Collectors.toList());

        return res;
    }

    @Override
    public List<OrderVO> getMySell(Integer seller_id){
        List<Order> orders = orderRepository.findBySeller_Id(seller_id);
        List<OrderVO> res = orders.stream()
                .map(Order::toVO)
                .collect(Collectors.toList());

        return res;
    }
}
