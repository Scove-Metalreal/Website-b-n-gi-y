package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.Product;
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/product")
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // 1. Lấy id từ parameter của URL
            long id = Long.parseLong(req.getParameter("id"));
            
            // 2. Gọi service để lấy thông tin sản phẩm
            Product product = productService.getProductById(id);
            
            // 3. Gửi đối tượng product sang cho JSP
            req.setAttribute("product", product);
            
            // 4. Forward đến trang product-detail.jsp
            req.getRequestDispatcher("/views/product-detail.jsp").forward(req, resp);
            
        } catch (NumberFormatException e) {
            // Xử lý trường hợp id không phải là số
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}