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

@WebServlet("/products") // URL này sẽ hiển thị danh sách sản phẩm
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
        String minPriceStr = req.getParameter("minPrice");
        String maxPriceStr = req.getParameter("maxPrice");
        String sizeStr = req.getParameter("size");
        String color = req.getParameter("color");
        String status = req.getParameter("status"); // Sẽ mặc định là ACTIVE bên dưới

        String pageStr = req.getParameter("page");
        String pageSizeStr = req.getParameter("pageSize");

        // Convert dữ liệu
        Long brandId = (brandIdStr != null && !brandIdStr.isEmpty()) ? Long.parseLong(brandIdStr) : null;
        Long categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Long.parseLong(categoryIdStr) : null;
        Double minPrice = (minPriceStr != null && !minPriceStr.isEmpty()) ? Double.parseDouble(minPriceStr) : null;
        Double maxPrice = (maxPriceStr != null && !maxPriceStr.isEmpty()) ? Double.parseDouble(maxPriceStr) : null;
        Integer size = (sizeStr != null && !sizeStr.isEmpty()) ? Integer.parseInt(sizeStr) : null;

        int page = (pageStr != null && !pageStr.isEmpty()) ? Integer.parseInt(pageStr) : 1;
        int pageSize = (pageSizeStr != null && !pageSizeStr.isEmpty()) ? Integer.parseInt(pageSizeStr) : 12; // Đặt pageSize mặc định là 12 để có 4 cột x 3 hàng

        // Nếu không truyền status thì mặc định chỉ lấy ACTIVE (các sản phẩm đang bán)
        if (status == null || status.trim().isEmpty()) {
            status = "ACTIVE";
        }

        // Gọi service để lấy danh sách sản phẩm
        List<Product> productList = productService.searchProducts(
                keyword,
                brandId,
                categoryId,
                minPrice,
                maxPrice,
                size,
                color,
                status,
                page,
                pageSize
        );
        
        // Lấy tổng số sản phẩm để tính toán phân trang
        long totalProducts = productService.getTotalProductCountBySearch(
                keyword, brandId, categoryId, minPrice, maxPrice, size, color, status
        );
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);


        // Lấy danh sách brands và categories cho bộ lọc
        List<Brand> brands = brandService.getAllBrands();
        List<Category> categories = categoryService.getAllCategories();

        // Set dữ liệu cho JSP
        req.setAttribute("productList", productList);
        req.setAttribute("brands", brands);
        req.setAttribute("categories", categories);
        
        // Thông tin phân trang
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("pageSize", pageSize);

        // Gửi lại các tham số lọc để giữ trạng thái trên form
        req.setAttribute("keyword", keyword);
        req.setAttribute("selectedBrandId", brandId);
        req.setAttribute("selectedCategoryId", categoryId);
        req.setAttribute("minPrice", minPrice);
        req.setAttribute("maxPrice", maxPrice);
        req.setAttribute("selectedSize", size);
        req.setAttribute("selectedColor", color);
        req.setAttribute("selectedStatus", status); // Dù hardcode ACTIVE, vẫn nên truyền
        
        // Trả dữ liệu cho view
        req.getRequestDispatcher("/views/product-listing.jsp").forward(req, resp);
    }
}