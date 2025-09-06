<%-- File: /views/order-detail.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<%-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt --%>
<html lang="vi">
<head>
    <%-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác --%>
    <meta charset="UTF-8">
    <%-- Tiêu đề của trang, hiển thị ID đơn hàng động trên tab trình duyệt --%>
    <title>Chi tiết đơn hàng #TS${order.id}</title>
    <%-- Nhúng file CSS theme chung của dự án để có giao diện Bootstrap cơ bản --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<%-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) --%>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%-- Các kiểu CSS tùy chỉnh cho trang chi tiết đơn hàng --%>
    <style>
        /* Kiểu dáng cho container chính của trang chi tiết đơn hàng, điều chỉnh vị trí */
        .order-detail-container {
            margin-top: 80px; /* Đẩy xuống để không bị header che khuất nội dung */
            margin-bottom: 60px; /* Khoảng cách với footer */
        }
        /* Kiểu dáng cho tiêu đề chính của trang */
        .order-detail-title {
            font-weight: bold; /* Chữ đậm */
            margin-bottom: 30px; /* Khoảng cách dưới */
            color: #1d3557; /* Màu chữ xanh đậm */
            text-align: center; /* Căn giữa văn bản */
        }
        /* Kiểu dáng cho các card thông tin đơn hàng */
        .order-info-card {
            background-color: #fff; /* Nền trắng */
            border-radius: 12px; /* Bo tròn góc */
            box-shadow: 0 4px 12px rgba(0,0,0,0.08); /* Đổ bóng nhẹ */
            padding: 25px; /* Khoảng đệm bên trong */
            margin-bottom: 30px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho tiêu đề trong các card thông tin */
        .order-info-card h5 {
            font-weight: bold; /* Chữ đậm */
            color: #1d3557; /* Màu chữ xanh đậm */
            margin-bottom: 15px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho đoạn văn bản trong card thông tin */
        .order-info-card p {
            margin-bottom: 8px; /* Khoảng cách dưới */
            color: #333; /* Màu chữ xám đậm */
        }
        /* Kiểu dáng cho các phần chữ in đậm trong card thông tin */
        .order-info-card p strong {
            color: #000; /* Màu chữ đen */
        }
        /* Kiểu dáng chung cho header và các ô dữ liệu của bảng */
        .table th, .table td {
            vertical-align: middle; /* Căn giữa theo chiều dọc */
            text-align: center; /* Căn giữa theo chiều ngang */
        }
        /* Kiểu dáng riêng cho header của bảng */
        .table th {
            background-color: #f2f2f2; /* Màu nền xám nhạt */
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Kiểu dáng cho phần thông tin sản phẩm trong bảng */
        .product-item-info {
            display: flex; /* Sử dụng flexbox để sắp xếp nội dung */
            align-items: center; /* Căn giữa các mục theo chiều dọc */
            text-align: left; /* Căn trái văn bản */
        }
        /* Kiểu dáng cho hình ảnh sản phẩm trong danh sách chi tiết */
        .product-item-info img {
            width: 60px; /* Chiều rộng */
            height: 60px; /* Chiều cao */
            object-fit: cover; /* Đảm bảo hình ảnh lấp đầy khung mà không bị méo */
            margin-right: 15px; /* Khoảng cách bên phải */
            border-radius: 4px; /* Bo tròn góc nhẹ */
        }
        /* Kiểu dáng cho phần tóm tắt tổng tiền */
        .total-summary {
            background-color: #f8f9fa; /* Nền xám rất nhạt */
            border-radius: 8px; /* Bo tròn góc */
            padding: 20px; /* Khoảng đệm bên trong */
            margin-top: 20px; /* Khoảng cách trên */
            text-align: right; /* Căn phải văn bản */
        }
        /* Kiểu dáng cho tiêu đề trong phần tóm tắt tổng tiền */
        .total-summary h5 {
            font-weight: bold; /* Chữ đậm */
            color: #1d3557; /* Màu chữ xanh đậm */
            margin-bottom: 15px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho đoạn văn bản trong phần tóm tắt tổng tiền */
        .total-summary p {
            margin-bottom: 5px; /* Khoảng cách dưới */
            font-size: 16px; /* Cỡ chữ */
        }
        /* Kiểu dáng cho dòng tổng cộng cuối cùng trong tóm tắt */
        .total-summary .final-total {
            font-size: 20px; /* Cỡ chữ lớn hơn */
            font-weight: bold; /* Chữ đậm */
            color: #e63946; /* Màu đỏ nổi bật */
        }
        /* Kiểu dáng cho phần nút hủy đơn hàng */
        .cancel-order-section {
            text-align: center; /* Căn giữa nội dung */
            margin-top: 30px; /* Khoảng cách trên */
        }
    </style>
</head>
<body>
    <%-- Bao gồm phần Header chung của trang web --%>
    <jsp:include page="common/header.jsp"/>

    <%-- Container chính chứa nội dung chi tiết đơn hàng --%>
    <div class="container order-detail-container">
        <%-- Kiểm tra nếu đối tượng 'order' tồn tại để hiển thị thông tin chi tiết --%>
        <c:if test="${order != null}">
            <%-- Tiêu đề trang hiển thị ID đơn hàng --%>
            <h2 class="order-detail-title"><i class="fa-solid fa-file-invoice"></i> Chi tiết đơn hàng #TS${order.id}</h2>

            <div class="row">
                <%-- Cột hiển thị thông tin giao hàng --%>
                <div class="col-md-6">
                    <div class="order-info-card">
                        <h5>Thông tin giao hàng</h5>
                        <p><strong>Người nhận:</strong> ${order.consigneeName}</p>
                        <p><strong>Điện thoại:</strong> ${order.consigneePhone}</p>
                        <p><strong>Địa chỉ:</strong> ${order.consigneeAddress}</p>
                    </div>
                </div>
                <%-- Cột hiển thị trạng thái đơn hàng --%>
                <div class="col-md-6">
                    <div class="order-info-card">
                        <h5>Trạng thái đơn hàng</h5>
                        <p><strong>Ngày đặt:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm:ss"/></p>
                        <%-- Comment để ghi chú việc bỏ tham chiếu đến updatedAt do không có trong CSDL --%>
                        <%-- <p><strong>Cập nhật cuối:</strong> <fmt:formatDate value="${order.updatedAt}" pattern="dd/MM/yyyy HH:mm:ss"/></p> --%>
                        <p><strong>Phương thức thanh toán:</strong> ${order.paymentMethod}</p>
                        <%-- Hiển thị trạng thái thanh toán với badge màu sắc động --%>
                        <p><strong>Trạng thái thanh toán:</strong> <span class="badge ${order.paymentStatus eq 'Đã thanh toán' ? 'bg-success' : 'bg-warning text-dark'}">${order.paymentStatus}</span></p>
                        <%-- Hiển thị trạng thái vận chuyển với badge màu sắc động --%>
                        <p><strong>Trạng thái vận chuyển:</strong> <span class="badge ${order.deliveryStatus eq 'Đã giao' ? 'bg-success' : (order.deliveryStatus eq 'Đang giao' ? 'bg-info' : 'bg-secondary')}">${order.deliveryStatus}</span></p>
                    </div>
                </div>
            </div>

            <%-- Tiêu đề cho phần sản phẩm trong đơn hàng --%>
            <h4>Sản phẩm trong đơn hàng</h4>
            <%-- Bảng hiển thị danh sách sản phẩm đã đặt --%>
            <table class="table table-bordered table-striped">
                <thead>
                    <tr>
                        <th style="width: 50%;">Sản phẩm</th>
                        <th>Đơn giá</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <%-- Lặp qua từng chi tiết đơn hàng để hiển thị thông tin sản phẩm --%>
                    <c:forEach var="detail" items="${order.orderDetails}"> <%-- Sử dụng orderDetails để lặp --%>
                        <tr>
                            <td>
                                <div class="product-item-info">
                                    <%-- Đường dẫn ảnh sản phẩm, cần thay đổi cho đúng với dữ liệu thực tế --%>
                                    <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" 
                                         alt="${detail.productDetail.product.name}"> 
                                    <div>
                                        <h6 class="mb-0">${detail.productDetail.product.name}</h6>
                                        <small class="text-muted">Size: ${detail.productDetail.size}, Màu: ${detail.productDetail.color}</small>
                                    </div>
                                </div>
                            </td>
                            <td><fmt:formatNumber value="${detail.price}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td> 
                            <td>${detail.quantity}</td> 
                            <td><fmt:formatNumber value="${detail.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td> 
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <%-- Phần tóm tắt tổng tiền của đơn hàng --%>
            <div class="total-summary">
                <%-- Tính toán và hiển thị tạm tính (tổng tiền của tất cả các sản phẩm) --%>
                <c:set var="subtotal" value="0"/>
                <c:forEach var="detail" items="${order.orderDetails}">
                    <c:set var="subtotal" value="${subtotal + detail.totalAmount}"/>
                </c:forEach>
                <p>Tạm tính: <fmt:formatNumber value="${subtotal}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
                <%-- Giả định phí vận chuyển là 0 (miễn phí), có thể tính toán từ Service --%>
                <c:set var="shippingFee" value="0"/> 
                <p>Phí vận chuyển: <fmt:formatNumber value="${shippingFee}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
                <hr>
                <%-- Hiển thị tổng cộng cuối cùng của đơn hàng --%>
                <p class="final-total">Tổng cộng: <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
            </div>

            <%-- Phần nút hủy đơn hàng, chỉ hiển thị nếu đơn hàng ở trạng thái 'Chờ xác nhận' hoặc 'Đang giao' --%>
            <div class="cancel-order-section">
                <%-- Điều kiện để hiển thị nút hủy, so sánh với các giá trị VARCHAR trong CSDL --%>
                <c:if test="${order.deliveryStatus eq 'Chờ xác nhận' || order.deliveryStatus eq 'Đang giao'}"> 
                    <form action="${pageContext.request.contextPath}/cancel-order" method="post" onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này? Hành động này không thể hoàn tác.');">
                        <input type="hidden" name="orderId" value="${order.id}">
                        <button type="submit" class="btn btn-danger btn-lg">
                            <i class="fa-solid fa-times-circle"></i> Hủy đơn hàng
                        </button>
                    </form>
                </c:if>
            </div>

            <%-- Nút quay lại trang lịch sử đơn hàng --%>
            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/account" class="btn btn-secondary">
                    <i class="fa-solid fa-arrow-left"></i> Quay lại lịch sử đơn hàng
                </a>
            </div>

        </c:if>
        <%-- Hiển thị thông báo nếu không tìm thấy đơn hàng --%>
        <c:if test="${order == null}">
            <div class="alert alert-warning text-center mt-5" role="alert">
                <h4>Không tìm thấy chi tiết đơn hàng này.</h4>
                <p>Vui lòng kiểm tra lại mã đơn hàng hoặc liên hệ hỗ trợ.</p>
                <a href="${pageContext.request.contextPath}/account" class="btn btn-primary mt-3">
                    <i class="fa-solid fa-arrow-left"></i> Quay lại lịch sử đơn hàng
                </a>
            </div>
        </c:if>
    </div>

    <%-- Bao gồm phần Footer chung của trang web --%>
    <jsp:include page="common/footer.jsp"/>
</body>
</html>