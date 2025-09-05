package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.Cart;
import com.student.project.model.Order;
import com.student.project.model.User;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = "/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Hiển thị trang checkout
        req.getRequestDispatcher("/views/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // Lấy thông tin giao hàng từ form
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        // Gọi service để tạo đơn hàng
        Order order = orderService.createOrder(user, cart, name, phone, address);
        
        // Xóa giỏ hàng sau khi đặt hàng thành công
        session.removeAttribute("cart");
        
        // Lưu mã đơn hàng vào session để hiển thị ở trang thành công
        session.setAttribute("latestOrder", order);

        // Chuyển hướng đến trang đặt hàng thành công
        resp.sendRedirect(req.getContextPath() + "/order-success");
    }
}