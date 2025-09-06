<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu HTML -->
<html>
<head>
<meta charset="UTF-8">
<!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
<title>Quản lý Đơn hàng</title>
<!-- Nhúng file CSS theme chung của dự án -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<!-- Nhúng thư viện Font Awesome để sử dụng các biểu tượng -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<!-- Các kiểu CSS tùy chỉnh cho trang quản lý đơn hàng -->
<style>
    /* Màu nền chung cho body */
    body {
        background-color: #f4f6f9;
    }
    /* Kiểu cho các card thông tin */
    .card {
        border-radius: 12px; /* Bo tròn góc */
        box-shadow: 0 4px 8px rgba(0,0,0,0.05); /* Đổ bóng nhẹ */
    }
    /* Kiểu cho header của bảng */
    .table th {
        background-color: #f8f9fa; /* Màu nền xám nhạt */
        text-align: center; /* Căn giữa văn bản */
    }
    /* Kiểu cho các ô dữ liệu trong bảng */
    .table td {
        vertical-align: middle; /* Căn giữa theo chiều dọc */
        text-align: center; /* Căn giữa theo chiều ngang */
    }
    /* Kiểu chung cho các badge (nhãn trạng thái) */
    .badge {
        padding: 6px 10px;
        font-size: 90%;
        border-radius: 8px; /* Bo tròn góc */
    }
    /* Kiểu cho phân trang (pagination) */
    .pagination {
        justify-content: center; /* Căn giữa các nút phân trang */
    }
