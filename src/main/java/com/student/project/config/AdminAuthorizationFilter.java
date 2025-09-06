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

/**
 * Lớp AdminAuthorizationFilter thực hiện Filter để kiểm soát quyền truy cập vào các URL của quản trị viên.
 * Chỉ người dùng có vai trò ADMIN mới được phép truy cập các đường dẫn được bảo vệ.
 */
// Áp dụng filter cho tất cả các URL bắt đầu bằng /admin/, ví dụ: /admin/dashboard, /admin/users, v.v.
@WebFilter("/admin/*")
public class AdminAuthorizationFilter implements Filter {

    /**
     * Phương thức doFilter được gọi bởi container mỗi khi một yêu cầu phù hợp với pattern của filter.
     * Nó kiểm tra quyền của người dùng trước khi cho phép yêu cầu tiếp tục xử lý.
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

        // Lấy URL đầy đủ mà người dùng đang yêu cầu.
        String requestURI = httpRequest.getRequestURI();
        
        // Khởi tạo các cờ để kiểm tra trạng thái đăng nhập và vai trò của người dùng.
        // Kiểm tra xem session có tồn tại và thuộc tính "account" có được đặt không (nghĩa là người dùng đã đăng nhập).
        boolean isLoggedIn = (session != null && session.getAttribute("account") != null);
        boolean isAdmin = false; // Mặc định người dùng không phải là ADMIN.

        // Nếu người dùng đã đăng nhập, kiểm tra vai trò của họ.
        if (isLoggedIn) {
            // Lấy đối tượng User từ session.
            User user = (User) session.getAttribute("account");
            // Nếu vai trò của người dùng là ADMIN, đặt cờ isAdmin thành true.
            if (user.getRole() == Role.ADMIN) {
                isAdmin = true;
            }
        }

        // Cho phép truy cập vào trang đăng nhập của admin và các tài nguyên tĩnh (như CSS, JS, hình ảnh)
        // mà không cần kiểm tra quyền. Điều này là cần thiết để trang đăng nhập có thể hiển thị đúng.
        if (requestURI.endsWith("/admin/login") || requestURI.contains("/admin/assets/")) {
            // Chuyển tiếp yêu cầu đến filter hoặc servlet tiếp theo mà không cần kiểm tra thêm.
            chain.doFilter(request, response);
            return; // Thoát khỏi phương thức doFilter sau khi xử lý.
        }

        // Nếu người dùng đã đăng nhập và có vai trò ADMIN, cho phép họ tiếp tục truy cập vào tài nguyên.
        if (isAdmin) {
            chain.doFilter(request, response);
        } else {
            // Nếu người dùng chưa đăng nhập hoặc không phải là ADMIN,
            // chuyển hướng họ về trang đăng nhập của admin.
            // httpRequest.getContextPath() đảm bảo đường dẫn tuyệt đối chính xác.
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login");
        }
    }
}