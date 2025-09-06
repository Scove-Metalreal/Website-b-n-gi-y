<%-- File: /views/cart.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt -->
<html lang="vi">
<head>
    <!-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác -->
    <meta charset="UTF-8">
    <!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
    <title>Giỏ Hàng Của Bạn</title>
    
	<!-- Nhúng file CSS theme chung của dự án để có giao diện cơ bản -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<!-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) -->
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Bao gồm phần Header chung của trang web. Lưu ý: Thường header được đặt sau thẻ <title> nhưng trước <style> hoặc <body> -->
    <!-- Trong trường hợp này, vì header.jsp chứa các link CSS/JS riêng, nên vị trí này có thể gây xung đột hoặc dư thừa -->
    <!-- Tuy nhiên, để tuân thủ yêu cầu "không ảnh hưởng đến nội dung code", tôi giữ nguyên vị trí -->
    <jsp:include page="common/header.jsp"/>
    <!-- Các kiểu CSS tùy chỉnh cho trang giỏ hàng -->
    <style>
        /* Kiểu dáng cho container chính của giỏ hàng */
        .cart-container { margin: 40px auto; } /* Căn giữa và tạo khoảng cách trên dưới */
        /* Kiểu dáng cho tiêu đề giỏ hàng */
        .cart-title { font-weight: bold; margin-bottom: 25px; } /* Chữ đậm, khoảng cách dưới */
        /* Kiểu dáng chung cho các ô header và ô dữ liệu trong bảng */
        .table th, .table td { vertical-align: middle; text-align: center; } /* Căn giữa cả chiều dọc và ngang */
        /* Kiểu dáng cho phần thông tin sản phẩm trong bảng */
        .product-info { display: flex; align-items: center; text-align: left; } /* Sắp xếp flex, căn giữa theo chiều dọc */
        /* Kiểu dáng cho hình ảnh sản phẩm trong giỏ hàng */
        .product-info img { width: 80px; height: 80px; object-fit: cover; margin-right: 15px; border-radius: 8px; } /* Kích thước, bo tròn góc */
        /* Kiểu dáng cho các nút hành động */
        .action-btn { margin: 0 5px; } /* Khoảng cách giữa các nút */
        /* Style cho input số lượng */
        .quantity-input {
            width: 50px; /* Chiều rộng cố định */
            text-align: center; /* Căn giữa văn bản */
            border: 1px solid #ced4da; /* Viền */
            border-radius: 0.25rem; /* Bo tròn góc */
            height: calc(1.5em + .75rem + 2px); /* Tương tự chiều cao của button để căn chỉnh */
        }
    </style>
</head>
<body>
    <!-- Container chính chứa nội dung giỏ hàng -->
    <div class="container cart-container">
        <!-- Tiêu đề trang "Giỏ Hàng Của Bạn" -->
        <h2 class="cart-title">Giỏ Hàng Của Bạn</h2>

        <!-- Hiển thị thông báo thành công nếu có trong session -->
        <c:if test="${not empty sessionScope.successMessage}">
		    <div class="alert alert-success" role="alert">
		        ${sessionScope.successMessage}
		    </div>
		    <!-- Xóa thông báo khỏi session sau khi hiển thị -->
		    <c:remove var="successMessage" scope="session" />
		</c:if>
		<!-- Hiển thị thông báo lỗi nếu có trong session -->
		<c:if test="${not empty sessionScope.errorMessage}">
		    <div class="alert alert-danger" role="alert">
		        ${sessionScope.errorMessage}
		    </div>
		    <!-- Xóa thông báo khỏi session sau khi hiển thị -->
		    <c:remove var="errorMessage" scope="session" />
		</c:if>

        <!-- Kiểm tra nếu giỏ hàng không rỗng để hiển thị nội dung giỏ hàng -->
