package com.student.project.controller;

import java.io.IOException;
import com.student.project.model.Cart;
import com.student.project.model.Order;
import com.student.project.model.User;
import com.student.project.service.CartService;
import com.student.project.service.ICartService;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ICartService cartService = new CartService();
    private IOrderService orderService = new OrderService();

    // Chuẩn bị dữ liệu và hiển thị trang checkout
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");

        // Nếu user chưa đăng nhập, chuyển hướng đến trang login
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Lấy giỏ hàng từ CSDL
        Cart cart = cartService.getCartByUserId(user.getId());

        // Nếu giỏ hàng trống, chuyển hướng về trang giỏ hàng
        if (cart == null || cart.getItems().isEmpty()) {
            session.setAttribute("errorMessage", "Giỏ hàng của bạn đang trống, không thể thanh toán.");
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }
        
        // Đặt giỏ hàng vào request để JSP có thể truy cập
        req.setAttribute("cart", cart);
        
        // Chuyển tiếp đến trang checkout
        req.getRequestDispatcher("/views/checkout.jsp").forward(req, resp);
    }

    // Xử lý việc đặt hàng sau khi người dùng nhấn nút "ĐẶT MUA"
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8"); // Đảm bảo nhận tiếng Việt
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");

        // Nếu user chưa đăng nhập, chuyển hướng đến trang login
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Lấy thông tin giao hàng và phương thức thanh toán từ form
        String consigneeName = req.getParameter("consigneeName"); // Đổi từ "name"
        String consigneePhone = req.getParameter("consigneePhone"); // Đổi từ "phone"
        String consigneeAddress = req.getParameter("consigneeAddress"); // Đổi từ "address"
        String paymentMethod = req.getParameter("paymentMethod");

        Order createdOrder = null;
        try {
            // Gọi service để tạo đơn hàng, truyền thêm paymentMethod
            createdOrder = orderService.createOrder(user.getId(), consigneeName, consigneePhone, consigneeAddress, paymentMethod);

            if (createdOrder != null) {
                // Nếu thành công, lưu đơn hàng vào session để hiển thị ở trang thành công
                session.setAttribute("latestOrder", createdOrder);
                resp.sendRedirect(req.getContextPath() + "/order-success");
            } else {
                // Trường hợp service trả về null mà không ném lỗi (ít xảy ra với thay đổi mới)
                session.setAttribute("errorMessage", "Tạo đơn hàng thất bại. Vui lòng kiểm tra lại giỏ hàng.");
                resp.sendRedirect(req.getContextPath() + "/checkout");
            }
        } catch (RuntimeException e) {
            // Bắt lỗi từ Service và hiển thị thông báo
            session.setAttribute("errorMessage", e.getMessage());
            // Có thể muốn chuyển hướng lại trang checkout để giữ lại dữ liệu form
            resp.sendRedirect(req.getContextPath() + "/checkout"); 
        }
    }
}