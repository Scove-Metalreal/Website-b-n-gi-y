<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng Ký Tài Khoản</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
</head>
<body>
    <div class="container" style="max-width: 500px; margin-top: 50px;">
        <h2>TẠO TÀI KHOẢN MỚI</h2>
        
        <p style="color: red;">${error}</p>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label>TÊN *</label>
                <input type="text" name="fullName" class="form-control" required>
            </div>
            <div class="form-group">
                <label>E-MAIL *</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="form-group">
                <label>SỐ ĐIỆN THOẠI *</label>
                <input type="text" name="phoneNumber" class="form-control" required>
            </div>
            <div class="form-group">
                <label>MẬT KHẨU *</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn">TẠO</button>
            hoặc <a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a>
        </form>
    </div>
</body>
</html>