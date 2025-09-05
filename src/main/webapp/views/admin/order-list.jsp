<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản lý Đơn hàng</title>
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
    .pagination {
        justify-content: center;
    }
</style>
</head>
<body>
<div class="container" style="margin-top: 40px;">
    <div class="card p-4">
        <h3 class="mb-3"><i class="fa-solid fa-receipt text-primary"></i> Danh Sách Đơn Hàng</h3>

        <!-- Search Form -->
        <form method="get" action="${pageContext.request.contextPath}/admin/orders" class="mb-4">
            <div class="row">
                <div class="col-md-3">
                    <input type="text" name="keyword" class="form-control" placeholder="Tên người nhận" value="${keyword}">
                </div>
                <div class="col-md-3">
                    <select name="paymentMethod" class="form-control">
                        <option value="">Tất cả phương thức TT</option>
                        <option value="COD" ${paymentMethod == 'COD' ? 'selected' : ''}>COD</option>
                        <option value="ATM" ${paymentMethod == 'ATM' ? 'selected' : ''}>ATM</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <select name="paymentStatus" class="form-control">
                        <option value="">Tất cả trạng thái TT</option>
                        <option value="PAID" ${paymentStatus == 'PAID' ? 'selected' : ''}>Đã thanh toán</option>
                        <option value="UNPAID" ${paymentStatus == 'UNPAID' ? 'selected' : ''}>Chưa thanh toán</option>
                    </select>
                </div>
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
            <button type="submit" class="btn btn-primary mt-2">Tìm kiếm</button>
        </form>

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
                    <c:forEach items="${orderList}" var="order" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1 + (currentPage - 1) * 10}</td>
                            <td class="text-start">${order.consigneeName}</td>
                            <td><span class="badge badge-info">${order.paymentMethod}</span></td>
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
                            <td><strong><fmt:formatNumber value="${order.totalAmount}" type="currency" currencyCode="VND" /></strong></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/order/detail?id=${order.id}" 
                                   class="text-primary"><i class="fa fa-eye"></i> Xem chi tiết</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <nav>
            <ul class="pagination">
                <c:if test="${totalPages > 0}">
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <li class="page-item ${currentPage == i ? 'active' : ''}">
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