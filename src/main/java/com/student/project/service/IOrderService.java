package com.student.project.service;

import java.util.List;

import com.student.project.model.Cart;
import com.student.project.model.Order;
import com.student.project.model.User;

public interface IOrderService {
    /**
     * Tạo và lưu một đơn hàng từ giỏ hàng và thông tin người dùng.
     * @param user Người dùng đặt hàng (có thể là null nếu là khách vãng lai).
     * @param cart Giỏ hàng hiện tại.
     * @param consigneeName Tên người nhận.
     * @param consigneePhone SĐT người nhận.
     * @param consigneeAddress Địa chỉ người nhận.
     * @return Đối tượng Order đã được tạo và lưu.
     */
    Order createOrder(User user, Cart cart, String consigneeName, String consigneePhone, String consigneeAddress);
    
    
    List<Order> getAllOrders(int pageNumber, int pageSize);
    
    long getTotalOrderCount();
    
    Order getOrderById(long id);
    
    /**
     * Cập nhật trạng thái vận chuyển của một đơn hàng.
     * @param orderId ID của đơn hàng.
     * @param newStatus Trạng thái mới.
     * @return true nếu cập nhật thành công.
     */
    boolean updateDeliveryStatus(long orderId, String newStatus);
    
    List<Order> searchOrders(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus, int pageNumber, int pageSize);
    
    long getTotalOrderCountBySearch(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus);
}