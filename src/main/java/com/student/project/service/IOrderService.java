package com.student.project.service;

import java.util.List;

import com.student.project.model.Cart;
import com.student.project.model.Order;
import com.student.project.model.User;

public interface IOrderService {
    
	/**
     * Tạo một đơn hàng mới từ giỏ hàng của người dùng.
     * @param userId ID của người dùng.
     * @param consigneeName Tên người nhận.
     * @param consigneePhone Số điện thoại người nhận.
     * @param consigneeAddress Địa chỉ người nhận.
     * @param paymentMethodStr Phương thức thanh toán (ví dụ: "COD", "ATM").
     * @return Đối tượng Order đã được tạo, hoặc null nếu có lỗi.
     * @throws RuntimeException nếu giỏ hàng trống hoặc có lỗi trong quá trình tạo đơn hàng.
     */
	Order createOrder(Long userId, String consigneeName, String consigneePhone, String consigneeAddress, String paymentMethodStr); // ĐÃ THÊM THAM SỐ paymentMethodStr
    
    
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
    
    List<Order> getOrdersByUserId(Long userId);
    Order getOrderByIdForUser(Long orderId, Long userId);
    boolean cancelOrder(Long orderId, Long userId);
}