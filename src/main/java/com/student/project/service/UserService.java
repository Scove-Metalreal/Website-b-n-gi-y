package com.student.project.service;

import com.student.project.dao.IUserDAO;
import com.student.project.dao.UserDAO;
import com.student.project.model.User;

public class UserService implements IUserService {

    private IUserDAO userDAO = new UserDAO();

    @Override
    public boolean registerUser(User user) {
        // Business Logic: Kiểm tra xem email đã tồn tại chưa
        if (userDAO.checkEmailExists(user.getEmail())) {
            // Nếu email đã tồn tại, trả về false
            return false;
        }
        
        // (Trong tương lai, bạn có thể thêm logic mã hóa mật khẩu ở đây)
        // user.setPassword(hash(user.getPassword()));
        
        // Gọi DAO để lưu user vào CSDL
        userDAO.insertUser(user);
        return true;
    }

    @Override
    public User loginUser(String email, String password) {
        // (Trong tương lai, bạn sẽ mã hóa password nhập vào trước khi so sánh)
        // String hashedPassword = hash(password);
        // return userDAO.findByEmailAndPassword(email, hashedPassword);
        
        return userDAO.findByEmailAndPassword(email, password);
    }
}