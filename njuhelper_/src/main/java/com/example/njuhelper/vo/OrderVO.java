package com.example.njuhelper.vo;

import com.example.njuhelper.po.Address;
import com.example.njuhelper.po.Order;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.sql.Timestamp;

@Getter
@Setter
@NoArgsConstructor
public class OrderVO {
    private Integer order_id;
    private Integer seller_id;
    private Integer buyer_id;
    private Integer product_id;
    private Integer quantity;
    private Address shippingAddress;
    private BigDecimal totalAmount;
    private String payment_method;
    private Timestamp createTime;
    private String status;


    public Order toPO(){
        Order order = new Order();
        order.setOrderId(this.order_id);
        order.setQuantity(this.quantity);
        order.setAddress(this.shippingAddress);
        order.setTotalAmount(this.totalAmount);
        order.setPaymentMethod(this.payment_method);
        order.setStatus(this.status);
        return order;
    }
}
