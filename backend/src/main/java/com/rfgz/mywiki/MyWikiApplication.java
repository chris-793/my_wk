package com.rfgz.mywiki;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.rfgz.mywiki.modules.*.mapper")
public class MyWikiApplication {

    public static void main(String[] args) {
        SpringApplication.run(MyWikiApplication.class, args);
    }
}
