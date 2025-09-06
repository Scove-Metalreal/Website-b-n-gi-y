// File: src/main/java/com/student/project/dao/ICartDAO.java
package com.student.project.dao;

import com.student.project.model.Cart;
import com.student.project.model.CartItem;

public interface ICartDAO {

    /**
     * Tìm giỏ hàng dựa trên ID của người dùng.
     * @param userId ID của người dùng
     * @return Đối tượng Cart hoặc null nếu không tìm thấy.
     */
    Cart findByUserId(Long userId);

    /**
     * Tạo một giỏ hàng mới trong CSDL.
     * @param cart Đối tượng Cart cần tạo.
     * @return Đối tượng Cart đã được tạo (với ID).
     */
    Cart createCart(Cart cart);

    /**
     * Cập nhật thông tin giỏ hàng (bao gồm cả các item bên trong nhờ cascade).
     * @param cart Đối tượng Cart cần cập nhật.
     */
    void saveOrUpdate(Cart cart);

    /**
     * Tìm một CartItem cụ thể trong giỏ hàng.
     * @param cartId ID của giỏ hàng.
     * @param productDetailId ID của chi tiết sản phẩm.
     * @return Đối tượng CartItem hoặc null nếu không tìm thấy.
     */
    CartItem findCartItem(Long cartId, Long productDetailId);

    /**
     * Cập nhật một CartItem (thường là thay đổi số lượng).
     * @param cartItem Đối tượng CartItem cần cập nhật.
     */
    void updateCartItem(CartItem cartItem);

    /**
     * Xóa một CartItem khỏi CSDL bằng ID của nó.
     * @param cartItemId ID của CartItem cần xóa.
     */
    void removeCartItem(Long cartItemId);
    
    CartItem findCartItemById(Long cartItemId);
    
    void clearCart(Long cartId);
}