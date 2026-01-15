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

    @PostMapping("/api/orders/checkout")
    public Response<OrderVO> checkout(@RequestBody OrderVO orderVO) {
        OrderVO order = orderService.createOrder(orderVO);
        return Response.buildSuccess(order);
    }

    @PostMapping("/api/orders/{orderId}/pay")
    public Response<Map<String, Object>> payOrder(@PathVariable Integer orderId) throws Exception{
        log.info("in");
        return Response.buildSuccess(orderService.payOrder(orderId));
    }

    @PutMapping("/api/orders/{order_id}/checkByBuyer")
    public Response<String> checkByBuyer(@PathVariable Integer orderId){
        return Response.buildSuccess(orderService.checkByBuyer(orderId));
    }

    @PutMapping("/api/orders/{order_id}/checkBySeller")
    public Response<String> checkBySeller(@PathVariable Integer orderId){
        return Response.buildSuccess(orderService.checkBySeller(orderId));
    }

    @GetMapping("/api/orders/{orderId}/status")
    public Response<Map<String, Object>> orderStatus(@PathVariable Integer orderId){
        return Response.buildSuccess(orderService.getStatus(orderId));
    }

    @GetMapping("/api/orders/search/mybuy/{buyer_id}")
    public Response<List<OrderVO>> getMyBuy(@PathVariable Integer buyer_id){
        return Response.buildSuccess(orderService.getMyBuy(buyer_id));
    }

    @GetMapping("/api/orders/search/mysell/{seller_id}")
    public Response<List<OrderVO>> getMySell(@PathVariable Integer seller_id){
        return Response.buildSuccess(orderService.getMySell(seller_id));
    }
}
