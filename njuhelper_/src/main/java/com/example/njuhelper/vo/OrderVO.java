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
    private Address information;
    private BigDecimal total_amount;
    private String payment_method;
    private Timestamp createTime;
    private boolean seller_check;
    private boolean buyer_check;
    private String status;


    public Order toPO(){
        Order order = new Order();
        order.setOrderId(this.order_id);
        order.setQuantity(this.quantity);
        order.setAddress(this.information);
        order.setTotalAmount(this.total_amount);
        order.setPaymentMethod(this.payment_method);
        order.setStatus(this.status);
        return order;
    }
}
