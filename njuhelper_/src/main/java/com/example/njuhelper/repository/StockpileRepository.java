package com.example.njuhelper.repository;

import com.example.njuhelper.po.Stockpile;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StockpileRepository extends JpaRepository<Stockpile,Integer> {
    void deleteByProductId(Integer id);

    Stockpile findByProductId(Integer productId);
}
