// File: src/main/java/com/student/project/controller/RemoveFromCartServlet.java
package com.student.project.controller;

import java.io.IOException;
import com.student.project.model.User;
import com.student.project.service.CartService;
import com.student.project.service.ICartService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/remove-from-cart")
public class RemoveFromCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ICartService cartService = new CartService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");

        try {
            long productDetailId = Long.parseLong(req.getParameter("productDetailId"));
            boolean success = cartService.removeFromCart(user.getId(), productDetailId);

            if(success) {
                session.setAttribute("successMessage", "Đã xóa sản phẩm khỏi giỏ hàng.");
            } else {
                session.setAttribute("errorMessage", "Xóa sản phẩm thất bại.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Đã có lỗi xảy ra. Vui lòng thử lại.");
        }

        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}