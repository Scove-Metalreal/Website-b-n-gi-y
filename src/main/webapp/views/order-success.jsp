<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Đặt hàng thành công</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
</head>
<body>
<div class="container" style="text-align: center; margin-top: 100px;">
    <h2>Đặt hàng thành công!</h2>
    <p>Cảm ơn bạn đã mua hàng tại TopShoe, mã đơn hàng của bạn là: <strong>#TS${latestOrder.id}</strong></p>
    <a href="${pageContext.request.contextPath}/home" class="btn">Tiếp tục mua sắm</a>
</div>
</body>
</html>