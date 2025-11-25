package com.example.njuhelper.service;

import com.example.njuhelper.vo.ProductVO;

import java.util.List;

public interface ProductService {
    List<ProductVO> getAllProductInfo();

    ProductVO getProductInfo(String id);

    String updateProductInfo(ProductVO productVO);

    ProductVO addProduct(ProductVO productVO);

    String deleteProduct(String id);
}
