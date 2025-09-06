
package com.student.project.controller;

import java.io.IOException;
import java.util.List;
import com.student.project.model.Order;
import com.student.project.model.User;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet này xử lý các yêu cầu liên quan đến tài khoản người dùng,
 * cụ thể là hiển thị lịch sử đơn hàng của người dùng đã đăng nhập.
 * Nó được ánh xạ tới URL "/account".
 */
@WebServlet("/account")
public class AccountServlet extends HttpServlet {
    /**
     * ID phiên bản nối tiếp, được sử dụng để duy trì tính tương thích trong quá trình
     * tuần tự hóa (serialization) các đối tượng Servlet.
     */
    private static final long serialVersionUID = 1L;
    
    /**
     * Đối tượng dịch vụ quản lý các hoạt động liên quan đến đơn hàng.
     * Được khởi tạo là một thể hiện của OrderService.
     */
    private IOrderService orderService = new OrderService();

    /**
     * Xử lý các yêu cầu GET đến URL "/account".
     * Phương thức này lấy thông tin người dùng từ session, sau đó truy xuất
     * lịch sử đơn hàng của người dùng đó và chuyển tiếp đến trang JSP hiển thị tài khoản.
     *
     * @param req Đối tượng HttpServletRequest chứa yêu cầu từ client.
     * @param resp Đối tượng HttpServletResponse chứa phản hồi sẽ gửi về client.
     * @throws ServletException Nếu có lỗi servlet xảy ra trong quá trình xử lý.
     * @throws IOException Nếu có lỗi I/O xảy ra trong quá trình xử lý yêu cầu/phản hồi.
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Lấy thông tin người dùng hiện tại từ session.
        // Giả định rằng người dùng đã đăng nhập và đối tượng 'account' đã được lưu trong session.
        User user = (User) req.getSession().getAttribute("account");
        
        // Truy xuất lịch sử đơn hàng của người dùng dựa trên ID của họ.
        List<Order> orderHistory = orderService.getOrdersByUserId(user.getId());
        
        // Đặt danh sách lịch sử đơn hàng vào thuộc tính request để truyền sang JSP.
        req.setAttribute("orderHistory", orderHistory);
        
        // Chuyển tiếp yêu cầu và phản hồi đến trang JSP hiển thị chi tiết tài khoản.
        req.getRequestDispatcher("/views/account.jsp").forward(req, resp);
    }
}