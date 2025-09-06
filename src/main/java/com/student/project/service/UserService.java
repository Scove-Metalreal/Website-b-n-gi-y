package com.student.project.service;

import com.student.project.dao.IUserDAO;
import com.student.project.dao.UserDAO;
import com.student.project.model.User;

public class UserService implements IUserService {

    private IUserDAO userDAO = new UserDAO();

    @Override
    public boolean registerUser(User user) {
        if (userDAO.checkEmailExists(user.getEmail())) {
            // Nếu email đã tồn tại, trả về false
            return false;
        }
        
        userDAO.insertUser(user);
        return true;
    }

    @Override
    public User loginUser(String email, String password) {
        
        return userDAO.findByEmailAndPassword(email, password);
    }
}