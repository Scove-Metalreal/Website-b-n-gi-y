package com.student.project.controller;

import java.io.IOException;

import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/order/update-status")
public class AdminOrderUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IOrderService orderService = new OrderService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long orderId = Long.parseLong(req.getParameter("orderId"));
        String newStatus = req.getParameter("newStatus");

        if (newStatus != null && !newStatus.isEmpty()) {
            orderService.updateDeliveryStatus(orderId, newStatus);
        }

        // Chuyển hướng về lại trang chi tiết của chính đơn hàng đó
        resp.sendRedirect(req.getContextPath() + "/admin/order/detail?id=" + orderId);
    }
}