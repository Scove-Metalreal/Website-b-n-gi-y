<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu HTML -->
<html>
<head>
<meta charset="UTF-8">
<!-- Tiêu đề trang, hiển thị ID đơn hàng động -->
<title>Chi tiết Đơn hàng #TS${order.id}</title>
<!-- Nhúng file CSS theme chung của dự án -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<!-- Nhúng thư viện Font Awesome để sử dụng các biểu tượng -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<!-- Các kiểu CSS tùy chỉnh cho trang chi tiết đơn hàng -->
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
    /* Kiểu chung cho các nút */
    .btn {
        margin-right: 10px;
        border-radius: 8px; /* Bo tròn góc */
    }
    /* Kiểu riêng cho nút thành công (màu xanh lá) */
    .btn-success {
        background-color: #28a745;
        border-color: #28a745;
    }
    /* Kiểu riêng cho nút primary (màu xanh dương) */
    .btn-primary {
        background-color: #007bff;
        border-color: #007bff;
    }
    /* Kiểu riêng cho nút nguy hiểm (màu đỏ) */
    .btn-danger {
        background-color: #dc3545;
        border-color: #dc3545;
    }
    /* Kiểu riêng cho nút cảnh báo (màu vàng) */
    .btn-warning {
        background-color: #ffc107;
        border-color: #ffc107;
    }
</style>
</head>
<body>
<!-- Container chính của trang, có khoảng cách top -->
<div class="container" style="margin-top: 50px;">
    <!-- Kiểm tra nếu đối tượng 'order' không rỗng thì hiển thị thông tin -->
    <c:if test="${not empty order}">
        <!-- Tiêu đề hiển thị ID đơn hàng và trạng thái giao hàng -->
        <h3><i class="fa-solid fa-receipt text-primary"></i> Đơn Hàng #TS${order.id} - ${order.deliveryStatus}</h3>
        <!-- Card chứa thông tin chi tiết đơn hàng -->
        <div class="card mt-3">
            <div class="card-body">
                <div class="row">
                    <!-- Cột bên trái hiển thị thông tin người nhận và trạng thái thanh toán -->
                    <div class="col-md-6">
                        <p><strong>Người nhận hàng:</strong> ${order.consigneeName}</p>
                        <p><strong>Địa chỉ nhận hàng:</strong> ${order.consigneeAddress}</p>
                        <p><strong>Trạng thái thanh toán:</strong> 
                            <!-- Dùng JSTL c:choose để hiển thị badge phù hợp với trạng thái thanh toán -->
                            <c:choose>
                                <c:when test="${order.paymentStatus eq 'PAID'}">
                                    <span class="badge badge-success"><i class="fa fa-check-circle"></i> Đã thanh toán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-warning"><i class="fa fa-clock"></i> Chưa thanh toán</span>
                                </c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                    <!-- Cột bên phải hiển thị số điện thoại, hình thức thanh toán và trạng thái vận chuyển -->
                    <div class="col-md-6">
                        <p><strong>Số điện thoại:</strong> ${order.consigneePhone}</p>
                        <p><strong>Hình thức thanh toán:</strong> <span class="badge badge-info">${order.paymentMethod}</span></p>
                        <p><strong>Trạng thái vận chuyển:</strong> 
                            <!-- Dùng JSTL c:choose để hiển thị badge và biểu tượng phù hợp với trạng thái vận chuyển -->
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
                        </p>
                    </div>
                </div>
                <hr> <!-- Đường phân cách -->
                <!-- Form để cập nhật trạng thái đơn hàng -->
                <form action="${pageContext.request.contextPath}/admin/order/update-status" method="post" style="display: inline;">
                    <!-- Trường ẩn chứa ID đơn hàng -->
                    <input type="hidden" name="orderId" value="${order.id}">
                    <!-- Các nút hành động tùy thuộc vào trạng thái giao hàng hiện tại -->
                    <c:choose>
                        <c:when test="${order.deliveryStatus == 'Chờ xác nhận'}">
                            <button type="submit" name="newStatus" value="Chờ giao hàng" class="btn btn-success">Duyệt đơn hàng này</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-danger" 
                                    onclick="return confirm('Bạn chắc chắn muốn hủy đơn hàng này?');">Hủy đơn hàng</button>
                        </c:when>
                        <c:when test="${order.deliveryStatus == 'Chờ giao hàng'}">
                            <button type="submit" name="newStatus" value="Đang giao hàng" class="btn btn-primary">Bắt đầu giao hàng</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-danger" 
                                    onclick="return confirm('Bạn chắc chắn muốn hủy đơn hàng này?');">Hủy đơn hàng</button>
                        </c:when>
                        <c:when test="${order.deliveryStatus == 'Đang giao hàng'}">
                            <button type="submit" name="newStatus" value="Giao hàng thành công" class="btn btn-success">Giao hàng thành công</button>
                            <button type="submit" name="newStatus" value="Đang giao hàng lần 2" class="btn btn-warning">Giao hàng thất bại, giao lại lần 2</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-danger" 
                                    onclick="return confirm('Bạn chắc chắn muốn hủy đơn hàng này?');">Hủy đơn hàng</button>
                        </c:when>
                        <c:when test="${order.deliveryStatus == 'Đang giao hàng lần 2'}">
                            <button type="submit" name="newStatus" value="Giao hàng thành công" class="btn btn-success">Giao hàng thành công</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-warning"
                                    onclick="return confirm('Giao hàng không thành công sẽ hủy đơn. Bạn chắc chứ?');">Giao hàng không thành công</button>
                        </c:when>
                        <c:otherwise>
                            <!-- Thông báo nếu đơn hàng đã ở trạng thái cuối cùng và không thể thay đổi nữa -->
                            <p>Đơn hàng đã ở trạng thái cuối cùng.</p>
                        </c:otherwise>
                    </c:choose>
                </form>
            </div>
        </div>
        <!-- Tiêu đề cho phần chi tiết sản phẩm -->
        <h4 class="mt-4">Chi tiết sản phẩm</h4>
        <!-- Bảng responsive hiển thị danh sách sản phẩm trong đơn hàng -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>Sản phẩm</th>
                        <th>Size</th>
                        <th>Giá</th>
                        <th>Số lượng</th>
                        <th>Tạm tính</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Lặp qua từng chi tiết đơn hàng (OrderDetail) để hiển thị thông tin sản phẩm -->
                    <c:forEach items="${order.orderDetails}" var="detail">
                        <tr>
                            <td>${detail.productDetail.product.name}</td>
                            <td>${detail.productDetail.size}</td>
                            <!-- Định dạng giá tiền theo đơn vị VND -->
                            <td><fmt:formatNumber value="${detail.price}" type="currency" currencyCode="VND" /></td>
                            <td>${detail.quantity}</td>
                            <!-- Định dạng tổng tiền tạm tính theo đơn vị VND -->
                            <td><fmt:formatNumber value="${detail.totalAmount}" type="currency" currencyCode="VND" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    <!-- Hiển thị thông báo nếu không tìm thấy đơn hàng -->
    <c:if test="${empty order}">
        <p>Không tìm thấy đơn hàng.</p>
    </c:if>
</div>
</body>
</html>