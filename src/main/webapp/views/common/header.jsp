<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    .navbar-nav {
        list-style: none !important;
        padding-left: 0;
        margin-bottom: 0;
    }
</style>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container d-flex justify-content-between align-items-center">
        <%-- Logo --%>
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">
            <img src="${pageContext.request.contextPath}/templates/shopper/images/custom/logo.png" 
                 alt="TopShoe Logo" style="max-height: 40px;">
        </a>

        <%-- Nav links --%>
        <ul class="navbar-nav d-flex flex-row ms-auto align-items-center">
            <li class="nav-item mx-3">
                <a class="nav-link" href="${pageContext.request.contextPath}/home">Trang Chủ</a>
            </li>
            <li class="nav-item mx-3">
                <a class="nav-link" href="${pageContext.request.contextPath}/products">Sản phẩm</a>
            </li>
            <li class="nav-item mx-3">
                <a class="nav-link" href="${pageContext.request.contextPath}/about">Giới thiệu</a>
            </li>
            <li class="nav-item mx-3">
                <a class="nav-link" href="${pageContext.request.contextPath}/contact">Liên hệ</a>
            </li>

            <%-- Giỏ hàng --%>
            <c:if test="${not empty sessionScope.account}">
	            <li class="nav-item mx-3">
	                <a class="nav-link position-relative" href="${pageContext.request.contextPath}/cart">
	                    <i class="fa fa-shopping-cart"></i> Giỏ hàng
	                    <c:if test="${not empty sessionScope.cart.items}">
	                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill">
	                            ${sessionScope.cart.items.size()}
	                        </span>
	                    </c:if>
	                </a>
	            </li>
            </c:if>

            <%-- User --%>
            <c:choose>
                <c:when test="${not empty sessionScope.account}">
                    <%-- Hiển thị tên đầy đủ của người dùng và liên kết đến trang tài khoản --%>
                    <li class="nav-item mx-3">
                        <a class="nav-link" href="${pageContext.request.contextPath}/account">
                            Chào, ${sessionScope.account.fullName}
                        </a>
                    </li>
                    <%-- Nút đăng xuất --%>
                    <li class="nav-item mx-3">
                        <a class="nav-link text-danger" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                    </li>
                </c:when>
                <c:otherwise>
                    <%-- Nút đăng nhập --%>
                    <li class="nav-item mx-3">
                        <a class="nav-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                    </li>
                    <%-- Nút đăng ký (có kiểu dáng nút Bootstrap) --%>
                    <li class="nav-item mx-3">
                        <a class="btn btn-sm btn-primary" href="${pageContext.request.contextPath}/register">Đăng ký</a>
                    </li>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
</nav>