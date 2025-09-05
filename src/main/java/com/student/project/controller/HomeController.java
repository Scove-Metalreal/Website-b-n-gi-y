package com.student.project.controller;

import java.io.IOException;
import java.util.List;

import com.student.project.model.Product;
import com.student.project.service.IProductService;
import com.student.project.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class HomeController
 * Đây là Controller chính, xử lý yêu cầu cho trang chủ.
 */
@WebServlet(urlPatterns = {"/home", ""}) // Ánh xạ servlet này với URL /home và URL gốc
public class HomeController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private IProductService productService = new ProductService();
	
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		// 1. Gọi service để lấy danh sách 8 sản phẩm mới nhát
		List<Product> products = productService.getLatestProducts(8);
		
		System.out.println("Controller: Sending " + products.size() + " products to JSP.");
		
		// 2. Đặt danh sách sản phẩn vào request scope để jsp có thể truy cập
		request.setAttribute("productList", products);
		
		// 3. Chuyển hướng đến trang index.jsp
		request.getRequestDispatcher("/views/index.jsp").forward(request, response);
	}
}