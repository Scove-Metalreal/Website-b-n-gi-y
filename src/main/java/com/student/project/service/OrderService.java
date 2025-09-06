package com.student.project.service;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import com.student.project.dao.IOrderDAO;
import com.student.project.dao.IProductDAO;
import com.student.project.dao.OrderDAO;
import com.student.project.dao.ProductDAO;
import com.student.project.model.Cart;
import com.student.project.model.CartItem;
import com.student.project.model.Order;
import com.student.project.model.Order.PaymentMethod;
import com.student.project.model.OrderDetail;

public class OrderService implements IOrderService {
    private IOrderDAO orderDAO = new OrderDAO();
    private final ICartService cartService = new CartService();
    private IProductDAO productDAO = new ProductDAO(); // Cần để lấy ProductDetail

    @Override
    public Order createOrder(Long userId, String consigneeName, String consigneePhone, String consigneeAddress, String paymentMethodStr) {
        // 1. Lấy giỏ hàng của người dùng
        Cart cart = cartService.getCartByUserId(userId);
        if (cart == null || cart.getItems().isEmpty()) {
            throw new RuntimeException("Giỏ hàng trống hoặc không tồn tại."); // Ném lỗi rõ ràng
        }

        // 2. Tạo đối tượng Order
        Order newOrder = new Order();
        newOrder.setUser(cart.getUser());
        newOrder.setConsigneeName(consigneeName);
        newOrder.setConsigneePhone(consigneePhone);
        newOrder.setConsigneeAddress(consigneeAddress);
        newOrder.setCreatedAt(new Timestamp(System.currentTimeMillis()));
        // Cập nhật PaymentMethod từ input của người dùng
        newOrder.setPaymentMethod(PaymentMethod.valueOf(paymentMethodStr)); 
        newOrder.setPaymentStatus("Chưa thanh toán");
        newOrder.setDeliveryStatus("Chờ xác nhận");
        newOrder.setTotalAmount(cart.getTotalPrice());

        // 3. Chuyển đổi từ CartItem sang OrderDetail
        Set<OrderDetail> orderDetails = new HashSet<>();
        for (CartItem cartItem : cart.getItems()) {
            OrderDetail detail = new OrderDetail();
            detail.setProductDetail(cartItem.getProductDetail());
            detail.setPrice(cartItem.getPrice());
            detail.setQuantity(cartItem.getQuantity());
            detail.setTotalAmount(cartItem.getTotalPrice());
            detail.setOrder(newOrder); // Thiết lập mối quan hệ ngược lại
            orderDetails.add(detail);
        }
        newOrder.setOrderDetails(orderDetails); // Gán Set các OrderDetail vào Order

        // 4. Lưu đơn hàng vào CSDL
        Order createdOrder = null;
        try {
            createdOrder = orderDAO.create(newOrder);
            if (createdOrder != null) {
                // 5. Xóa giỏ hàng sau khi đã tạo đơn hàng thành công
                cartService.clearCart(userId);
            }
        } catch (Exception e) {
            // Ghi log lỗi chi tiết hơn
            System.err.println("Error creating order in service: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("Có lỗi xảy ra khi tạo đơn hàng. Vui lòng thử lại sau.", e);
        }
        
        // 6. Trả về đối tượng Order đã được tạo (hoặc null nếu thất bại)
        return createdOrder;
    }
    @Override
    public List<Order> getAllOrders(int pageNumber, int pageSize) {
        return orderDAO.findAll(pageNumber, pageSize);
    }

    @Override
    public long getTotalOrderCount() {
        return orderDAO.countAll();
    }
    
    @Override
    public Order getOrderById(long id) {
        return orderDAO.findById(id);
    }
    
    @Override
    public boolean updateDeliveryStatus(long orderId, String newStatus) {
        Order order = orderDAO.findById(orderId);
        if (order != null) {
            order.setDeliveryStatus(newStatus);
            try {
                orderDAO.update(order); 
                return true;
            } catch (RuntimeException e) { // Bắt RuntimeException từ DAO
                System.err.println("Error updating order status: " + e.getMessage());
                e.printStackTrace();
                return false;
            }
        }
        return false;
    }
    
    @Override
    public List<Order> searchOrders(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus, int pageNumber, int pageSize) {
        return orderDAO.search(keyword, paymentMethod, paymentStatus, deliveryStatus, pageNumber, pageSize);
    }

    @Override
    public long getTotalOrderCountBySearch(String keyword, String paymentMethod, String paymentStatus, String deliveryStatus) {
        return orderDAO.countBySearch(keyword, paymentMethod, paymentStatus, deliveryStatus);
    }
    
    @Override
    public List<Order> getOrdersByUserId(Long userId) {
        return orderDAO.findByUserId(userId);
    }

    @Override
    public Order getOrderByIdForUser(Long orderId, Long userId) {
        Order order = orderDAO.findById(orderId);
        // Đảm bảo đơn hàng này thuộc về đúng người dùng đang đăng nhập
        if (order != null && order.getUser().getId().equals(userId)) {
            return order;
        }
        return null;
    }

    @Override
    public boolean cancelOrder(Long orderId, Long userId) {
        Order order = getOrderByIdForUser(orderId, userId);
        // Chỉ cho phép hủy khi trạng thái là "Chờ xác nhận"
        if (order != null && "Chờ xác nhận".equals(order.getDeliveryStatus())) {
            order.setDeliveryStatus("Đã hủy");
            orderDAO.update(order);
            return true;
        }
        return false;
    }
}