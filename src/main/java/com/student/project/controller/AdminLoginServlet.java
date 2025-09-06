package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.User;
import com.student.project.model.User.Role;
import com.student.project.service.IUserService;
import com.student.project.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = "/admin/login")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Hiển thị form đăng nhập admin
        req.getRequestDispatcher("/views/admin/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = userService.loginUser(email, password);

        // KIỂM TRA QUAN TRỌNG: User có tồn tại và có phải là ADMIN không?
        if (user != null && user.getRole() == Role.ADMIN) {
            HttpSession session = req.getSession();
            session.setAttribute("account", user);
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard"); // CHUYỂN HƯỚNG ĐẾN /admin/dashboard
        } else {
            // Nếu sai thông tin hoặc không phải admin -> báo lỗi
            req.setAttribute("error", "Email, mật khẩu không đúng hoặc bạn không có quyền truy cập.");
            req.getRequestDispatcher("/views/admin/login.jsp").forward(req, resp);
        }
    }
}