package com.example.demo.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Value("${product.images.path}")
    private String uploadDir;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/images/products/**")
                .addResourceLocations("file:" + uploadDir);
    }

    @Autowired
    AuthInterceptor authInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(authInterceptor)
                .addPathPatterns(
                        "/trang-chu/hoa-don-khach-hang",
                        "/trang-chu/hoa-don-chi-tiet-kh",
                        "/trang-chu/sua-thong-tin",
                        "/trang-chu/thong-tin-khach-hang",
                        "/trang-chu/thanh-toan-mua-ngay",
                        "/ban-hang/ban-hang",
                        "/nhan-vien/index"
                )
                .excludePathPatterns(
                        "/dang-nhap/login",
                        "dang-nhap/logout",
                        "/css/**",
                        "/js/**"
                );
    }
}