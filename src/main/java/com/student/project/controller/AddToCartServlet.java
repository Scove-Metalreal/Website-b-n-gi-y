package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.Cart;
import com.student.project.model.Product;
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = "/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        
        // 1. Lấy giỏ hàng từ session. Nếu chưa có, tạo mới.
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
        }

        try {
            // 2. Lấy thông tin từ form
            long productId = Long.parseLong(req.getParameter("productId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            // 3. Lấy sản phẩm từ CSDL
            Product product = productService.getProductById(productId);

            if (product != null) {
                // 4. Thêm sản phẩm vào giỏ hàng
                cart.addItem(product, quantity);
            }

            // 5. Cập nhật lại giỏ hàng vào session
            session.setAttribute("cart", cart);
            
            // 6. Chuyển hướng đến trang giỏ hàng
            resp.sendRedirect(req.getContextPath() + "/cart");

        } catch (NumberFormatException e) {
            // Xử lý nếu id hoặc quantity không hợp lệ
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}