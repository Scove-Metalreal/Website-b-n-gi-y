package com.student.project.dao;

import com.student.project.model.User;

public interface IUserDAO {
    /**
     * Lưu một người dùng mới vào cơ sở dữ liệu.
     * @param user Đối tượng User cần lưu.
     */
    void insertUser(User user);
    
    /**
     * Kiểm tra xem một email đã tồn tại trong cơ sở dữ liệu hay chưa.
     * @param email Email cần kiểm tra.
     * @return true nếu email đã tồn tại, ngược lại trả về false.
     */
    boolean checkEmailExists(String email);
    
    /**
     * Lấy thông tin người dùng bằng email và mật khẩu (dùng cho chức năng đăng nhập).
     * @param email Email của người dùng.
     * @param password Mật khẩu của người dùng.
     * @return Đối tượng User nếu tìm thấy, ngược lại trả về null.
     */
    User findByEmailAndPassword(String email, String password);
    
    /**
     * Tìm user theo ID
     * @param id ID của user
     * @return User object hoặc null nếu không tìm thấy
     */
    User findById(Long id);
    
    /**
     * Tìm user theo username
     * @param username Username
     * @return User object hoặc null nếu không tìm thấy
     */
    User findByUsername(String username);
    
    /**
     * Tìm user theo email
     * @param email Email
     * @return User object hoặc null nếu không tìm thấy
     */
    User findByEmail(String email);
    
    /**
     * Tạo user mới
     * @param user User object cần tạo
     * @return User object đã được tạo
     */
    User create(User user);
    
    /**
     * Cập nhật thông tin user
     * @param user User object cần cập nhật
     * @return User object đã được cập nhật
     */
    User update(User user);
    
    /**
     * Xóa user
     * @param id ID của user cần xóa
     */
    void delete(Long id);
    
    /**
     * Kiểm tra username đã tồn tại
     * @param username Username cần kiểm tra
     * @return true nếu đã tồn tại, false nếu chưa
     */
    boolean existsByUsername(String username);
    
    /**
     * Kiểm tra email đã tồn tại
     * @param email Email cần kiểm tra
     * @return true nếu đã tồn tại, false nếu chưa
     */
    boolean existsByEmail(String email);
}