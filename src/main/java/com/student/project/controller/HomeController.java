// File: src/main/java/com/student/project/controller/HomeController.java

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

@WebServlet(urlPatterns = {"/home", ""})
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();
    private IBrandService brandService = new BrandService();
    private ICategoryService categoryService = new CategoryService();

 // File: HomeController.java
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Lấy danh sách 8 sản phẩm mới nhất để hiển thị
        List<Product> products = productService.getLatestProducts(8);
        request.setAttribute("productList", products);

        // 2. Lấy dữ liệu cho các bộ lọc trên trang chủ
        List<Brand> brands = brandService.getAllBrands();
        List<Category> categories = categoryService.getAllCategories();
        request.setAttribute("brands", brands);
        request.setAttribute("categories", categories);

        // 3. Chuyển hướng đến trang index.jsp
        request.getRequestDispatcher("/views/index.jsp").forward(request, response);
    }
}