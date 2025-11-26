package com.example.njuhelper.repository;

import com.example.njuhelper.po.Product;
import org.springframework.data.jpa.repository.JpaRepository;



public interface ProductRepository extends JpaRepository<Product,Integer> {
    Product findByTitle(String title);


}
