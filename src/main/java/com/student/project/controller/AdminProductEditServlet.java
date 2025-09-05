package com.student.project.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.student.project.model.Brand;
import com.student.project.model.Category;
import com.student.project.model.Product;
import com.student.project.model.Product.ProductStatus;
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

// Servlet này giờ xử lý cả 2 URL: /add và /edit
@WebServlet(urlPatterns = {"/admin/product/add", "/admin/product/edit"})
public class AdminProductEditServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();
    private IBrandService brandService = new BrandService();
    private ICategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");

        // Nếu có "id", đây là mode "Edit". Lấy thông tin sản phẩm để đổ vào form.
        if (idStr != null) {
            long id = Long.parseLong(idStr);
            Product product = productService.getProductById(id);
            req.setAttribute("product", product);
        }
        
        // Luôn lấy danh sách brands và categories để hiển thị trong dropdown
        List<Brand> brands = brandService.getAllBrands();
        List<Category> categories = categoryService.getAllCategories();
        req.setAttribute("brands", brands);
        req.setAttribute("categories", categories);
        
        req.getRequestDispatcher("/views/admin/product-form.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        
        String idStr = req.getParameter("id");
        
        // Lấy dữ liệu từ form
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        BigDecimal price = new BigDecimal(req.getParameter("price"));
        Long brandId = Long.parseLong(req.getParameter("brandId"));
        Long categoryId = Long.parseLong(req.getParameter("categoryId"));
        ProductStatus status = ProductStatus.valueOf(req.getParameter("status"));

        Brand brand = brandService.findById(brandId);
        Category category = categoryService.findById(categoryId);

        if (idStr == null || idStr.isEmpty()) {
            // LOGIC THÊM MỚI (ADD)
            Product newProduct = new Product();
            newProduct.setName(name);
            newProduct.setDescription(description);
            newProduct.setPrice(price);
            newProduct.setBrand(brand);
            newProduct.setCategory(category);
            newProduct.setStatus(status);
            productService.insert(newProduct);
        } else {
            // LOGIC CẬP NHẬT (EDIT)
            long id = Long.parseLong(idStr);
            Product existingProduct = productService.getProductById(id);
            existingProduct.setName(name);
            existingProduct.setDescription(description);
            existingProduct.setPrice(price);
            existingProduct.setBrand(brand);
            existingProduct.setCategory(category);
            existingProduct.setStatus(status);
            productService.updateProduct(existingProduct); // Cần thêm hàm updateProduct
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/products");
    }
}