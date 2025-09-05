package com.student.project.dao;

import java.util.List;

import com.student.project.model.Order;

public interface IOrderDAO {
    /**
     * Lưu một đơn hàng mới vào cơ sở dữ liệu.
     * Bao gồm cả việc lưu các chi tiết đơn hàng (order details).
     * @param order Đối tượng Order cần lưu.
     * @return ID của đơn hàng vừa được tạo.
     */
    Long insertOrder(Order order);
    
    /**
     * Lấy tất cả đơn hàng với phân trang.
     * @param pageNumber Trang hiện tại.
     * @param pageSize Số đơn hàng trên trang.
     * @return Danh sách đơn hàng.
     */
    List<Order> findAll(int pageNumber, int pageSize);

    /**
     * Đếm tổng số đơn hàng.
     * @return Tổng số đơn hàng.
     */
    long countAll();
    
    
    /**
     * Tìm một đơn hàng bằng ID và lấy luôn các chi tiết đơn hàng đi kèm.
     * @param id ID của đơn hàng.
     * @return Đối tượng Order hoặc null nếu không tìm thấy.
     */
    Order findById(long id);
    
    void update(Order order);
    void delete(Long id);
    
    /**
     * Tìm kiếm đơn hàng theo nhiều tiêu chí với phân trang.
     * @return Danh sách đơn hàng thỏa mãn.
     */
    List<Order> search(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus, int pageNumber, int pageSize);

    /**
     * Đếm tổng số đơn hàng theo các tiêu chí tìm kiếm.
     * @return Tổng số đơn hàng thỏa mãn.
     */
    long countBySearch(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus);
}