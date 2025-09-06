package com.student.project.controller;

import java.io.IOException;
import java.util.List;

import com.student.project.model.Product;
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/product-detail")
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            long id = Long.parseLong(req.getParameter("id"));
            Product product = productService.getProductById(id);

            if (product != null) {
                List<String> colors = productService.findDistinctColorsByProductId(id);
                List<Integer> sizes = productService.findDistinctSizesByProductId(id);

                req.setAttribute("product", product);
                req.setAttribute("availableColors", colors);
                req.setAttribute("availableSizes", sizes);
            }

            req.getRequestDispatcher("/views/product-detail.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}