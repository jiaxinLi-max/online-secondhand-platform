package com.example.njuhelper.service;

import com.example.njuhelper.vo.OrderVO;

import javax.persistence.criteria.CriteriaBuilder;
import java.util.Map;

public interface OrderService {
    OrderVO createOrder(OrderVO orderVO);

    Map<String, Object> payOrder(Integer orderId) throws Exception;

    void updateOrderStatus(Integer orderId, String alipayTradeNo, String payTime);
}
