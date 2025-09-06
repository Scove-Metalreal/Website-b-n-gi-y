// File: src/main/java/com/student/project/model/CartItem.java
package com.student.project.model;

import java.math.BigDecimal;

import jakarta.persistence.*;

@Entity
@Table(name = "cart_items")
public class CartItem {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "cart_id", nullable = false)
    private Cart cart;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "product_detail_id", nullable = false)
    private ProductDetail productDetail;
    
    @Column(nullable = false)
    private int quantity;
    
    // Getters and Setters
    public Long getId() { 
        return id; 
    }
    
    public void setId(Long id) { 
        this.id = id; 
    }
    
    public Cart getCart() { 
        return cart; 
    }
    
    public void setCart(Cart cart) { 
        this.cart = cart; 
    }
    
    public ProductDetail getProductDetail() { 
        return productDetail; 
    }
    
    public void setProductDetail(ProductDetail productDetail) { 
        this.productDetail = productDetail; 
    }
    
    public int getQuantity() { 
        return quantity; 
    }
    
    public void setQuantity(int quantity) { 
        this.quantity = quantity; 
    }
    
    /**
     * Lấy giá của sản phẩm (từ product, không phải product_detail)
     * @return Giá sản phẩm
     */
    public BigDecimal getPrice() {
        if (productDetail != null && productDetail.getProduct() != null) {
            return productDetail.getProduct().getPrice();
        }
        return BigDecimal.ZERO;
    }
    
    /**
     * Tính tổng tiền của cart item (giá × số lượng)
     * @return Tổng tiền
     */
    public BigDecimal getTotalPrice() {
        BigDecimal price = getPrice();
        if (price == null) {
            return BigDecimal.ZERO; // Trả về 0 nếu giá là null
        }
        return price.multiply(BigDecimal.valueOf(quantity));
    }
}