package com.example.njuhelper.vo;

import com.example.njuhelper.po.Product;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
public class ProductVO {
    private Integer id;          // 商品ID
    private Integer userId;//关联用户id
    private String title;       // 商品名称
    private BigDecimal price;   // 商品价格
    private String description; // 商品描述
    private List<String> cover;       // 商品封面URL
    private String detail;      // 商品详情
    private String contact;     //商家联系方式


    public Product toPO() {
        Product product = new Product();
        product.setId(this.id);
        product.setUserId(this.userId);
        product.setPrice(this.price);
        product.setDetail(this.detail);
        product.setTitle(this.title);
        product.setCover(this.cover);
        product.setDescription(this.description);
        product.setContact(this.contact);

        return product;
    }

}

