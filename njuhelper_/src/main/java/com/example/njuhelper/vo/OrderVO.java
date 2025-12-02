package com.example.njuhelper.vo;

import com.example.njuhelper.po.Address;
import com.example.njuhelper.po.Order;
import com.example.njuhelper.repository.AccountRepository;
import com.example.njuhelper.repository.ProductRepository;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.beans.factory.annotation.Autowired;

import java.math.BigDecimal;
import java.sql.Timestamp;

@Getter
@Setter
@NoArgsConstructor
public class OrderVO {
    private Integer orderId;
    private Integer sellerId;
    private Integer buyerId;
    private Integer productId;
    private Integer quantity;
    private Address shippingAddress;
    private BigDecimal totalAmount;
    private String paymentMethod;
    private Timestamp createTime;
    private String status;

    @Autowired
    AccountRepository accountRepository;

    @Autowired
    ProductRepository productRepository;

    public Order toPO(){
        Order order = new Order();
        order.setOrderId(this.orderId);
        order.setBuyer(accountRepository.findById(this.buyerId).get());
        order.setSeller(accountRepository.findById(this.sellerId).get());
        order.setProduct(productRepository.findById(productId).get());
        order.setQuantity(this.quantity);
        order.setAddress(this.shippingAddress);
        order.setTotalAmount(this.totalAmount);
        order.setPaymentMethod(this.paymentMethod);
        order.setStatus(this.status);
        return order;
    }
}
