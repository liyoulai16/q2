package com.ecmall;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.ecmall.mapper")
public class EcmallAdminApplication {
    
    public static void main(String[] args) {
        SpringApplication.run(EcmallAdminApplication.class, args);
    }
}
