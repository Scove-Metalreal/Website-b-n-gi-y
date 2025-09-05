<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ Hàng</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        .cart-container {
            margin-top: 50px;
        }
        .cart-title {
            font-weight: 700;
            margin-bottom: 25px;
            text-transform: uppercase;
            color: #1d3557;
        }
        .cart-table th {
            background-color: #f1f1f1;
            text-align: center;
        }
        .cart-table td {
            vertical-align: middle;
            text-align: center;
        }
        .cart-product {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .cart-product img {
            width: 60px;
            height: 60px;
            object-fit: contain;
            border-radius: 6px;
            border: 1px solid #ddd;
        }
        .btn-checkout {
            background-color: #e63946;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            color: #fff;
            transition: 0.3s;
        }
        .btn-checkout:hover {
            background-color: #c82333;
        }
        .btn-continue {
            background-color: #1d3557;
            color: #fff;
            border-radius: 8px;
            padding: 10px 20px;
            font-size: 16px;
            margin-right: 10px;
            transition: 0.3s;
        }
        .btn-continue:hover {
            background-color: #457b9d;
            color: #fff;
        }
        .cart-empty {
            text-align: center;
            font-size: 18px;
            margin: 50px 0;
            color: #555;
        }
        .cart-actions {
            margin-top: 20px;
            text-align: right;
        }
    </style>
</head>
<body>
    <div class="container cart-container">
        <h2 class="cart-title">Giỏ Hàng</h2>

        <c:choose>
            <c:when test="${sessionScope.cart != null && not empty sessionScope.cart.items}">
                <table class="table cart-table table-bordered align-middle">
                    <thead>
                        <tr>
                            <th>Sản phẩm</th>
                            <th>Đơn giá</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${sessionScope.cart.items}" var="item">
                            <tr>
                                <td>
                                    <div class="cart-product">
                                        <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${item.product.name}">
                                        <span>${item.product.name}</span>
                                    </div>
                                </td>
                                <td>${String.format("%,.0f", item.product.price)} ₫</td>
                                <td>${item.quantity}</td>
                                <td>${String.format("%,.0f", item.product.price * item.quantity)} ₫</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <div class="cart-actions">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-continue">← Tiếp tục mua sắm</a>
                    <a href="${pageContext.request.contextPath}/checkout" class="btn btn-checkout">Tiến hành thanh toán</a>
                </div>
            </c:when>

            <c:otherwise>
                <p class="cart-empty">🛒 Giỏ hàng của bạn đang trống.</p>
                <div class="text-center">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-continue">Bắt đầu mua sắm</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
