<%-- File: /views/checkout.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<%-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt --%>
<html lang="vi">
<head>
    <%-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác --%>
    <meta charset="UTF-8">
    <%-- Tiêu đề của trang, hiển thị trên tab trình duyệt --%>
    <title>Thanh Toán</title>
    <%-- Nhúng file CSS theme chung của dự án để có giao diện Bootstrap cơ bản --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<%-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) --%>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <%-- Các kiểu CSS tùy chỉnh cho trang thanh toán --%>
    <style>
        /* Màu nền chung cho body của trang */
        body {
            background-color: #f8f9fa; /* Nền xám nhạt */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; /* Font chữ hiện đại */
        }
        /* Kiểu dáng cho container chính của trang thanh toán */
        .checkout-container {
            margin-top: 80px; /* Đẩy xuống để tránh bị header che khuất nội dung */
            margin-bottom: 60px; /* Khoảng cách với footer */
        }
        /* Kiểu dáng cho tiêu đề trang "Thanh Toán" */
        .checkout-title {
            font-weight: 700; /* Chữ rất đậm */
            margin-bottom: 30px; /* Khoảng cách dưới */
            color: #1d3557; /* Màu chữ xanh đậm */
            text-transform: uppercase; /* Chữ hoa */
            text-align: center; /* Căn giữa văn bản */
        }
        /* Kiểu dáng chung cho các card (thông tin giao hàng, tóm tắt đơn hàng) */
        .card {
            border-radius: 12px; /* Bo tròn góc card */
            box-shadow: 0 4px 12px rgba(0,0,0,0.08); /* Đổ bóng nhẹ */
            padding: 25px; /* Khoảng đệm bên trong */
            margin-bottom: 20px; /* Khoảng cách dưới */
            background: #fff; /* Nền trắng */
        }
        /* Kiểu dáng cho tiêu đề trong các card */
        .card h4 {
            font-weight: bold; /* Chữ đậm */
            margin-bottom: 20px; /* Khoảng cách dưới */
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Kiểu dáng cho nút "ĐẶT MUA" */
        .btn-order {
            width: 100%; /* Chiếm toàn bộ chiều rộng */
            padding: 14px; /* Khoảng đệm */
            font-size: 16px; /* Cỡ chữ */
            font-weight: 600; /* Độ đậm chữ */
            border-radius: 8px; /* Bo tròn góc */
            background: #e63946; /* Màu đỏ nổi bật */
            border: none; /* Bỏ viền */
            color: #fff; /* Màu chữ trắng */
            transition: 0.3s; /* Hiệu ứng chuyển động nhẹ */
        }
        /* Hiệu ứng khi di chuột qua nút "ĐẶT MUA" */
        .btn-order:hover {
            background: #c82333; /* Màu đỏ đậm hơn */
        }
        /* Kiểu dáng cho phần tóm tắt tổng tiền đơn hàng */
        .order-summary {
            border-top: 1px solid #ddd; /* Đường viền trên */
            margin-top: 15px; /* Khoảng cách trên */
            padding-top: 15px; /* Khoảng đệm trên */
        }
        /* Kiểu dáng cho từng dòng mục trong tóm tắt đơn hàng */
        .order-item {
            display: flex; /* Sử dụng flexbox */
            justify-content: space-between; /* Căn chỉnh hai bên */
            margin-bottom: 10px; /* Khoảng cách dưới */
            font-size: 15px; /* Cỡ chữ */
        }
        /* Kiểu dáng cho dòng tổng cộng cuối cùng */
        .order-total {
            font-size: 18px; /* Cỡ chữ lớn hơn */
            font-weight: bold; /* Chữ đậm */
            color: #e63946; /* Màu đỏ nổi bật */
        }
        /* Kiểu dáng cho các thông báo (alert) */
        .alert {
            margin-bottom: 20px; /* Khoảng cách dưới */
        }
    </style>
</head>
<body>
    <%-- Bao gồm phần Header chung của trang web --%>
    <jsp:include page="common/header.jsp"/>

    <%-- Container chính chứa nội dung trang thanh toán --%>
    <div class="container checkout-container">
        <%-- Tiêu đề trang "Thanh Toán" với biểu tượng giỏ hàng --%>
        <h2 class="checkout-title"><i class="fa fa-shopping-cart"></i> Thanh Toán</h2>

        <%-- Hiển thị thông báo thành công nếu có trong param từ URL --%>
        <c:if test="${not empty param.successMessage}">
            <div class="alert alert-success" role="alert">
                ${param.successMessage}
            </div>
        </c:if>
        <%-- Hiển thị thông báo lỗi nếu có trong param từ URL --%>
        <c:if test="${not empty param.errorMessage}">
            <div class="alert alert-danger" role="alert">
                ${param.errorMessage}
            </div>
        </c:if>
        <%-- Hiển thị thông báo lỗi xác thực từ requestScope (ví dụ: từ Servlet) --%>
        <c:if test="${not empty requestScope.validationErrors}">
            <div class="alert alert-danger" role="alert">
                Vui lòng kiểm tra lại thông tin đơn hàng:
                <ul>
                    <%-- Lặp qua danh sách các lỗi xác thực để hiển thị --%>
                    <c:forEach var="error" items="${requestScope.validationErrors}">
                        <li>${error}</li>
                    </c:forEach>
                </ul>
            </div>
        </c:if>

        <div class="row">
            <%-- Cột bên trái: Form thông tin giao hàng và đặt hàng --%>
            <div class="col-md-7">
                <div class="card">
                    <h4><i class="fa fa-truck"></i> Thông tin giao hàng</h4>
                    <%-- Form đặt hàng, gửi dữ liệu bằng phương thức POST đến cùng URL --%>
                    <form action="${pageContext.request.contextPath}/checkout" method="post">
                        <%-- Trường nhập tên người nhận --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Người nhận hàng *</label>
                            <input type="text" name="consigneeName" class="form-control" 
                                   value="<c:out value="${sessionScope.account.fullName}" />" required>
                        </div>
                        <%-- Trường nhập số điện thoại --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Điện thoại *</label>
                            <input type="text" name="consigneePhone" class="form-control" 
                                   value="<c:out value="${sessionScope.account.phoneNumber}" />" required>
                        </div>
                        <%-- Trường nhập địa chỉ giao hàng (textarea) --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Địa chỉ *</label>
                            <textarea name="consigneeAddress" class="form-control" rows="3" required><c:out value="${sessionScope.account.address}" /></textarea>
                        </div>
                        
                        <%-- Lựa chọn phương thức thanh toán --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Phương thức thanh toán *</label>
                            <select name="paymentMethod" class="form-select" required>
                                <option value="COD">Thanh toán khi nhận hàng (COD)</option>
                                <option value="ATM">Chuyển khoản ngân hàng (ATM)</option>
                            </select>
                        </div>

                        <%-- Trường nhập ghi chú bổ sung cho đơn hàng (tùy chọn) --%>
                        <div class="form-group mb-3">
                            <label class="form-label">Ghi chú (tùy chọn)</label>
                            <textarea name="orderNotes" class="form-control" rows="2" placeholder="Ví dụ: Giao vào buổi tối, gọi trước khi giao..."></textarea>
                        </div>

                        <%-- Nút gửi form để ĐẶT MUA --%>
                        <button type="submit" class="btn-order">
                            <i class="fa fa-check-circle"></i> ĐẶT MUA
                        </button>
                    </form>
                </div>
            </div>

            <%-- Cột bên phải: Tóm tắt đơn hàng --%>
            <div class="col-md-5">
                <div class="card">
                    <h4><i class="fa fa-receipt"></i> Đơn hàng của bạn</h4>
                    <hr>
                    <%-- Kiểm tra nếu giỏ hàng không rỗng để hiển thị các mục sản phẩm --%>
                    <c:choose>
                        <c:when test="${cart != null && not empty cart.items}">
                            <%-- Lặp qua từng mục sản phẩm trong giỏ hàng để hiển thị --%>
                            <c:forEach items="${cart.items}" var="item">
                                <div class="order-item">
                                    <span>${item.productDetail.product.name} (x${item.quantity})</span>
                                    <%-- Hiển thị tổng tiền cho từng mục sản phẩm, định dạng tiền tệ --%>
                                    <span><fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                            </c:forEach>
                            <hr>
                            <%-- Phần tóm tắt chi phí (tạm tính, phí vận chuyển, tổng cộng) --%>
                            <div class="order-summary">
                                <div class="order-item">
                                    <span>Tạm tính:</span>
                                    <%-- Hiển thị tổng tiền tạm tính của giỏ hàng, định dạng tiền tệ --%>
                                    <span><fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                                <div class="order-item text-muted">
                                    <span>Phí vận chuyển:</span>
                                    <span>Miễn phí</span> <%-- Có thể thay đổi thành giá trị động nếu có phí vận chuyển --%>
                                </div>
                                <hr>
                                <div class="order-item order-total">
                                    <span>Tổng cộng:</span>
                                    <%-- Tổng cộng = Tổng tiền giỏ hàng + phí vận chuyển (hiện đang là 0), định dạng tiền tệ --%>
                                    <span><fmt:formatNumber value="${cart.totalPrice}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</span>
                                </div>
                            </div>
                        </c:when>
                        <%-- Nếu giỏ hàng trống --%>
                        <c:otherwise>
                            <p class="text-center text-muted">Giỏ hàng trống.</p>
                            <%-- Nút quay lại giỏ hàng --%>
                            <a href="${pageContext.request.contextPath}/cart" class="btn btn-sm btn-outline-primary w-100 mt-3">
                                <i class="fa fa-shopping-cart"></i> Quay lại giỏ hàng
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <%-- Bao gồm phần Footer chung của trang web --%>
    <jsp:include page="common/footer.jsp"/>
</body>
</html>