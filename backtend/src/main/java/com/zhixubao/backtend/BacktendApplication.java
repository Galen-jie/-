package com.zhixubao.backtend;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@Slf4j
@SpringBootApplication
public class BacktendApplication {

    public static void main(String[] args) {
        SpringApplication.run(BacktendApplication.class, args);
        log.info("智序宝后端启动完成");
    }
}
