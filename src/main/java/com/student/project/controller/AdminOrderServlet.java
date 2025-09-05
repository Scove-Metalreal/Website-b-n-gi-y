package com.student.project.controller;

import com.student.project.model.Order;
import com.student.project.service.IOrderService;
import com.student.project.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        final int PAGE_SIZE = 10;

        // Lấy các tham số
        String keyword = req.getParameter("keyword");
        String paymentMethod = req.getParameter("paymentMethod");
        String paymentStatus = req.getParameter("paymentStatus");
        String deliveryStatus = req.getParameter("deliveryStatus");
        String pageStr = req.getParameter("page");
        int pageNumber = (pageStr != null && !pageStr.isEmpty()) ? Integer.parseInt(pageStr) : 1;

        // Gọi service để lấy dữ liệu đã lọc
        List<Order> orderList = orderService.searchOrders(keyword, paymentMethod, paymentStatus, deliveryStatus, pageNumber, PAGE_SIZE);
        long totalOrders = orderService.getTotalOrderCountBySearch(keyword, paymentMethod, paymentStatus, deliveryStatus);
        int totalPages = (int) Math.ceil((double) totalOrders / PAGE_SIZE);

        // Gửi dữ liệu sang JSP
        req.setAttribute("orderList", orderList);
        req.setAttribute("currentPage", pageNumber);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("keyword", keyword);
        req.setAttribute("paymentMethod", paymentMethod);
        req.setAttribute("paymentStatus", paymentStatus);
        req.setAttribute("deliveryStatus", deliveryStatus);

        req.getRequestDispatcher("/views/admin/order-list.jsp").forward(req, resp);
    }
}