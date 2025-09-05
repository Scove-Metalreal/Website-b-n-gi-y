package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.User;
import com.student.project.service.IUserService;
import com.student.project.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = "/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);       
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = userService.loginUser(email, password);

        if (user != null) {
            // Đăng nhập thành công, lưu thông tin user vào Session
            HttpSession session = req.getSession();
            session.setAttribute("account", user);
            
            // Chuyển hướng về trang chủ
            resp.sendRedirect(req.getContextPath() + "/home");
        } else {
            // Đăng nhập thất bại, quay lại trang đăng nhập với thông báo lỗi
            req.setAttribute("error", "Email hoặc mật khẩu không chính xác.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
        }
    }
}