<c:choose>
            <c:when test="${cart != null && not empty cart.items}">
                <%-- Bảng hiển thị danh sách các sản phẩm trong giỏ hàng --%>
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th style="width: 45%;">Sản phẩm</th>
                            <th class="text-center">Đơn giá</th>
                            <th class="text-center" style="width: 15%;">Số lượng</th>
                            <th class="text-center">Thành tiền</th>
                            <th></th> <%-- Cột cho nút xóa --%>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- Lặp qua từng mục sản phẩm trong giỏ hàng --%>
                        <c:forEach var="item" items="${cart.items}">
                            <tr>
                                <td>
                                    <div class="product-info">
                                        <%-- Hình ảnh sản phẩm. Lưu ý: Đường dẫn hình ảnh đang là tĩnh --%>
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
                                    <%-- Hiển thị đơn giá sản phẩm, định dạng tiền tệ --%>
                                    <fmt:formatNumber value="${item.productDetail.product.price}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫
                                </td>
                                <td class="text-center">
                                    <%-- Form nhỏ để cập nhật số lượng sản phẩm --%>
                                    <form action="${pageContext.request.contextPath}/update-cart" method="post" class="d-flex justify-content-center align-items-center">
                                        <%-- Trường ẩn để lưu ID chi tiết sản phẩm --%>
                                        <input type="hidden" name="productDetailId" value="${item.productDetail.id}">
                                        
                                        <%-- Nút giảm số lượng --%>
                                        <button type="button" class="btn btn-sm btn-outline-secondary action-btn" onclick="updateQuantity(${item.productDetail.id}, -1)">-</button>
                                        <%-- Trường input để nhập/hiển thị số lượng --%>
                                        <input type="number" id="quantity-${item.productDetail.id}" name="newQuantity" 
                                               value="${item.quantity}" min="1" 
                                               class="form-control form-control-sm text-center quantity-input" 
                                               onchange="submitQuantityUpdate(${item.productDetail.id})">
                                        <%-- Nút tăng số lượng --%>
                                        <button type="button" class="btn btn-sm btn-outline-secondary action-btn" onclick="updateQuantity(${item.productDetail.id}, 1)">+</button>
                                    </form>
                                </td>
                                <td class="text-center fw-bold">
                                    <%-- Hiển thị tổng tiền cho từng sản phẩm, định dạng tiền tệ --%>
                                    <fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫
                                </td>
                                <td class="text-center">
                                    <%-- Nút xóa sản phẩm khỏi giỏ hàng --%>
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
                
                <%-- Phần tổng cộng và các nút hành động dưới cùng của giỏ hàng --%>
                <div class="row mt-4 align-items-center">
                    <div class="col-md-6">
                        <%-- Nút "Tiếp tục mua sắm" --%>
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">
                            <i class="fa fa-arrow-left"></i> Tiếp tục mua sắm
                        </a>
                    </div>
                    <div class="col-md-6 text-end">
                        <%-- Hiển thị tổng tiền của toàn bộ giỏ hàng --%>
                        <h4 class="mb-3">Tổng cộng: <fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</h4>
                        <%-- Nút "Tiến hành thanh toán" --%>
                        <a href="${pageContext.request.contextPath}/checkout" class="btn btn-primary btn-lg">
                            Tiến hành thanh toán <i class="fa fa-arrow-right"></i>
                        </a>
                    </div>
                </div>

            </c:when>
            <c:otherwise>
                <%-- Nếu giỏ hàng trống --%>
                <%-- Hiển thị thông báo giỏ hàng trống và nút "Bắt đầu mua sắm" --%>
                <div class="text-center p-5 bg-light rounded">
                    <h4>🛒 Giỏ hàng của bạn đang trống.</h4>
                    <p>Hãy khám phá các sản phẩm tuyệt vời của chúng tôi!</p>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Bắt đầu mua sắm</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Bao gồm phần Footer chung của trang web -->
    <jsp:include page="common/footer.jsp"/>

    <script>
        // Hàm này sẽ được gọi khi nhấn nút '+' hoặc '-' để thay đổi số lượng
        function updateQuantity(productDetailId, change) {
            const quantityInput = document.getElementById('quantity-' + productDetailId);
            let currentQuantity = parseInt(quantityInput.value); // Lấy số lượng hiện tại
            let newQuantity = currentQuantity + change; // Tính số lượng mới

            if (newQuantity < 1) { // Không cho phép số lượng nhỏ hơn 1
                newQuantity = 1;
            }
            
            quantityInput.value = newQuantity; // Cập nhật giá trị vào input
            // Tự động gửi form khi thay đổi số lượng bằng nút
            submitQuantityUpdate(productDetailId);
        }

        // Hàm này sẽ tạo và gửi một form ẩn để cập nhật số lượng sản phẩm trong giỏ hàng
        function submitQuantityUpdate(productDetailId) {
            const quantityInput = document.getElementById('quantity-' + productDetailId);
            const newQuantity = parseInt(quantityInput.value); // Lấy số lượng mới từ input

            // Tạo một form ẩn để gửi yêu cầu POST
            const form = document.createElement('form');
            form.method = 'post'; // Phương thức POST
            form.action = '${pageContext.request.contextPath}/update-cart'; // URL xử lý cập nhật giỏ hàng

            // Tạo input ẩn cho productDetailId
            const productDetailIdInput = document.createElement('input');
            productDetailIdInput.type = 'hidden';
            productDetailIdInput.name = 'productDetailId';
            productDetailIdInput.value = productDetailId;
            form.appendChild(productDetailIdInput);

            // Tạo input ẩn cho newQuantity
            const newQuantityInput = document.createElement('input');
            newQuantityInput.type = 'hidden';
            newQuantityInput.name = 'newQuantity';
            newQuantityInput.value = newQuantity;
            form.appendChild(newQuantityInput);

            // Thêm form vào body và gửi đi
            document.body.appendChild(form);
            form.submit();
        }
    </script>
</body>
</html>