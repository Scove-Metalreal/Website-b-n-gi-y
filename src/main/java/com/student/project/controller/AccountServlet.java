// File: src/main/java/com/student/project/controller/AccountServlet.java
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

@WebServlet("/account")
public class AccountServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IOrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("account");
        List<Order> orderHistory = orderService.getOrdersByUserId(user.getId());
        req.setAttribute("orderHistory", orderHistory);
        req.getRequestDispatcher("/views/account.jsp").forward(req, resp);
    }
}