package com.demo.config;

import org.jspecify.annotations.Nullable;
import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

/*
1. Vì cấu hình /api/* chỉ cho phép DispatcherServlet xử lý các URL bắt đầu bằng /api/ và DispatcherServlet đang nghe URL nào có tiền tố /api/
2. Lỗi trong WebConfig.java gây ra hậu quả khiến Spring chỉ quét các class trong package service
+ Spring MVC tìm @Controller ở trong com.demo.service và không tìm thấy WelcomeController nếu nó nằm đúng chuẩn ở package com.demo.controller
3. Nếu chỉ sửa lỗi 1 (Servlet Mapping) mà không sửa lỗi 2 (ComponentScan) ứng dụng khoong chạy vì sửa lỗi 1 chỉ giúp request vào được Spring, nhưng lỗi 2 khiến Spring không tìm thấy bất kỳ Controller nào để xử lý request đó
 */

public class MyWebAppInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {
    @Override
    protected Class<?> @Nullable [] getRootConfigClasses() {
        return new Class[0];
    }

    @Override
    protected Class<?> @Nullable [] getServletConfigClasses() {
        return new Class[]{WebConfig.class};
    }

    @Override
    protected String[] getServletMappings() {
        return new String[]{"/"};
    }
}
