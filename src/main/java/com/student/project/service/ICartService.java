// File: src/main/java/com/student/project/service/ICartService.java
package com.student.project.service;

import com.student.project.model.Cart;
import com.student.project.model.CartItem;

import java.math.BigDecimal;
import java.util.List;

public interface ICartService {

    /**
     * Lấy giỏ hàng của người dùng. Tự động tạo mới nếu chưa tồn tại.
     * @param userId ID của người dùng
     * @return Đối tượng Cart. Trả về null nếu user không tồn tại.
     */
    Cart getCartByUserId(Long userId);

    /**
     * Thêm một sản phẩm (với size và màu cụ thể) vào giỏ hàng của người dùng.
     * @param userId ID của người dùng
     * @param productId ID của sản phẩm (Product)
     * @param size Size sản phẩm
     * @param color Màu sản phẩm
     * @param quantity Số lượng
     * @return true nếu thêm thành công, false nếu thất bại (ví dụ: hết hàng).
     */
    boolean addToCart(Long userId, Long productId, int size, String color, int quantity);

    /**
     * Cập nhật số lượng của một sản phẩm trong giỏ hàng.
     * @param cartItemId ID của sản phẩm trong giỏ (CartItem)
     * @param newQuantity Số lượng mới
     * @return true nếu cập nhật thành công.
     */
    boolean updateItemQuantity(Long userId, Long productDetailId, int newQuantity);

    /**
     * Xóa một sản phẩm khỏi giỏ hàng.
     * @param cartItemId ID của sản phẩm trong giỏ (CartItem)
     * @return true nếu xóa thành công.
     */
    boolean removeFromCart(Long userId, Long productDetailId);

    /**
     * Lấy danh sách tất cả các sản phẩm trong giỏ hàng của một người dùng.
     * @param userId ID của người dùng
     * @return Danh sách các CartItem.
     */
    List<CartItem> getCartItems(Long userId);

    /**
     * Tính toán tổng giá trị của giỏ hàng.
     * @param userId ID của người dùng
     * @return Tổng giá trị.
     */
    BigDecimal calculateCartTotal(Long userId);
    
    boolean clearCart(Long userId);
    
}