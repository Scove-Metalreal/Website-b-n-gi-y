// File: src/main/java/com/student/project/config/AdminAuthorizationFilter.java
package com.student.project.config;

import java.io.IOException;
import com.student.project.model.User;
import com.student.project.model.User.Role;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

// Áp dụng filter cho tất cả các URL bắt đầu bằng /admin/
@WebFilter("/admin/*")
public class AdminAuthorizationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        // Lấy URL đang được yêu cầu
        String requestURI = httpRequest.getRequestURI();
        
        // Kiểm tra xem người dùng đã đăng nhập và có phải là ADMIN không
        boolean isLoggedIn = (session != null && session.getAttribute("account") != null);
        boolean isAdmin = false;
        if (isLoggedIn) {
            User user = (User) session.getAttribute("account");
            if (user.getRole() == Role.ADMIN) {
                isAdmin = true;
            }
        }

        // Cho phép truy cập vào trang login và các tài nguyên tĩnh (CSS, JS) mà không cần kiểm tra
        if (requestURI.endsWith("/admin/login") || requestURI.contains("/admin/assets/")) {
            chain.doFilter(request, response);
            return;
        }

        // Nếu đã đăng nhập và là admin, cho phép tiếp tục
        if (isAdmin) {
            chain.doFilter(request, response);
        } else {
            // Nếu không, chuyển hướng về trang đăng nhập của admin
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login");
        }
    }
}