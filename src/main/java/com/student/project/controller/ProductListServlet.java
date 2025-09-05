package com.student.project.controller;

import java.io.IOException;
import java.util.List;

import com.student.project.model.Brand;
import com.student.project.model.Category;
import com.student.project.model.Product;
import com.student.project.service.BrandService;
import com.student.project.service.CategoryService;
import com.student.project.service.IBrandService;
import com.student.project.service.ICategoryService;
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();
    private IBrandService brandService = new BrandService();
    private ICategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Lấy tham số lọc
        String keyword = req.getParameter("keyword");
        String brandIdStr = req.getParameter("brandId");
        String categoryIdStr = req.getParameter("categoryId");

        // Convert sang Long (nếu có)
        Long brandId = (brandIdStr != null && !brandIdStr.isEmpty()) ? Long.parseLong(brandIdStr) : null;
        Long categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Long.parseLong(categoryIdStr) : null;

        // Lấy danh sách sản phẩm (lọc theo keyword, brandId, categoryId, chỉ ACTIVE)
        List<Product> productList = productService.searchProducts(keyword, brandId, categoryId, "ACTIVE", 1, 100);

        // Lấy danh sách brands và categories cho bộ lọc
        List<Brand> brands = brandService.getAllBrands();
        List<Category> categories = categoryService.getAllCategories();

        // Set dữ liệu cho JSP
        req.setAttribute("productList", productList);
        req.setAttribute("brands", brands);
        req.setAttribute("categories", categories);

        req.getRequestDispatcher("/views/product-listing.jsp").forward(req, resp);
    }
}
