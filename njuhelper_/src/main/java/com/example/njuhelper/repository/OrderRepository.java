package com.example.njuhelper.repository;

import com.example.njuhelper.po.Order;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderRepository  extends JpaRepository<Order,Integer> {
    Order findByOrderId(Integer orderId);
    List<Order> findBySeller_Id(Integer sellerId);
    List<Order> findByBuyer_Id(Integer buyerId);
}
