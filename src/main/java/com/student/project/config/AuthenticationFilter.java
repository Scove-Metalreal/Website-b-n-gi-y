// File: src/main/java/com/student/project/config/AuthenticationFilter.java
package com.student.project.config;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

// Áp dụng filter cho tất cả các URL cần đăng nhập
@WebFilter(urlPatterns = { "/add-to-cart", "/checkout", "/account/*", "/wishlist" })
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false); // Lấy session, không tạo mới

        // Kiểm tra xem người dùng đã đăng nhập chưa
        boolean isLoggedIn = (session != null && session.getAttribute("account") != null);

        if (isLoggedIn) {
            // Nếu đã đăng nhập, cho phép tiếp tục
            chain.doFilter(request, response);
        } else {
            // Nếu chưa đăng nhập, lưu lại URL họ đang muốn truy cập
            String requestURI = httpRequest.getRequestURI();
            String queryString = httpRequest.getQueryString();
            if (queryString != null) {
                requestURI += "?" + queryString;
            }

            // Dùng session để lưu lại URL
            HttpSession newSession = httpRequest.getSession(); // Tạo session mới để lưu
            newSession.setAttribute("redirect-url", requestURI);

            // Chuyển hướng đến trang đăng nhập
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
        }
    }
}