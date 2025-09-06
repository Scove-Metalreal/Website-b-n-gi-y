package com.student.project.controller;

import java.io.IOException;

import com.student.project.model.Cart;
import com.student.project.model.User;
import com.student.project.service.CartService;
import com.student.project.service.ICartService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private ICartService cartService = new CartService();

	 @Override
	 protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	     User user = (User) req.getSession().getAttribute("account");
	     Cart cart = cartService.getCartByUserId(user.getId());
	     req.setAttribute("cart", cart);
	     req.getRequestDispatcher("/views/cart.jsp").forward(req, resp);
	 }
}