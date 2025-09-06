// File: src/main/java/com/student/project/controller/UpdateCartServlet.java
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

@WebServlet("/update-cart")
public class UpdateCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ICartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");

        try {
            long productDetailId = Long.parseLong(req.getParameter("productDetailId"));
            int newQuantity = Integer.parseInt(req.getParameter("newQuantity"));

            boolean success = cartService.updateItemQuantity(user.getId(), productDetailId, newQuantity);
            
            if(success) {
                // Lưu thông báo vào session
                session.setAttribute("successMessage", "Cập nhật giỏ hàng thành công!");
            } else {
                session.setAttribute("errorMessage", "Cập nhật thất bại. Số lượng tồn kho không đủ.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Đã có lỗi xảy ra. Vui lòng thử lại.");
        }
        
        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}