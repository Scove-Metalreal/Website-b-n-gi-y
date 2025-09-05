<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="-8">
<title>Chi tiết Đơn hàng #${order.id}</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    body {
        background-color: #f4f6f9;
    }
    .card {
        border-radius: 12px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    }
    .table th {
        background-color: #f8f9fa;
        text-align: center;
    }
    .table td {
        vertical-align: middle;
        text-align: center;
    }
    .badge {
        padding: 6px 10px;
        font-size: 90%;
        border-radius: 8px;
    }
    .btn {
        margin-right: 10px;
        border-radius: 8px;
    }
    .btn-success {
        background-color: #28a745;
        border-color: #28a745;
    }
    .btn-primary {
        background-color: #007bff;
        border-color: #007bff;
    }
    .btn-danger {
        background-color: #dc3545;
        border-color: #dc3545;
    }
    .btn-warning {
        background-color: #ffc107;
        border-color: #ffc107;
    }
</style>
</head>
<body>
<div class="container" style="margin-top: 50px;">
    <c:if test="${not empty order}">
        <h3><i class="fa-solid fa-receipt text-primary"></i> Đơn Hàng #TS${order.id} - ${order.deliveryStatus}</h3>
        <div class="card mt-3">
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Người nhận hàng:</strong> ${order.consigneeName}</p>
                        <p><strong>Địa chỉ nhận hàng:</strong> ${order.consigneeAddress}</p>
                        <p><strong>Trạng thái thanh toán:</strong> 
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
                    <div class="col-md-6">
                        <p><strong>Số điện thoại:</strong> ${order.consigneePhone}</p>
                        <p><strong>Hình thức thanh toán:</strong> <span class="badge badge-info">${order.paymentMethod}</span></p>
                        <p><strong>Trạng thái vận chuyển:</strong> 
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
                <hr>
                <form action="${pageContext.request.contextPath}/admin/order/update-status" method="post" style="display: inline;">
                    <input type="hidden" name="orderId" value="${order.id}">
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
                            <button type="submit" name="newStatus" value="Đang giao hàng lần 2" class="btn btn-warning"> aprecia thất bại, giao lại lần 2</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-danger" 
                                    onclick="return confirm('Bạn chắc chắn muốn hủy đơn hàng này?');">Hủy đơn hàng</button>
                        </c:when>
                        <c:when test="${order.deliveryStatus == 'Đang giao hàng lần 2'}">
                            <button type="submit" name="newStatus" value="Giao hàng thành công" class="btn btn-success">Giao hàng thành công</button>
                            <button type="submit" name="newStatus" value="Đã hủy" class="btn btn-warning"
                                    onclick="return confirm('Giao hàng không thành công sẽ hủy đơn. Bạn chắc chứ?');">Giao hàng không thành công</button>
                        </c:when>
                        <c:otherwise>
                            <p>Đơn hàng đã ở trạng thái cuối cùng.</p>
                        </c:otherwise>
                    </c:choose>
                </form>
            </div>
        </div>
        <h4 class="mt-4">Chi tiết sản phẩm</h4>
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
                    <c:forEach items="${order.orderDetails}" var="detail">
                        <tr>
                            <td>${detail.productDetail.product.name}</td>
                            <td>${detail.productDetail.size}</td>
                            <td><fmt:formatNumber value="${detail.price}" type="currency" currencyCode="VND" /></td>
                            <td>${detail.quantity}</td>
                            <td><fmt:formatNumber value="${detail.totalAmount}" type="currency" currencyCode="VND" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
    <c:if test="${empty order}">
        <p>Không tìm thấy đơn hàng.</p>
    </c:if>
</div>
</body>
</html>