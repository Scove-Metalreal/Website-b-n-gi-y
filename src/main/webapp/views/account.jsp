<%-- File: /views/account.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tài khoản của tôi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .account-container {
            margin-top: 80px; /* Đẩy xuống để không bị header che */
            margin-bottom: 60px;
        }
        .account-title {
            font-weight: bold;
            margin-bottom: 30px;
            color: #1d3557;
            text-align: center;
        }
        .table th, .table td {
            vertical-align: middle;
            text-align: center;
        }
        .table th {
            background-color: #f2f2f2;
            color: #1d3557;
        }
        .table a {
            color: #007bff;
            text-decoration: none;
        }
        .table a:hover {
            text-decoration: underline;
        }
        .no-orders-message {
            text-align: center;
            padding: 50px;
            background-color: #f8f9fa;
            border-radius: 8px;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <jsp:include page="common/header.jsp"/>

    <div class="container account-container">
        <h2 class="account-title"><i class="fa-solid fa-clipboard-list"></i> Lịch sử đơn hàng</h2>

        <c:choose>
            <c:when test="${not empty orderHistory}">
                <table class="table table-hover table-bordered">
                    <thead>
                        <tr>
                            <th>Mã đơn hàng</th>
                            <th>Ngày mua</th>
                            <th>Trạng thái thanh toán</th>
                            <th>Trạng thái vận chuyển</th>
                            <th>Tổng tiền</th>
                            <th>Chi tiết</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orderHistory}">
                            <tr>
                                <td>#TS${order.id}</td>
                                <td><fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
                                <td>${order.paymentStatus}</td>
                                <td>${order.deliveryStatus}</td>
                                <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/order-detail?id=${order.id}" class="btn btn-sm btn-info">
                                        <i class="fa-solid fa-eye"></i> Xem
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-orders-message">
                    <h3>Bạn chưa có đơn hàng nào.</h3>
                    <p>Hãy khám phá các sản phẩm tuyệt vời của chúng tôi và bắt đầu mua sắm!</p>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">
                        <i class="fa-solid fa-cart-shopping"></i> Mua sắm ngay
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
        
    </div>

    <!-- Footer -->
    <jsp:include page="common/footer.jsp"/>
</body>
</html>