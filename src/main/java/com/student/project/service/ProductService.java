package com.student.project.service;

import java.sql.Timestamp;
import java.util.List;
import com.student.project.dao.IProductDAO;
import com.student.project.dao.ProductDAO;
import com.student.project.model.Product;
import com.student.project.model.Product.ProductStatus;
import com.student.project.model.ProductDetail;

public class ProductService implements IProductService {

    private IProductDAO productDAO = new ProductDAO();

    @Override
    public List<Product> getLatestProducts(int limit) {
        return productDAO.findLatestProducts(limit);
    }
    
    @Override
    public Product getProductById(long id) {
        return productDAO.findById(id);
    }
    
    @Override
    public ProductDetail getFirstDetailByProductId(Long productId) {
        return productDAO.findFirstDetailByProductId(productId);
    }
    
    @Override
    public List<Product> getAllProducts(int pageNumber, int pageSize) {
        return productDAO.findAll(pageNumber, pageSize);
    }

    @Override
    public long getTotalProductCount() {
        return productDAO.countAll();
    }
    
    @Override
    public void insert(Product product) {
        productDAO.insert(product);
    }
    
    @Override
    public List<Product> searchProducts(String keyword, Long brandId, String status, int pageNumber, int pageSize) {
        return productDAO.search(keyword, brandId, status, pageNumber, pageSize);
    }

    @Override
    public long getTotalProductCountBySearch(String keyword, Long brandId, String status) {
        return productDAO.countBySearch(keyword, brandId, status);
    }
    
    @Override
    public void toggleProductStatus(long productId) {
        // 1. Lấy sản phẩm hiện tại từ CSDL
        Product product = productDAO.findById(productId);
        
        if (product != null) {
            // 2. Kiểm tra và đảo ngược trạng thái
            if (product.getStatus() == ProductStatus.ACTIVE) {
                product.setStatus(ProductStatus.INACTIVE);
            } else {
                product.setStatus(ProductStatus.ACTIVE);
            }
            
            // 3. Gọi DAO để cập nhật lại vào CSDL
            productDAO.update(product);
        }
    }
    
    @Override
    public void softDeleteProduct(long productId) {
        // 1. Lấy sản phẩm hiện tại
        Product product = productDAO.findById(productId);
        
        if (product != null) {
            // 2. Đánh dấu là đã xóa
            product.setIsDeleted(true);
            
            // 3. Cập nhật thời gian sửa đổi (nếu muốn)
            product.setUpdatedAt(new Timestamp(System.currentTimeMillis()));
            
            // 3. Gọi DAO để cập nhật
            productDAO.update(product);
        }
    }
    
    @Override
    public void updateProduct(Product product) {
        productDAO.update(product);
    }
    
    @Override
    public List<Product> searchProducts(
            String keyword,
            Long brandId,
            Long categoryId,
            Double minPrice,
            Double maxPrice,
            Integer size,
            String color,
            String status,
            int page,
            int pageSize
    ) {
        return productDAO.searchProducts(
                keyword,
                brandId,
                categoryId,
                minPrice,
                maxPrice,
                size,
                color,
                status,
                page,
                pageSize
        );
    }
    
    @Override
    public List<String> findDistinctColorsByProductId(Long productId) {
        return productDAO.findDistinctColors(productId);
    }

    @Override
    public List<Integer> findDistinctSizesByProductId(Long productId) {
        return productDAO.findDistinctSizes(productId);
    }
    
    @Override
    public ProductDetail findByProductIdAndSizeAndColor(Long productId, int size, String color) {
        return productDAO.findProductDetailByProductIdAndSizeAndColor(productId, size, color);
    }
    
    @Override
    public long getTotalProductCountBySearch(String keyword, Long brandId, Long categoryId, Double minPrice, Double maxPrice, Integer size, String color, String status) {
        return productDAO.countBySearch(keyword, brandId, categoryId, minPrice, maxPrice, size, color, status);
    }
}