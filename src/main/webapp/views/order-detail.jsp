<%-- File: /views/order-detail.jsp --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng #TS${order.id}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .order-detail-container {
            margin-top: 80px; /* Đẩy xuống để không bị header che */
            margin-bottom: 60px;
        }
        .order-detail-title {
            font-weight: bold;
            margin-bottom: 30px;
            color: #1d3557;
            text-align: center;
        }
        .order-info-card {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            padding: 25px;
            margin-bottom: 30px;
        }
        .order-info-card h5 {
            font-weight: bold;
            color: #1d3557;
            margin-bottom: 15px;
        }
        .order-info-card p {
            margin-bottom: 8px;
            color: #333;
        }
        .order-info-card p strong {
            color: #000;
        }
        .table th, .table td {
            vertical-align: middle;
            text-align: center;
        }
        .table th {
            background-color: #f2f2f2;
            color: #1d3557;
        }
        .product-item-info {
            display: flex;
            align-items: center;
            text-align: left;
        }
        .product-item-info img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            margin-right: 15px;
            border-radius: 4px;
        }
        .total-summary {
            background-color: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-top: 20px;
            text-align: right;
        }
        .total-summary h5 {
            font-weight: bold;
            color: #1d3557;
            margin-bottom: 15px;
        }
        .total-summary p {
            margin-bottom: 5px;
            font-size: 16px;
        }
        .total-summary .final-total {
            font-size: 20px;
            font-weight: bold;
            color: #e63946;
        }
        .cancel-order-section {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <jsp:include page="common/header.jsp"/>

    <div class="container order-detail-container">
        <c:if test="${order != null}">
            <h2 class="order-detail-title"><i class="fa-solid fa-file-invoice"></i> Chi tiết đơn hàng #TS${order.id}</h2>

            <div class="row">
                <div class="col-md-6">
                    <div class="order-info-card">
                        <h5>Thông tin giao hàng</h5>
                        <p><strong>Người nhận:</strong> ${order.consigneeName}</p>
                        <p><strong>Điện thoại:</strong> ${order.consigneePhone}</p>
                        <p><strong>Địa chỉ:</strong> ${order.consigneeAddress}</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="order-info-card">
                        <h5>Trạng thái đơn hàng</h5>
                        <p><strong>Ngày đặt:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm:ss"/></p>
                        <%-- XÓA THAM CHIẾU ĐẾN updatedAt vì không có trong CSDL --%>
                        <%-- <p><strong>Cập nhật cuối:</strong> <fmt:formatDate value="${order.updatedAt}" pattern="dd/MM/yyyy HH:mm:ss"/></p> --%>
                        <p><strong>Phương thức thanh toán:</strong> ${order.paymentMethod}</p>
                        <p><strong>Trạng thái thanh toán:</strong> <span class="badge ${order.paymentStatus eq 'Đã thanh toán' ? 'bg-success' : 'bg-warning text-dark'}">${order.paymentStatus}</span></p>
                        <p><strong>Trạng thái vận chuyển:</strong> <span class="badge ${order.deliveryStatus eq 'Đã giao' ? 'bg-success' : (order.deliveryStatus eq 'Đang giao' ? 'bg-info' : 'bg-secondary')}">${order.deliveryStatus}</span></p>
                    </div>
                </div>
            </div>

            <h4>Sản phẩm trong đơn hàng</h4>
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
                    <c:forEach var="detail" items="${order.orderDetails}"> <%-- Đổi tên từ orderItems sang orderDetails --%>
                        <tr>
                            <td>
                                <div class="product-item-info">
                                    <%-- Thay đổi đường dẫn ảnh sản phẩm cho đúng với dữ liệu của bạn --%>
                                    <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" 
                                         alt="${detail.productDetail.product.name}"> <%-- Đổi item thành detail --%>
                                    <div>
                                        <h6 class="mb-0">${detail.productDetail.product.name}</h6>
                                        <small class="text-muted">Size: ${detail.productDetail.size}, Màu: ${detail.productDetail.color}</small>
                                    </div>
                                </div>
                            </td>
                            <td><fmt:formatNumber value="${detail.price}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td> <%-- Đổi item thành detail --%>
                            <td>${detail.quantity}</td> <%-- Đổi item thành detail --%>
                            <td><fmt:formatNumber value="${detail.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</td> <%-- Đổi item.subtotal thành detail.totalAmount --%>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="total-summary">
                <%-- Tạm tính (tổng tiền các sản phẩm) --%>
                <c:set var="subtotal" value="0"/>
                <c:forEach var="detail" items="${order.orderDetails}">
                    <c:set var="subtotal" value="${subtotal + detail.totalAmount}"/>
                </c:forEach>
                <p>Tạm tính: <fmt:formatNumber value="${subtotal}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
                <%-- Phí vận chuyển không có trong DB, nên hardcode hoặc tính ở Service --%>
                <c:set var="shippingFee" value="0"/> <%-- Giả định miễn phí --%>
                <p>Phí vận chuyển: <fmt:formatNumber value="${shippingFee}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
                <hr>
                <p class="final-total">Tổng cộng: <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0"/>₫</p>
            </div>

            <div class="cancel-order-section">
                <%-- So sánh với các giá trị VARCHAR trong DB --%>
                <c:if test="${order.deliveryStatus eq 'Chờ xác nhận' || order.deliveryStatus eq 'Đang giao'}"> <%-- Đã sửa giá trị so sánh --%>
                    <form action="${pageContext.request.contextPath}/cancel-order" method="post" onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này? Hành động này không thể hoàn tác.');">
                        <input type="hidden" name="orderId" value="${order.id}">
                        <button type="submit" class="btn btn-danger btn-lg">
                            <i class="fa-solid fa-times-circle"></i> Hủy đơn hàng
                        </button>
                    </form>
                </c:if>
            </div>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/account" class="btn btn-secondary">
                    <i class="fa-solid fa-arrow-left"></i> Quay lại lịch sử đơn hàng
                </a>
            </div>

        </c:if>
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

    <!-- Footer -->
    <jsp:include page="common/footer.jsp"/>
</body>
</html>