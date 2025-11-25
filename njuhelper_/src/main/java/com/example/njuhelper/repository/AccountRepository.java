package com.example.njuhelper.repository;

import com.example.njuhelper.po.Account;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AccountRepository extends JpaRepository<Account,Integer> {
    Account findByUsername(String username);
    Account findByUsernameAndPassword(String username,String password);
}
