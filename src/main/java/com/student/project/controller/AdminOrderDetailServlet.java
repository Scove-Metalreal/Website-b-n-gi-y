package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.Order;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/admin/order/detail")
public class AdminOrderDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            long orderId = Long.parseLong(req.getParameter("id"));
            Order order = orderService.getOrderById(orderId);

            req.setAttribute("order", order);
            req.getRequestDispatcher("/views/admin/order-detail.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
        }
    }
}