</style>
</head>
<body>
<!-- Container chính của trang, có khoảng cách top -->
<div class="container" style="margin-top: 40px;">
    <!-- Card chứa toàn bộ nội dung quản lý đơn hàng -->
    <div class="card p-4">
        <!-- Tiêu đề trang "Danh Sách Đơn Hàng" -->
        <h3 class="mb-3"><i class="fa-solid fa-receipt text-primary"></i> Danh Sách Đơn Hàng</h3>

        <!-- Form tìm kiếm và lọc đơn hàng -->
        <form method="get" action="${pageContext.request.contextPath}/admin/orders" class="mb-4">
            <div class="row">
                <!-- Trường tìm kiếm theo tên người nhận -->
                <div class="col-md-3">
                    <input type="text" name="keyword" class="form-control" placeholder="Tên người nhận" value="${keyword}">
                </div>
                <!-- Dropdown lọc theo phương thức thanh toán -->
                <div class="col-md-3">
                    <select name="paymentMethod" class="form-control">
                        <option value="">Tất cả phương thức TT</option>
                        <option value="COD" ${paymentMethod == 'COD' ? 'selected' : ''}>COD</option>
                        <option value="ATM" ${paymentMethod == 'ATM' ? 'selected' : ''}>ATM</option>
                    </select>
                </div>
                <!-- Dropdown lọc theo trạng thái thanh toán -->
                <div class="col-md-3">
                    <select name="paymentStatus" class="form-control">
                        <option value="">Tất cả trạng thái TT</option>
                        <option value="PAID" ${paymentStatus == 'PAID' ? 'selected' : ''}>Đã thanh toán</option>
                        <option value="UNPAID" ${paymentStatus == 'UNPAID' ? 'selected' : ''}>Chưa thanh toán</option>
                    </select>
                </div>
                <!-- Dropdown lọc theo trạng thái vận chuyển -->
                <div class="col-md-3">
                    <select name="deliveryStatus" class="form-control">
                        <option value="">Tất cả trạng thái VC</option>
                        <option value="Chờ xác nhận" ${deliveryStatus == 'Chờ xác nhận' ? 'selected' : ''}>Chờ xác nhận</option>
                        <option value="Chờ giao hàng" ${deliveryStatus == 'Chờ giao hàng' ? 'selected' : ''}>Chờ giao hàng</option>
                        <option value="Đang giao hàng" ${deliveryStatus == 'Đang giao hàng' ? 'selected' : ''}>Đang giao hàng</option>
                        <option value="Đang giao hàng lần 2" ${deliveryStatus == 'Đang giao hàng lần 2' ? 'selected' : ''}>Đang giao hàng lần 2</option>
                        <option value="Giao hàng thành công" ${deliveryStatus == 'Giao hàng thành công' ? 'selected' : ''}>Giao hàng thành công</option>
                        <option value="Đã hủy" ${deliveryStatus == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                </div>
            </div>
            <!-- Nút gửi form tìm kiếm -->
            <button type="submit" class="btn btn-primary mt-2">Tìm kiếm</button>
        </form>

        <!-- Bảng hiển thị danh sách đơn hàng -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover w-100">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Người nhận hàng</th>
                        <th>Phương thức TT</th>
                        <th>Trạng thái TT</th>
                        <th>Trạng thái vận chuyển</th>
                        <th>Tổng tiền</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Lặp qua danh sách đơn hàng được truyền từ controller -->
                    <c:forEach items="${orderList}" var="order" varStatus="loop">
                        <tr>
                            <!-- Hiển thị số thứ tự, có tính đến trang hiện tại và số lượng mục trên mỗi trang -->
                            <td>${loop.index + 1 + (currentPage - 1) * 10}</td>
                            <!-- Tên người nhận hàng, căn trái -->
                            <td class="text-start">${order.consigneeName}</td>
                            <!-- Phương thức thanh toán với badge màu xanh thông tin -->
                            <td><span class="badge badge-info">${order.paymentMethod}</span></td>
                            <!-- Trạng thái thanh toán với badge màu phù hợp -->
                            <td>
                                <c:choose>
                                    <c:when test="${order.paymentStatus eq 'PAID'}">
                                        <span class="badge badge-success"><i class="fa fa-check-circle"></i> Đã thanh toán</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-warning"><i class="fa fa-clock"></i> Chưa thanh toán</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <!-- Trạng thái vận chuyển với badge màu và biểu tượng phù hợp -->
                            <td>
                                <c:choose>
                                    <c:when test="${order.deliveryStatus eq 'Giao hàng thành công'}">
                                        <span class="badge badge-success"><i class="fa fa-truck"></i> Giao hàng thành công</span>
                                    </c:when>
                                    <c:when test="${order.deliveryStatus eq 'Đang giao hàng' || order.deliveryStatus eq 'Đang giao hàng lần 2'}">
                                        <span class="badge badge-info"><i class="fa fa-shipping-fast"></i> ${order.deliveryStatus}</span>
                                    </c:when>
                                    <c:when test="${order.deliveryStatus eq 'Đã hủy'}">
                                        <span class="badge badge-danger"><i class="fa fa-times-circle"></i> Đã hủy</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-secondary"><i class="fa fa-box"></i> ${order.deliveryStatus}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <!-- Tổng tiền của đơn hàng, định dạng theo đơn vị VND -->
                            <td><strong><fmt:formatNumber value="${order.totalAmount}" type="currency" currencyCode="VND" /></strong></td>
                            <!-- Nút xem chi tiết đơn hàng -->
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/order/detail?id=${order.id}" 
                                   class="text-primary"><i class="fa fa-eye"></i> Xem chi tiết</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- Thanh phân trang -->
        <nav>
            <ul class="pagination">
                <!-- Hiển thị các nút phân trang nếu tổng số trang lớn hơn 0 -->
                <c:if test="${totalPages > 0}">
                    <!-- Lặp từ 1 đến tổng số trang để tạo các nút -->
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <!-- Đánh dấu nút trang hiện tại là 'active' -->
                        <li class="page-item ${currentPage == i ? 'active' : ''}">
                            <!-- Liên kết đến trang tương ứng, giữ lại các tham số tìm kiếm/lọc -->
                            <a class="page-link" href="${pageContext.request.contextPath}/admin/orders?page=${i}&keyword=${keyword}&paymentMethod=${paymentMethod}&paymentStatus=${paymentStatus}&deliveryStatus=${deliveryStatus}">${i}</a>
                        </li>
                    </c:forEach>
                </c:if>
            </ul>
        </nav>
    </div>
</div>
</body>
</html>