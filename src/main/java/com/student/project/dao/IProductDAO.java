package com.student.project.dao;

import java.util.List;
import com.student.project.model.Product;
import com.student.project.model.ProductDetail;

public interface IProductDAO {
    /**
     * Lấy một danh sách các sản phẩm mới nhất.
     * @param limit Số lượng sản phẩm tối đa cần lấy.
     * @return Danh sách các đối tượng Product.
     */
    List<Product> findLatestProducts(int limit);
    
    /**
     * Tìm một sản phẩm bằng ID của nó.
     * @param id ID của sản phẩm cần tìm.
     * @return Đối tượng Product nếu tìm thấy, ngược lại trả về null.
     */
    Product findById(long id);
    
    /**
     * Tìm một ProductDetail bất kỳ thuộc về một Product.
     * @param productId ID của Product.
     * @return một đối tượng ProductDetail hoặc null nếu không tìm thấy.
     */
    ProductDetail findFirstDetailByProductId(Long productId);
    

	/**
	 * Lấy tất cả sản phẩm với phân trang.
	 * @param pageNumber Số trang hiện tại (bắt đầu từ 1).
	 * @param pageSize Số sản phẩm trên mỗi trang.
	 * @return Danh sách sản phẩm.
	 */
	List<Product> findAll(int pageNumber, int pageSize);
	
	/**
	 * Đếm tổng số sản phẩm trong CSDL.
	 * @return Tổng số sản phẩm.
	 */
	long countAll();
	
	
	void insert(Product product);
	
	 /**
     * Tìm kiếm sản phẩm theo nhiều tiêu chí với phân trang.
     * @param keyword Từ khóa tìm kiếm (cho tên sản phẩm).
     * @param brandId ID của thương hiệu.
     * @param status Trạng thái sản phẩm.
     * @param pageNumber Trang hiện tại.
     * @param pageSize Số sản phẩm trên trang.
     * @return Danh sách sản phẩm thỏa mãn điều kiện.
     */
    List<Product> search(String keyword, Long brandId, String status, int pageNumber, int pageSize);

    /**
     * Đếm tổng số sản phẩm theo các tiêu chí tìm kiếm.
     * @param keyword Từ khóa tìm kiếm.
     * @param brandId ID của thương hiệu.
     * @param status Trạng thái sản phẩm.
     * @return Tổng số sản phẩm thỏa mãn.
     */
    long countBySearch(String keyword, Long brandId, String status);
    
    
    /**
     * Cập nhật thông tin một sản phẩm.
     * @param product Đối tượng Product chứa thông tin mới.
     */
    void update(Product product);
    
    List<Product> searchProducts(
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
    );
    
    public List<String> findDistinctColors(Long productId);
    public List<Integer> findDistinctSizes(Long productId);
    ProductDetail findProductDetailByProductIdAndSizeAndColor(Long productId, int size, String color);
    
    long countBySearch(
            String keyword,
            Long brandId,
            Long categoryId,
            Double minPrice,
            Double maxPrice,
            Integer size,
            String color,
            String status
    );
    
    
}