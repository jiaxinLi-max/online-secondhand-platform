package com.example.njuhelper.po;

import com.example.njuhelper.vo.OrderVO;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import javax.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Date;

@Getter
@Setter
@NoArgsConstructor
@Table(name = "orders")
@Entity
public class Order {
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Id
    @Column(name = "order_id")
    private Integer orderId;


    @ManyToOne
    @JoinColumn(name = "seller_id", nullable = false)
    private Account seller;

    @ManyToOne
    @JoinColumn(name = "buyer_id", nullable = false)
    private Account buyer;

    @ManyToOne
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    @Basic
    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    @Basic
    @Column(name = "total_amount", nullable = false, precision = 10, scale = 2)
    private BigDecimal totalAmount;

    @Embedded
    private Address address;

    @Basic
    @Column(name = "payment_method", length = 50)
    private String paymentMethod;

    @Basic
    @Column(name = "status", length = 20)
    private String status = "PENDING";

    @Column(name = "create_time", columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
    private Timestamp createTime = new Timestamp(System.currentTimeMillis());

    @Column(name = "lock_time")
    private Date lockTime;

    @Column(name = "pay_time")
    private String payTime;

    @Basic
    @Column(name = "buyer_check", nullable = false)
    private Boolean buyerCheck = false;

    @Basic
    @Column(name = "seller_check", nullable = false)
    private Boolean sellerCheck = false;


    public OrderVO toVO(){
        OrderVO orderVO = new OrderVO();
        orderVO.setOrder_id(this.orderId);
        orderVO.setSeller_id(this.seller.getId());
        orderVO.setBuyer_id(this.buyer.getId());
        orderVO.setProduct_id(this.product.getId());
        orderVO.setQuantity(this.quantity);
        orderVO.setTotal_amount(this.totalAmount);
        orderVO.setInformation(this.address);
        orderVO.setPayment_method(this.paymentMethod);
        orderVO.setStatus(this.status);
        orderVO.setCreateTime(this.createTime);
        return orderVO;
    }
}
