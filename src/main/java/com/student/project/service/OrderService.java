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
import com.student.project.model.ProductDetail;
import com.student.project.model.User;

public class OrderService implements IOrderService {
    private IOrderDAO orderDAO = new OrderDAO();
    private IProductDAO productDAO = new ProductDAO(); // Cần để lấy ProductDetail

    @Override
    public Order createOrder(User user, Cart cart, String consigneeName, String consigneePhone, String consigneeAddress) {
        Order order = new Order();
        order.setUser(user);
        order.setConsigneeName(consigneeName);
        order.setConsigneePhone(consigneePhone);
        order.setConsigneeAddress(consigneeAddress);
        order.setCreatedAt(new Timestamp(System.currentTimeMillis()));
        order.setPaymentMethod(PaymentMethod.COD); // Mặc định là COD
        order.setPaymentStatus("Chưa thanh toán"); // Trạng thái mặc định khi thanh toán COD [cite: 292]
        order.setDeliveryStatus("Chờ xác nhận");

        Set<OrderDetail> orderDetails = new HashSet<>();
        BigDecimal totalAmount = BigDecimal.ZERO;

        for (CartItem item : cart.getItems()) {
            OrderDetail detail = new OrderDetail();
            
            // Lấy một ProductDetail hợp lệ (tạm thời lấy cái đầu tiên)
            ProductDetail productDetail = productDAO.findFirstDetailByProductId(item.getProduct().getId());
            if (productDetail == null) {
                // Nếu sản phẩm không có chi tiết nào, bỏ qua hoặc báo lỗi
                // Trong trường hợp này, chúng ta sẽ bỏ qua để tránh lỗi
                continue; 
            }
            
            detail.setOrder(order);
            detail.setProductDetail(productDetail);
            detail.setPrice(item.getProduct().getPrice());
            detail.setQuantity(item.getQuantity());
            BigDecimal itemTotal = item.getProduct().getPrice().multiply(new BigDecimal(item.getQuantity()));
            detail.setTotalAmount(itemTotal);
            
            orderDetails.add(detail);
            totalAmount = totalAmount.add(itemTotal);
        }

        order.setOrderDetails(orderDetails);
        order.setTotalAmount(totalAmount);

        orderDAO.insertOrder(order);
        return order;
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
            orderDAO.update(order); // Bạn cần tạo phương thức update trong OrderDAO
            return true;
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
}