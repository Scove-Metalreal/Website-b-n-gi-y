package com.student.project.controller;

import java.io.IOException;
import java.util.List;

import com.student.project.model.Brand; // Import Brand
import com.student.project.model.Product;
import com.student.project.service.BrandService; // Import BrandService
import com.student.project.service.IBrandService; // Import IBrandService
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/admin/products")
public class AdminProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IProductService productService = new ProductService();
    private IBrandService brandService = new BrandService(); // Thêm BrandService

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        final int PAGE_SIZE = 10;
        
        // Lấy các tham số tìm kiếm và phân trang
        String keyword = req.getParameter("keyword");
        String brandIdStr = req.getParameter("brandId");
        String status = req.getParameter("status");
        String pageStr = req.getParameter("page");
        
        Long brandId = (brandIdStr != null && !brandIdStr.isEmpty()) ? Long.parseLong(brandIdStr) : null;
        int pageNumber = (pageStr != null) ? Integer.parseInt(pageStr) : 1;

        // Lấy danh sách sản phẩm đã lọc
        List<Product> productList = productService.searchProducts(keyword, brandId, status, pageNumber, PAGE_SIZE);
        
        // Đếm tổng số sản phẩm đã lọc để phân trang
        long totalProducts = productService.getTotalProductCountBySearch(keyword, brandId, status);
        int totalPages = (int) Math.ceil((double) totalProducts / PAGE_SIZE);
        
        // Lấy danh sách tất cả các brand để hiển thị trong dropdown
        List<Brand> brands = brandService.getAllBrands();

        // Gửi dữ liệu sang JSP
        req.setAttribute("productList", productList);
        req.setAttribute("brands", brands); // Gửi danh sách brands
        req.setAttribute("currentPage", pageNumber);
        req.setAttribute("totalPages", totalPages);
        
        // Gửi lại các giá trị tìm kiếm để giữ trạng thái trên form
        req.setAttribute("keyword", keyword);
        req.setAttribute("selectedBrandId", brandId);
        req.setAttribute("selectedStatus", status);
        
        req.getRequestDispatcher("/views/admin/product-list.jsp").forward(req, resp);
    }
}