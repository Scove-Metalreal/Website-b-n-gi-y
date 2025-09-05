package com.student.project.model;

import java.util.ArrayList;
import java.util.List;

public class Cart {
    private List<CartItem> items;

    public Cart() {
        this.items = new ArrayList<>();
    }

    public List<CartItem> getItems() {
        return items;
    }

    // Thêm một sản phẩm vào giỏ hàng
    public void addItem(Product product, int quantity) {
        // Kiểm tra xem sản phẩm đã có trong giỏ hàng chưa
        for (CartItem item : items) {
            if (item.getProduct().getId().equals(product.getId())) {
                // Nếu có, chỉ cần tăng số lượng
                item.setQuantity(item.getQuantity() + quantity);
                return;
            }
        }
        // Nếu chưa có, thêm mới một CartItem
        items.add(new CartItem(product, quantity));
    }
}