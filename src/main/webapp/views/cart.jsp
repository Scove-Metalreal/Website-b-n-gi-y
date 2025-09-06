<%-- File: /views/cart.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ Hàng Của Bạn</title>
    
	<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <jsp:include page="common/header.jsp"/>
    <style>
        .cart-container { margin: 40px auto; }
        .cart-title { font-weight: bold; margin-bottom: 25px; }
        .table th, .table td { vertical-align: middle; text-align: center; }
        .product-info { display: flex; align-items: center; text-align: left; }
        .product-info img { width: 80px; height: 80px; object-fit: cover; margin-right: 15px; border-radius: 8px; }
        .action-btn { margin: 0 5px; }
        /* Style cho input số lượng */
        .quantity-input {
            width: 50px;
            text-align: center;
            border: 1px solid #ced4da;
            border-radius: 0.25rem;
            height: calc(1.5em + .75rem + 2px); /* Tương tự chiều cao của button */
        }
    </style>
</head>
<body>
    <div class="container cart-container">
        <h2 class="cart-title">Giỏ Hàng Của Bạn</h2>

        <c:if test="${not empty sessionScope.successMessage}">
		    <div class="alert alert-success" role="alert">
		        ${sessionScope.successMessage}
		    </div>
		    <c:remove var="successMessage" scope="session" />
		</c:if>
		<c:if test="${not empty sessionScope.errorMessage}">
		    <div class="alert alert-danger" role="alert">
		        ${sessionScope.errorMessage}
		    </div>
		    <c:remove var="errorMessage" scope="session" />
		</c:if>

        <c:choose>
            <c:when test="${cart != null && not empty cart.items}">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th style="width: 45%;">Sản phẩm</th>
                            <th class="text-center">Đơn giá</th>
                            <th class="text-center" style="width: 15%;">Số lượng</th>
                            <th class="text-center">Thành tiền</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${cart.items}">
                            <tr>
                                <td>
                                    <div class="product-info">
                                        <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" 
                                             alt="${item.productDetail.product.name}">
                                        <div>
                                            <h5 class="mb-1">${item.productDetail.product.name}</h5>
                                            <p class="text-muted small mb-0">
                                                Size: ${item.productDetail.size} - Màu: ${item.productDetail.color}
                                            </p>
                                        </div>
                                    </div>
                                </td>
                                <td class="text-center">
                                    <fmt:formatNumber value="${item.productDetail.product.price}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫
                                </td>
                                <td class="text-center">
                                    <form action="${pageContext.request.contextPath}/update-cart" method="post" class="d-flex justify-content-center align-items-center">
                                        <input type="hidden" name="productDetailId" value="${item.productDetail.id}">
                                        
                                        <button type="button" class="btn btn-sm btn-outline-secondary action-btn" onclick="updateQuantity(${item.productDetail.id}, -1)">-</button>
                                        <input type="number" id="quantity-${item.productDetail.id}" name="newQuantity" 
                                               value="${item.quantity}" min="1" 
                                               class="form-control form-control-sm text-center quantity-input" 
                                               onchange="submitQuantityUpdate(${item.productDetail.id})">
                                        <button type="button" class="btn btn-sm btn-outline-secondary action-btn" onclick="updateQuantity(${item.productDetail.id}, 1)">+</button>
                                    </form>
                                </td>
                                <td class="text-center fw-bold">
                                    <fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫
                                </td>
                                <td class="text-center">
                                    <a href="${pageContext.request.contextPath}/remove-from-cart?productDetailId=${item.productDetail.id}" 
                                       class="btn btn-sm btn-outline-danger" title="Xóa sản phẩm"
                                       onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?');">
                                        <i class="fa fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <div class="row mt-4 align-items-center">
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">
                            <i class="fa fa-arrow-left"></i> Tiếp tục mua sắm
                        </a>
                    </div>
                    <div class="col-md-6 text-end">
                        <h4 class="mb-3">Tổng cộng: <fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</h4>
                        <a href="${pageContext.request.contextPath}/checkout" class="btn btn-primary btn-lg">
                            Tiến hành thanh toán <i class="fa fa-arrow-right"></i>
                        </a>
                    </div>
                </div>

            </c:when>
            <c:otherwise>
                <div class="text-center p-5 bg-light rounded">
                    <h4>🛒 Giỏ hàng của bạn đang trống.</h4>
                    <p>Hãy khám phá các sản phẩm tuyệt vời của chúng tôi!</p>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Bắt đầu mua sắm</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="common/footer.jsp"/>

    <script>
        // Hàm này sẽ được gọi khi nhấn nút '+' hoặc '-'
        function updateQuantity(productDetailId, change) {
            const quantityInput = document.getElementById('quantity-' + productDetailId);
            let currentQuantity = parseInt(quantityInput.value);
            let newQuantity = currentQuantity + change;

            if (newQuantity < 1) { // Không cho phép số lượng nhỏ hơn 1
                newQuantity = 1;
            }
            
            quantityInput.value = newQuantity;
            // Tự động gửi form khi thay đổi số lượng bằng nút
            submitQuantityUpdate(productDetailId);
        }

        // Hàm này sẽ gửi form để cập nhật số lượng
        function submitQuantityUpdate(productDetailId) {
            const quantityInput = document.getElementById('quantity-' + productDetailId);
            const newQuantity = parseInt(quantityInput.value);

            // Tạo một form ẩn để gửi yêu cầu POST
            const form = document.createElement('form');
            form.method = 'post';
            form.action = '${pageContext.request.contextPath}/update-cart';

            const productDetailIdInput = document.createElement('input');
            productDetailIdInput.type = 'hidden';
            productDetailIdInput.name = 'productDetailId';
            productDetailIdInput.value = productDetailId;
            form.appendChild(productDetailIdInput);

            const newQuantityInput = document.createElement('input');
            newQuantityInput.type = 'hidden';
            newQuantityInput.name = 'newQuantity';
            newQuantityInput.value = newQuantity;
            form.appendChild(newQuantityInput);

            document.body.appendChild(form);
            form.submit();
        }
    </script>
</body>
</html>