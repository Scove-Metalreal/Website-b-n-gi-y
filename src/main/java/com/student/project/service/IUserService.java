package com.student.project.service;

import com.student.project.model.User;

public interface IUserService {
    /**
     * Xử lý logic đăng ký người dùng mới.
     * @param user Đối tượng User chứa thông tin đăng ký.
     * @return true nếu đăng ký thành công, false nếu email đã tồn tại.
     */
    boolean registerUser(User user);
    
    /**
     * Xử lý logic đăng nhập.
     * @param email Email người dùng nhập.
     * @param password Mật khẩu người dùng nhập.
     * @return Đối tượng User nếu đăng nhập thành công, ngược lại trả về null.
     */
    User loginUser(String email, String password);
}