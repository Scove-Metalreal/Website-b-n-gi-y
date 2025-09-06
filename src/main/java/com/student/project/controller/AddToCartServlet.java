// File: src/main/java/com/student/project/controller/AddToCartServlet.java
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

@WebServlet(urlPatterns = "/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ICartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("account");
        String action = req.getParameter("action"); // "addToCart" hoặc "buyNow"
        String productIdStr = req.getParameter("productId");

        try {
            long productId = Long.parseLong(productIdStr);
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            int size = Integer.parseInt(req.getParameter("size"));
            String color = req.getParameter("color");

            boolean success = cartService.addToCart(user.getId(), productId, size, color, quantity);
            
            if ("buyNow".equals(action)) {
                // Dù thành công hay không, nếu là "Mua ngay" thì cứ thử thêm rồi chuyển đến giỏ hàng
                resp.sendRedirect(req.getContextPath() + "/cart");
            } else {
                // Nếu là "Thêm vào giỏ", chuyển hướng về trang chi tiết với thông báo
                if (success) {
                    resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productId + "&addSuccess=true");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productId + "&error=failed_to_add");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Nếu có lỗi nghiêm trọng, chuyển hướng về trang sản phẩm
            resp.sendRedirect(req.getContextPath() + "/product-detail?id=" + productIdStr + "&error=system_error");
        }
    }
}