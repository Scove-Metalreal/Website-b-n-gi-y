// File: src/main/java/com/student/project/dao/IProductDetailDAO.java
package com.student.project.dao;

import com.student.project.model.ProductDetail;
import java.util.List;

public interface IProductDetailDAO {
    /**
     * Tìm ProductDetail theo ID
     * @param id ID của ProductDetail
     * @return ProductDetail hoặc null nếu không tìm thấy
     */
    ProductDetail findById(Long id);
    
    /**
     * Lấy tất cả ProductDetail theo productId
     * @param productId ID của Product
     * @return Danh sách ProductDetail
     */
    List<ProductDetail> findByProductId(Long productId);
    
    /**
     * Tìm ProductDetail theo productId, size và color
     * @param productId ID của Product
     * @param size Size của sản phẩm
     * @param color Màu sắc của sản phẩm
     * @return ProductDetail hoặc null nếu không tìm thấy
     */
    ProductDetail findByProductIdAndSizeAndColor(Long productId, int size, String color);
    
    /**
     * Tạo mới ProductDetail
     * @param productDetail ProductDetail cần tạo
     * @return ProductDetail đã được tạo
     */
    ProductDetail create(ProductDetail productDetail);
    
    /**
     * Cập nhật ProductDetail
     * @param productDetail ProductDetail cần cập nhật
     * @return ProductDetail đã được cập nhật
     */
    ProductDetail update(ProductDetail productDetail);
    
    /**
     * Xóa ProductDetail
     * @param id ID của ProductDetail cần xóa
     */
    void delete(Long id);
    
    /**
     * Cập nhật số lượng tồn kho
     * @param productDetailId ID của ProductDetail
     * @param newQuantity Số lượng mới
     * @return true nếu thành công, false nếu thất bại
     */
    boolean updateQuantity(Long productDetailId, int newQuantity);
    
    /**
     * Giảm số lượng tồn kho (dùng khi bán hàng)
     * @param productDetailId ID của ProductDetail
     * @param quantity Số lượng cần giảm
     * @return true nếu thành công, false nếu không đủ hàng
     */
    boolean decreaseQuantity(Long productDetailId, int quantity);
}