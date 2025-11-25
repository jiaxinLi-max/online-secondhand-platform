package com.example.njuhelper.repository;

import com.example.njuhelper.po.Product;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product,Integer> {
    Product findByTitle(String title);
    List<Product> findAllByOrderByRateDesc();
    List<Product> findByTitleContainingIgnoreCase(String title);

}
