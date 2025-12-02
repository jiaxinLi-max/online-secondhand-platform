package com.example.njuhelper.po;

import com.example.njuhelper.repository.AccountRepository;
import com.example.njuhelper.vo.OrderVO;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.beans.factory.annotation.Autowired;

import javax.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Date;
import java.util.List;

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

    @Column(name = "alipay_trade_no")
    private String alipayTradeNo;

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

    @ElementCollection
    @CollectionTable(
            name = "order_address",
            joinColumns = @JoinColumn(name = "order_id")
    )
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

    /** 商家侧转账唯一订单号 (用于防止重复转账) */
    @Column(name = "transfer_out_biz_no", length = 64)
    private String transferOutBizNo;

    /** 支付宝返回的转账单号 (order_id) */
    @Column(name = "alipay_transfer_id", length = 64)
    private String alipayTransferId;

    /** 转账状态 (如 TRANSFER_PENDING, TRANSFER_SUCCESS, TRANSFER_FAILED) */
    @Column(name = "transfer_status", length = 30)
    private String transferStatus;

    /** 转账完成时间 */
    @Column(name = "transfer_time")
    private Timestamp transferTime;

    @Autowired
    AccountRepository accountRepository;

    public OrderVO toVO(){
        OrderVO orderVO = new OrderVO();
        orderVO.setOrderId(this.orderId);
        orderVO.setSellerId(this.seller.getId());
        orderVO.setBuyerId(this.buyer.getId());
        orderVO.setProductId(this.product.getId());
        orderVO.setQuantity(this.quantity);
        orderVO.setTotalAmount(this.totalAmount);
        orderVO.setShippingAddress(this.address);
        orderVO.setPaymentMethod(this.paymentMethod);
        orderVO.setStatus(this.status);
        orderVO.setCreateTime(this.createTime);
        return orderVO;
    }
}
