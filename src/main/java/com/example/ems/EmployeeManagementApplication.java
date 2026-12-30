package com.example.ems;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ImportResource;

/**
 * Main Application Runner
 * Imports applicationContext.xml to load XML-based Spring Beans & Configurations
 */
@SpringBootApplication
@ImportResource("classpath:applicationContext.xml")
public class EmployeeManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(EmployeeManagementApplication.class, args);
        System.out.println("==========================================================");
        System.out.println(" Employee Management System Started Successfully!");
        System.out.println(" Access Application UI: http://localhost:8080/");
        System.out.println("==========================================================");
    }
}
