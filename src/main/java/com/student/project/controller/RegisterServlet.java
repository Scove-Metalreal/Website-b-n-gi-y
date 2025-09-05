package com.student.project.controller;

import java.io.IOException;
import java.sql.Timestamp;

import com.student.project.model.User;
import com.student.project.model.User.Role;
import com.student.project.service.IUserService;
import com.student.project.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Hiển thị trang đăng ký
        req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Lấy thông tin từ form
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phoneNumber = req.getParameter("phoneNumber");
        String password = req.getParameter("password");

        // Tạo đối tượng User
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPhoneNumber(phoneNumber);
        newUser.setPassword(password); // Lưu ý: Mật khẩu chưa được mã hóa
        newUser.setRole(Role.USER); // Mặc định vai trò là USER
        newUser.setCreatedAt(new Timestamp(System.currentTimeMillis()));

        // Gọi Service để xử lý
        boolean isSuccess = userService.registerUser(newUser);

        if (isSuccess) {
            // Nếu thành công, chuyển hướng đến trang đăng nhập với thông báo
            resp.sendRedirect(req.getContextPath() + "/login?register=success");
        } else {
            // Nếu thất bại (email đã tồn tại), quay lại trang đăng ký với thông báo lỗi
            req.setAttribute("error", "Email đã tồn tại. Vui lòng sử dụng email khác.");
            req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
        }
    }
}