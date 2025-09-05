<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng Nhập</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
</head>
<body>
    <div class="container" style="max-width: 500px; margin-top: 50px;">
        <h2>ĐĂNG NHẬP</h2>
        
        <c:if test="${param.register == 'success'}">
            <p style="color: green;">Đăng ký thành công! Vui lòng đăng nhập.</p>
        </c:if>

        <p style="color: red;">${error}</p>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>E-MAIL *</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="form-group">
                <label>MẬT KHẨU *</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn">ĐĂNG NHẬP</button>
            hoặc <a href="${pageContext.request.contextPath}/register">Tạo tài khoản mới</a>
        </form>
    </div>
</body>
</html>