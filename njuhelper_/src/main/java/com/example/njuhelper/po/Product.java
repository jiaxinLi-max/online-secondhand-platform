package com.example.njuhelper.po;



import com.example.njuhelper.vo.ProductVO;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;


//用来和数据库进行交互
@Getter
@Setter
@NoArgsConstructor
@Entity
public class Product {

    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Id
    @Column(name="id",nullable = false)
    private Integer id;

    @Basic
    @Column(name="user_id",nullable = false)
    private Integer userId;//关联用户id

    @Basic
    @Column(name="title",nullable = false)
    private String title;

    @Basic
    @Column(name="price",nullable = false)
    private BigDecimal price;

    @Basic
    @Column(name="description")
    private String description;

    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "product_covers", joinColumns = @JoinColumn(name = "product_id"))
    @Column(name = "cover_url")
    private List<String> cover = new ArrayList<>();

    @Basic
    @Column(name = "detail")
    private String detail;

    @Basic
    @Column(name = "contact")
    private String contact;

    //和库存的关联
    @OneToOne(mappedBy = "product", cascade = CascadeType.ALL, orphanRemoval = true)
    private Stockpile stockpile;



    public ProductVO toVO(){
        ProductVO productVO=new ProductVO();
        productVO.setId(this.id);
        productVO.setUserId(this.userId);
        productVO.setPrice(this.price);
        productVO.setDetail(this.detail);
        productVO.setCover(this.cover);
        productVO.setTitle(this.title);
        productVO.setDescription(this.description);
        productVO.setContact(this.contact);

        return productVO;
    }
}

