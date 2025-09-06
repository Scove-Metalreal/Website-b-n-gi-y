// File: src/main/java/com/student/project/service/CartService.java
package com.student.project.service;

import com.student.project.dao.CartDAO;
import com.student.project.dao.ICartDAO;
import com.student.project.dao.IProductDAO;
import com.student.project.dao.IUserDAO;
import com.student.project.dao.ProductDAO;
import com.student.project.dao.UserDAO;
import com.student.project.model.Cart;
import com.student.project.model.CartItem;
import com.student.project.model.ProductDetail;
import com.student.project.model.User;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Collections;
import java.util.List;
import java.util.Objects;

public class CartService implements ICartService {
    
    private final ICartDAO cartDAO = new CartDAO();
    private final IUserDAO userDAO = new UserDAO();
    private final IProductDAO productDAO = new ProductDAO();

    @Override
    public Cart getCartByUserId(Long userId) {
        Cart cart = cartDAO.findByUserId(userId);
        if (cart == null) {
            // Nếu người dùng chưa có giỏ hàng, tạo một giỏ hàng mới
            User user = userDAO.findById(userId);
            if (user != null) {
                Cart newCart = new Cart();
                newCart.setUser(user);
                newCart.setCreatedAt(new Timestamp(System.currentTimeMillis()));
                newCart.setUpdatedAt(new Timestamp(System.currentTimeMillis()));
                return cartDAO.createCart(newCart);
            }
        }
        return cart;
    }


    @Override
    public boolean addToCart(Long userId, Long productId, int size, String color, int quantity) {
        Cart cart = getCartByUserId(userId);
        if (cart == null) return false;

        ProductDetail detail = productDAO.findProductDetailByProductIdAndSizeAndColor(productId, size, color);
        if (detail == null || detail.getQuantity() < quantity) {
            System.err.println("Sản phẩm không tồn tại hoặc không đủ hàng.");
            return false;
        }

        // Dùng vòng lặp để tìm item đã tồn tại
        CartItem existingItem = null;
        for (CartItem item : cart.getItems()) {
            // Kiểm tra theo ID của ProductDetail để chắc chắn đúng size và màu
            if (item.getProductDetail().getId().equals(detail.getId())) {
                existingItem = item;
                break;
            }
        }

        if (existingItem != null) {
            // TRƯỜNG HỢP 1: Đã có -> Cập nhật số lượng
            int newQuantity = existingItem.getQuantity() + quantity;
            if (detail.getQuantity() < newQuantity) {
                 System.err.println("Số lượng trong kho không đủ để thêm vào giỏ.");
                 return false;
            }
            existingItem.setQuantity(newQuantity);
        } else {
            // TRƯỜNG HỢP 2: Chưa có -> Thêm item mới vào danh sách
            CartItem newItem = new CartItem();
            newItem.setCart(cart);
            newItem.setProductDetail(detail);
            newItem.setQuantity(quantity);
            cart.getItems().add(newItem);
        }

        // Cập nhật lại giỏ hàng trong CSDL
        cart.setUpdatedAt(new Timestamp(System.currentTimeMillis()));
        cartDAO.saveOrUpdate(cart); 
        return true;
    }
    
    
    @Override
    public boolean updateItemQuantity(Long userId, Long productDetailId, int newQuantity) {
        if (newQuantity <= 0) {
            return removeFromCart(userId, productDetailId);
        }
        
        Cart cart = cartDAO.findByUserId(userId);
        if (cart == null) return false;

        CartItem itemToUpdate = null;
        for(CartItem item : cart.getItems()) {
            if(item.getProductDetail().getId().equals(productDetailId)) {
                itemToUpdate = item;
                break;
            }
        }

        if (itemToUpdate == null) return false;

        if (itemToUpdate.getProductDetail().getQuantity() < newQuantity) {
            System.err.println("Số lượng tồn kho không đủ.");
            return false;
        }

        itemToUpdate.setQuantity(newQuantity);
        cartDAO.saveOrUpdate(cart);
        return true;
    }

    @Override
    public boolean removeFromCart(Long userId, Long productDetailId) {
        Cart cart = cartDAO.findByUserId(userId);
        if (cart == null) return false;

        boolean removed = cart.getItems().removeIf(item -> item.getProductDetail().getId().equals(productDetailId));
        
        if (removed) {
            cartDAO.saveOrUpdate(cart);
        }
        
        return removed;
    }

    @Override
    public List<CartItem> getCartItems(Long userId) {
        Cart cart = cartDAO.findByUserId(userId);
        if (cart != null && cart.getItems() != null) {
            return cart.getItems();
        }
        return Collections.emptyList(); // Trả về danh sách rỗng an toàn
    }

    @Override
    public BigDecimal calculateCartTotal(Long userId) {
        List<CartItem> items = getCartItems(userId);
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items) {
            BigDecimal itemPrice = item.getProductDetail().getProduct().getPrice();
            BigDecimal itemQuantity = new BigDecimal(item.getQuantity());
            total = total.add(itemPrice.multiply(itemQuantity));
        }
        return total;
    }
    
    @Override
    public boolean clearCart(Long userId) {
        Cart cart = cartDAO.findByUserId(userId);
        if (cart != null) {
            cartDAO.clearCart(cart.getId());
            return true;
        }
        return false;
    }
}