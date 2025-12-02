package com.example.njuhelper.service;

import com.example.njuhelper.vo.OrderVO;

import javax.persistence.criteria.CriteriaBuilder;
import java.util.Map;

public interface OrderService {
    OrderVO createOrder(OrderVO orderVO);

    Map<String, Object> payOrder(Integer orderId) throws Exception;

    void updateOrderStatus(Integer orderId, String alipayTradeNo, String payTime);

    /**
     * 平台向卖家发起转账（交易完成后）
     * @param orderId 订单ID
     * @return 转账结果Map
     * @throws Exception 支付宝API调用异常
     */
    Map<String, Object> transferToSeller(Integer orderId) throws Exception;
}
