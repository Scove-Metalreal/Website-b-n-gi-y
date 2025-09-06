<%-- File: /views/account.jsp --%>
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
    <title>Tài khoản của tôi</title>
    <%-- Nhúng file CSS theme chung của dự án để có giao diện cơ bản --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<%-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) --%>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <%-- Các kiểu CSS tùy chỉnh cho trang tài khoản người dùng --%>
    <style>
        /* Kiểu dáng cho container chính của trang tài khoản */
        .account-container {
            margin-top: 80px; /* Đẩy xuống để không bị header che */
            margin-bottom: 60px;
        }
        /* Kiểu dáng cho tiêu đề "Lịch sử đơn hàng" */
        .account-title {
            font-weight: bold; /* Chữ đậm */
            margin-bottom: 30px; /* Khoảng cách dưới */
            color: #1d3557; /* Màu chữ xanh đậm */
            text-align: center; /* Căn giữa văn bản */
        }
        /* Kiểu dáng chung cho các ô header và ô dữ liệu trong bảng */
        .table th, .table td {
            vertical-align: middle; /* Căn giữa theo chiều dọc */
            text-align: center; /* Căn giữa theo chiều ngang */
        }
        /* Kiểu dáng riêng cho header của bảng */
        .table th {
            background-color: #f2f2f2; /* Màu nền xám nhạt */
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Kiểu dáng cho các liên kết trong bảng */
        .table a {
            color: #007bff; /* Màu xanh primary */
            text-decoration: none; /* Bỏ gạch chân mặc định */
        }
        /* Hiệu ứng khi di chuột qua các liên kết trong bảng */
        .table a:hover {
            text-decoration: underline; /* Gạch chân khi hover */
        }
        /* Kiểu dáng cho thông báo khi không có đơn hàng nào */
        .no-orders-message {
            text-align: center; /* Căn giữa văn bản */
            padding: 50px; /* Khoảng đệm bên trong */
            background-color: #f8f9fa; /* Màu nền xám rất nhạt */
            border-radius: 8px; /* Bo tròn góc */
            margin-top: 30px; /* Khoảng cách trên */
        }
    </style>
</head>
<body>
    <%-- Bao gồm phần Header chung của trang web --%>
    <jsp:include page="common/header.jsp"/>

    <%-- Container chính chứa nội dung lịch sử đơn hàng --%>
    <div class="container account-container">
        <%-- Tiêu đề "Lịch sử đơn hàng" với biểu tượng --%>
        <h2 class="account-title"><i class="fa-solid fa-clipboard-list"></i> Lịch sử đơn hàng</h2>

        <%-- Kiểm tra điều kiện để hiển thị lịch sử đơn hàng hoặc thông báo không có đơn hàng --%>
        <c:choose>
            <%-- Nếu danh sách lịch sử đơn hàng (orderHistory) không rỗng --%>
            <c:when test="${not empty orderHistory}">
                <%-- Bảng hiển thị lịch sử đơn hàng --%>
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
                        <%-- Lặp qua từng đơn hàng trong danh sách orderHistory --%>
                        <c:forEach var="order" items="${orderHistory}">
                            <tr>
                                <td>#TS${order.id}</td> <%-- Mã đơn hàng --%>
                                <td><fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td> <%-- Ngày mua, định dạng ngày giờ --%>
                                <td>${order.paymentStatus}</td> <%-- Trạng thái thanh toán --%>
                                <td>${order.deliveryStatus}</td> <%-- Trạng thái vận chuyển --%>
                                <%-- Tổng tiền, định dạng tiền tệ không có ký hiệu và 0 số lẻ --%>
                                <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td>
                                <td>
                                    <%-- Nút "Xem chi tiết" đơn hàng --%>
                                    <a href="${pageContext.request.contextPath}/order-detail?id=${order.id}" class="btn btn-sm btn-info">
                                        <i class="fa-solid fa-eye"></i> Xem
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <%-- Nếu danh sách lịch sử đơn hàng rỗng --%>
            <c:otherwise>
                <%-- Hiển thị thông báo khi không có đơn hàng nào --%>
                <div class="no-orders-message">
                    <h3>Bạn chưa có đơn hàng nào.</h3>
                    <p>Hãy khám phá các sản phẩm tuyệt vời của chúng tôi và bắt đầu mua sắm!</p>
                    <%-- Nút "Mua sắm ngay" để khuyến khích người dùng mua hàng --%>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">
                        <i class="fa-solid fa-cart-shopping"></i> Mua sắm ngay
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
        
    </div>

    <%-- Bao gồm phần Footer chung của trang web --%>
    <jsp:include page="common/footer.jsp"/>
</body>
</html>