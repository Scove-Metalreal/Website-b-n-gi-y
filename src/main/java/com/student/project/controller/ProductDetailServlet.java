package com.student.project.controller;

import java.io.IOException;
import java.util.List;

import com.student.project.model.Product;
import com.student.project.model.ProductDetail; // Import ProductDetail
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
            long productId = Long.parseLong(req.getParameter("id"));
            Product product = productService.getProductById(productId);

            if (product != null) {
                List<String> colors = productService.findDistinctColorsByProductId(productId);
                List<Integer> sizes = productService.findDistinctSizesByProductId(productId);

                req.setAttribute("product", product);
                req.setAttribute("availableColors", colors);
                req.setAttribute("availableSizes", sizes);

                // --- LOGIC KIỂM TRA TỒN KHO TẠI ĐÂY (KHÔNG DÙNG AJAX) ---
                String selectedSizeStr = req.getParameter("selectedSize"); // Lấy giá trị size từ URL (nếu có)
                String selectedColor = req.getParameter("selectedColor");   // Lấy giá trị color từ URL (nếu có)
                String requestedQuantityStr = req.getParameter("quantity"); // Lấy số lượng từ URL (nếu có)

                Integer selectedSize = null;
                if (selectedSizeStr != null && !selectedSizeStr.isEmpty()) {
                    selectedSize = Integer.parseInt(selectedSizeStr);
                    req.setAttribute("selectedSize", selectedSize); // Đặt lại vào request để giữ trạng thái trên select
                }
                
                Integer requestedQuantity = 1; // Mặc định là 1
                if (requestedQuantityStr != null && !requestedQuantityStr.isEmpty()) {
                    try {
                        requestedQuantity = Integer.parseInt(requestedQuantityStr);
                        if (requestedQuantity < 1) requestedQuantity = 1; // Đảm bảo số lượng >= 1
                    } catch (NumberFormatException e) {
                        requestedQuantity = 1;
                    }
                }
                req.setAttribute("requestedQuantity", requestedQuantity); // Đặt lại để giữ trạng thái trên input

                if (selectedColor != null && !selectedColor.isEmpty()) {
                    req.setAttribute("selectedColor", selectedColor); // Đặt lại để giữ trạng thái trên select
                }

                // Nếu cả size và color đã được chọn, tiến hành kiểm tra tồn kho
                if (selectedSize != null && selectedColor != null && !selectedColor.isEmpty()) {
                    ProductDetail productDetail = productService.findByProductIdAndSizeAndColor(productId, selectedSize, selectedColor);

                    if (productDetail == null) {
                        req.setAttribute("stockMessage", "Biến thể sản phẩm này không tồn tại.");
                        req.setAttribute("isAvailable", false);
                        req.setAttribute("maxQuantity", 0);
                    } else {
                        int stockQuantity = productDetail.getQuantity();
                        req.setAttribute("maxQuantity", stockQuantity); // Luôn trả về số lượng tồn kho thực tế
                        
                        if (stockQuantity >= requestedQuantity) {
                            req.setAttribute("stockMessage", "Sản phẩm có sẵn.");
                            req.setAttribute("isAvailable", true);
                        } else {
                            req.setAttribute("stockMessage", "Chỉ còn " + stockQuantity + " sản phẩm. Vui lòng chọn số lượng nhỏ hơn.");
                            req.setAttribute("isAvailable", false);
                            // Nếu số lượng yêu cầu vượt quá, gợi ý số lượng tối đa có thể mua
                            if (stockQuantity > 0) {
                                req.setAttribute("suggestedQuantity", stockQuantity);
                            } else {
                                req.setAttribute("suggestedQuantity", 0);
                            }
                        }
                    }
                } else {
                    req.setAttribute("stockMessage", "Vui lòng chọn Size và Màu sắc.");
                    req.setAttribute("isAvailable", false);
                    req.setAttribute("maxQuantity", 0);
                }

            } // End if (product != null)

            req.getRequestDispatcher("/views/product-detail.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/home?error=invalid_product_id");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/home?error=system_error_detail");
        }
    }
    
    // Nếu bạn muốn xử lý POST request từ form lựa chọn để tránh thay đổi URL,
    // bạn có thể làm như sau. Tuy nhiên, nếu bạn chỉ dùng doGet() cho /product-detail,
    // thì form trong JSP nên có method="get".
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Có thể gọi lại doGet hoặc xử lý tương tự doGet nhưng sau đó redirect
        // Để tránh trùng lặp code, tốt nhất là biến form trong JSP thành method="get"
        // và chỉ dùng doGet().
        doGet(req, resp);
    }
}