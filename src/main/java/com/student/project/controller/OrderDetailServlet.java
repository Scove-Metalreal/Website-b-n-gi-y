package com.student.project.controller;

import java.io.IOException;
import java.util.List;
import com.student.project.model.Order;
import com.student.project.model.User;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
/**
 * Servlet implementation class OrderDetailServlet
 */
@WebServlet("/order-detail")
public class OrderDetailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("account");
        try {
            long orderId = Long.parseLong(req.getParameter("id"));
            Order order = orderService.getOrderByIdForUser(orderId, user.getId());
            req.setAttribute("order", order);
            req.getRequestDispatcher("/views/order-detail.jsp").forward(req, resp);
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/account");
        }
    }
}


