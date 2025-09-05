package com.student.project.controller;

import java.io.IOException;

import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/admin/product/toggle-status")
public class AdminProductToggleStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            long productId = Long.parseLong(req.getParameter("id"));
            productService.toggleProductStatus(productId);
        } catch (NumberFormatException e) {
            // Xử lý nếu id không hợp lệ
            e.printStackTrace();
        }
        
        // Chuyển hướng về trang danh sách sản phẩm
        resp.sendRedirect(req.getContextPath() + "/admin/products");
    }
}