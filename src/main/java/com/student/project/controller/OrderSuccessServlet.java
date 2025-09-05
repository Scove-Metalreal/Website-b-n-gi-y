package com.student.project.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class OrderSuccessServlet
 */
@WebServlet("/order-success")
public class OrderSuccessServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    	 // Kiểm tra xem có thông tin đơn hàng trong session không
        Object order = req.getSession().getAttribute("latestOrder");

        if (order == null) {
            // Nếu không có, nghĩa là người dùng truy cập trực tiếp vào URL này,
            // nên chuyển hướng họ về trang chủ.
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
    	
        req.getRequestDispatcher("/views/order-success.jsp").forward(req, resp);
    }

}
