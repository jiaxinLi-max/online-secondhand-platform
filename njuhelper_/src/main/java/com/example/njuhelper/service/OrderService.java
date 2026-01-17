package com.example.njuhelper.service;

import com.example.njuhelper.vo.OrderVO;
import org.springframework.web.bind.annotation.PathVariable;

import javax.persistence.criteria.CriteriaBuilder;
import java.util.List;
import java.util.Map;

public interface OrderService {
    OrderVO createOrder(OrderVO orderVO);

    Map<String, Object> payOrder(Integer orderId) throws Exception;

    String checkByBuyer(@PathVariable Integer orderId);

    String checkBySeller(@PathVariable Integer orderId);


    Map<String, Object> getStatus(Integer orderId);

    List<OrderVO> getMyBuy(Integer buyer_id);

    List<OrderVO> getMySell(Integer seller_id);
}
