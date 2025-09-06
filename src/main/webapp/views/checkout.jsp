<%-- File: /views/checkout.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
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
        .checkout-container {
            margin-top: 80px; /* tránh đè header */
            margin-bottom: 60px;
        }
        .checkout-title {
            font-weight: 700;
            margin-bottom: 30px;
            color: #1d3557;
            text-transform: uppercase;
            text-align: center;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            padding: 25px;
            margin-bottom: 20px;
            background: #fff;
        }
        .card h4 {
            font-weight: bold;
            margin-bottom: 20px;
            color: #1d3557;
        }
        .btn-order {
            width: 100%;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 8px;
            background: #e63946;
            border: none;
            color: #fff;
            transition: 0.3s;
        }
        .btn-order:hover {
            background: #c82333;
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
            font-size: 15px;
        }
        .order-total {
            font-size: 18px;
            font-weight: bold;
            color: #e63946;
        }
        .alert {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <jsp:include page="common/header.jsp"/>

    <div class="container checkout-container">
        <h2 class="checkout-title"><i class="fa fa-shopping-cart"></i> Thanh Toán</h2>

        <c:if test="${not empty param.successMessage}">
            <div class="alert alert-success" role="alert">
                ${param.successMessage}
            </div>
        </c:if>
        <c:if test="${not empty param.errorMessage}">
            <div class="alert alert-danger" role="alert">
                ${param.errorMessage}
            </div>
        </c:if>
        <c:if test="${not empty requestScope.validationErrors}">
            <div class="alert alert-danger" role="alert">
                Vui lòng kiểm tra lại thông tin đơn hàng:
                <ul>
                    <c:forEach var="error" items="${requestScope.validationErrors}">
                        <li>${error}</li>
                    </c:forEach>
                </ul>
            </div>
        </c:if>

        <div class="row">
            <!-- Form giao hàng -->
            <div class="col-md-7">
                <div class="card">
                    <h4><i class="fa fa-truck"></i> Thông tin giao hàng</h4>
                    <form action="${pageContext.request.contextPath}/checkout" method="post">
                        <div class="form-group mb-3">
                            <label class="form-label">Người nhận hàng *</label>
                            <input type="text" name="consigneeName" class="form-control" 
                                   value="<c:out value="${sessionScope.account.fullName}" />" required>
                        </div>
                        <div class="form-group mb-3">
                            <label class="form-label">Điện thoại *</label>
                            <input type="text" name="consigneePhone" class="form-control" 
                                   value="<c:out value="${sessionScope.account.phoneNumber}" />" required>
                        </div>
                        <div class="form-group mb-3">
                            <label class="form-label">Địa chỉ *</label>
                            <textarea name="consigneeAddress" class="form-control" rows="3" required><c:out value="${sessionScope.account.address}" /></textarea>
                        </div>
                        
                        <%-- Thêm lựa chọn phương thức thanh toán --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Phương thức thanh toán *</label>
                            <select name="paymentMethod" class="form-select" required>
                                <option value="COD">Thanh toán khi nhận hàng (COD)</option>
                                <option value="ATM">Chuyển khoản ngân hàng (ATM)</option>
                            </select>
                        </div>

                        <button type="submit" class="btn-order">
                            <i class="fa fa-check-circle"></i> ĐẶT MUA
                        </button>
                    </form>
                </div>
            </div>

            <!-- Tóm tắt đơn hàng -->
            <div class="col-md-5">
                <div class="card">
                    <h4><i class="fa fa-receipt"></i> Đơn hàng của bạn</h4>
                    <hr>
                    <c:choose>
                        <c:when test="${cart != null && not empty cart.items}">
                            <c:forEach items="${cart.items}" var="item">
                                <div class="order-item">
                                    <span>${item.productDetail.product.name} (Size: ${item.productDetail.size}, Màu: ${item.productDetail.color}) (x${item.quantity})</span>
                                    <span><fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                            </c:forEach>
                            <hr>
                            <div class="order-summary">
                                <div class="order-item">
                                    <span>Tạm tính:</span>
                                    <span><fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                                <div class="order-item text-muted">
                                    <span>Phí vận chuyển:</span>
                                    <span>Miễn phí</span>
                                </div>
                                <hr>
                                <div class="order-item order-total">
                                    <span>Tổng cộng:</span>
                                    <span><fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <p class="text-center text-muted">Giỏ hàng trống.</p>
                            <a href="${pageContext.request.contextPath}/cart" class="btn btn-sm btn-outline-primary w-100 mt-3">
                                <i class="fa fa-shopping-cart"></i> Quay lại giỏ hàng
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <jsp:include page="common/footer.jsp"/>
</body>
</html>