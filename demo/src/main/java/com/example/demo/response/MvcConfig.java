package com.example.demo.response;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.io.File;

@Configuration
public class MvcConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Lấy absolute path
        String absolutePath = new File("uploads").getAbsolutePath();

        System.out.println("Configuring static resources...");
        System.out.println("Handler: /uploads/**");
        System.out.println("Location: file:" + absolutePath + "/");

        registry.addResourceHandler("/uploads/**") //ánh xạ
                .addResourceLocations("file:" + absolutePath + "/");
    }
}
