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
}