package com.example.njuhelper.controller;

import com.auth0.jwt.JWT;
import com.example.njuhelper.po.Order;
import com.example.njuhelper.repository.OrderRepository;
import com.example.njuhelper.service.OrderService;
import com.example.njuhelper.vo.OrderVO;
import com.example.njuhelper.vo.Response;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@RestController
public class OrderController {
    @Resource
    private OrderService orderService;

    @Autowired
    OrderRepository orderRepository;

    @PostMapping("/api/order/checkout")
    public Response<OrderVO> checkout(@RequestBody OrderVO orderVO, @RequestHeader("Authorization") String token) {
        OrderVO order = orderService.createOrder(orderVO);
        return Response.buildSuccess(order);
    }

    @PostMapping("/api/orders/{orderId}/pay")
    public Response<Map<String, Object>> payOrder(@PathVariable Integer orderId) throws Exception{
        return Response.buildSuccess(orderService.payOrder(orderId));
    }

    @GetMapping("/api/orders/{orderId}/status")
    public Response<Map<String, Object>> orderStatus(@PathVariable Integer orderId){
        Order order = orderRepository.findById(orderId).get();
        Map<String, Object> res = new HashMap<>();
        res.put("status", order.getStatus());
        res.put("paidAmount", order.getTotalAmount());
        res.put("paidAt", order.getPayTime());
        return Response.buildSuccess(res);
    }
}
