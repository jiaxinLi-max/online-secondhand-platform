package com.example.njuhelper;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class NjuHelperApplication {

    public static void main(String[] args) {
        SpringApplication.run(NjuHelperApplication.class, args);
    }
}
