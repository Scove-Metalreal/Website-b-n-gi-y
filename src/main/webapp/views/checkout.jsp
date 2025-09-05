<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thanh Toán</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    h2 {
        font-weight: bold;
        margin-bottom: 30px;
        color: #222;
    }
    .card {
        border-radius: 12px;
        box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        padding: 25px;
        margin-bottom: 20px;
        background: #fff;
    }
    .card h4 {
        font-weight: bold;
        margin-bottom: 20px;
        color: #333;
    }
    .btn-order {
        width: 100%;
        padding: 14px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        background: #000;
        color: #fff;
        transition: 0.3s;
    }
    .btn-order:hover {
        background: #ff4d4d;
        color: #fff;
    }
    .order-summary {
        border-top: 1px solid #ddd;
        margin-top: 15px;
        padding-top: 15px;
    }
    .order-item {
        display: flex;
        justify-content: space-between;
        margin-bottom: 10px;
        font-size: 14px;
    }
    .order-total {
        font-size: 18px;
        font-weight: bold;
        color: #e63946;
    }
</style>
</head>
<body>
<div class="container" style="margin-top: 50px;">
    <h2><i class="fa fa-shopping-cart"></i> Thanh Toán</h2>
    <div class="row">
        <!-- Form giao hàng -->
        <div class="col-md-7">
            <div class="card">
                <h4><i class="fa fa-truck"></i> Thông tin giao hàng</h4>
                <form action="${pageContext.request.contextPath}/checkout" method="post">
                    <div class="form-group mb-3">
                        <label>Người nhận hàng *</label>
                        <input type="text" name="name" class="form-control" 
                               value="${sessionScope.account.fullName}" required>
                    </div>
                    <div class="form-group mb-3">
                        <label>Điện thoại *</label>
                        <input type="text" name="phone" class="form-control" 
                               value="${sessionScope.account.phoneNumber}" required>
                    </div>
                    <div class="form-group mb-3">
                        <label>Địa chỉ *</label>
                        <textarea name="address" class="form-control" rows="3" required>
${sessionScope.account.address}</textarea>
                    </div>
                    <button type="submit" class="btn-order">
                        <i class="fa fa-check-circle"></i> ĐẶT MUA
                    </button>
                </form>
            </div>
        </div>

        <!-- Đơn hàng -->
        <div class="col-md-5">
            <div class="card">
                <h4><i class="fa fa-receipt"></i> Đơn hàng của bạn</h4>
                <c:forEach items="${cartItems}" var="item">
                    <div class="order-item">
                        <span>${item.product.name} (x${item.quantity})</span>
                        <span>${String.format("%,.0f", item.total)} ₫</span>
                    </div>
                </c:forEach>
                <div class="order-summary">
                    <div class="order-item">
                        <span>Tạm tính:</span>
                        <span>${String.format("%,.0f", subtotal)} ₫</span>
                    </div>
                    <div class="order-item">
                        <span>Phí vận chuyển:</span>
                        <span>30,000 ₫</span>
                    </div>
                    <div class="order-item order-total">
                        <span>Tổng cộng:</span>
                        <span>${String.format("%,.0f", total)} ₫</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
