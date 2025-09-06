package com.student.project.service;

import java.util.List;
import com.student.project.model.Product;
import com.student.project.model.ProductDetail;

public interface IProductService {
    /**
     * Lấy danh sách các sản phẩm mới nhất để hiển thị.
     * @param limit Số lượng sản phẩm cần lấy.
     * @return Danh sách sản phẩm.
     */
    List<Product> getLatestProducts(int limit);
    
    /**
     * Lấy thông tin chi tiết của một sản phẩm.
     * @param id ID của sản phẩm.
     * @return Đối tượng Product.
     */
    Product getProductById(long id);
    
    ProductDetail getFirstDetailByProductId(Long productId);
    
    List<Product> getAllProducts(int pageNumber, int pageSize);
    
    long getTotalProductCount();
    
    void insert(Product product);
    
    List<Product> searchProducts(String keyword, Long brandId, String status, int pageNumber, int pageSize);
    
    long getTotalProductCountBySearch(String keyword, Long brandId, String status);
    
    /**
     * Chuyển đổi trạng thái của sản phẩm (ACTIVE <-> INACTIVE).
     * @param productId ID của sản phẩm cần thay đổi.
     */
    void toggleProductStatus(long productId);
    
    /**
     * Thực hiện xóa mềm một sản phẩm.
     * @param productId ID của sản phẩm cần xóa.
     */
    void softDeleteProduct(long productId);
    
    void updateProduct(Product product);
    
    List<Product> searchProducts( 
    		String keyword,
            Long brandId,
            Long categoryId,
            Double minPrice,
            Double maxPrice,
            Integer size,
            String color,
            String status,
            int page,
            int pageSize);
    
    List<String> findDistinctColorsByProductId(Long productId);
    List<Integer> findDistinctSizesByProductId(Long productId);
    ProductDetail findByProductIdAndSizeAndColor(Long productId, int size, String color);
    
    long getTotalProductCountBySearch(
            String keyword,
            Long brandId,
            Long categoryId,
            Double minPrice,
            Double maxPrice,
            Integer size,
            String color,
            String status);
            
    
}