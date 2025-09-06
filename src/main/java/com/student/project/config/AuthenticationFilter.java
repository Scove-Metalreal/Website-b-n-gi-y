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

/**
 * Lớp AuthenticationFilter thực hiện Filter để kiểm tra xem người dùng đã đăng nhập hay chưa.
 * Nó bảo vệ các tài nguyên yêu cầu người dùng phải được xác thực trước khi truy cập.
 */
// Áp dụng filter cho các URL cụ thể yêu cầu người dùng phải đăng nhập.
// Ví dụ: thêm sản phẩm vào giỏ hàng, thanh toán, trang quản lý tài khoản, danh sách yêu thích.
@WebFilter(urlPatterns = { "/add-to-cart", "/checkout", "/account/*", "/wishlist" })
public class AuthenticationFilter implements Filter {

    /**
     * Phương thức doFilter được gọi bởi container mỗi khi một yêu cầu phù hợp với pattern của filter.
     * Nó kiểm tra trạng thái đăng nhập của người dùng và chuyển hướng nếu cần.
     *
     * @param request  Đối tượng ServletRequest chứa yêu cầu từ client.
     * @param response Đối tượng ServletResponse chứa phản hồi sẽ gửi về client.
     * @param chain    Đối tượng FilterChain cho phép filter chuyển tiếp yêu cầu đến filter hoặc servlet tiếp theo trong chuỗi.
     * @throws IOException      Nếu có lỗi I/O xảy ra trong quá trình xử lý yêu cầu/phản hồi.
     * @throws ServletException Nếu có lỗi servlet xảy ra trong quá trình xử lý.
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        // Chuyển đổi đối tượng request và response sang kiểu HTTP cụ thể để truy cập các phương thức HTTP.
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // Lấy đối tượng HttpSession hiện tại. Tham số 'false' nghĩa là không tạo session mới nếu chưa có.
        HttpSession session = httpRequest.getSession(false); 

        // Kiểm tra xem người dùng đã đăng nhập hay chưa bằng cách kiểm tra thuộc tính "account" trong session.
        boolean isLoggedIn = (session != null && session.getAttribute("account") != null);

        // Nếu người dùng đã đăng nhập.
        if (isLoggedIn) {
            // Cho phép yêu cầu tiếp tục đến filter hoặc servlet tiếp theo trong chuỗi.
            chain.doFilter(request, response);
        } else {
            // Nếu người dùng chưa đăng nhập, cần lưu lại URL mà họ đang muốn truy cập
            // để có thể chuyển hướng họ trở lại sau khi đăng nhập thành công.
            String requestURI = httpRequest.getRequestURI(); // Lấy đường dẫn cơ bản của yêu cầu.
            String queryString = httpRequest.getQueryString(); // Lấy chuỗi truy vấn (query string) nếu có.
            
            // Nếu có chuỗi truy vấn, nối nó vào URI.
            if (queryString != null) {
                requestURI += "?" + queryString;
            }

            // Tạo một session (nếu chưa có hoặc đã hết hạn) để lưu trữ URL chuyển hướng.
            // Sử dụng httpRequest.getSession() mà không có tham số sẽ tạo một session mới nếu không tìm thấy.
            HttpSession newSession = httpRequest.getSession(); 
            newSession.setAttribute("redirect-url", requestURI); // Lưu URL đích vào session.

            // Chuyển hướng người dùng đến trang đăng nhập.
            // httpRequest.getContextPath() đảm bảo đường dẫn tuyệt đối chính xác cho ứng dụng web.
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
        }
    }
}