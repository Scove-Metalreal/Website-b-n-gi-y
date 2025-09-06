<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<%-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt --%>
<html lang="vi">
<head>
<%-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác --%>
<meta charset="UTF-8">
<%-- Tiêu đề của trang, hiển thị trên tab trình duyệt --%>
<title>Đăng Ký Tài Khoản</title>
<%-- Nhúng file CSS theme chung của dự án để có giao diện Bootstrap cơ bản --%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
</head>
<body>
    <%-- Container chính chứa form đăng ký, giới hạn chiều rộng và căn giữa --%>
    <div class="container" style="max-width: 500px; margin-top: 50px;">
        <%-- Tiêu đề trang đăng ký tài khoản --%>
        <h2>TẠO TÀI KHOẢN MỚI</h2>
        
        <%-- Hiển thị thông báo lỗi nếu biến 'error' được đặt từ Servlet --%>
        <p style="color: red;">${error}</p>

        <%-- Form đăng ký, gửi dữ liệu bằng phương thức POST đến URL /register --%>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <%-- Nhóm trường input cho Tên đầy đủ --%>
            <div class="form-group">
                <label>TÊN *</label>
                <input type="text" name="fullName" class="form-control" required placeholder="Nhập tên đầy đủ của bạn">
            </div>
            <%-- Nhóm trường input cho E-MAIL --%>
            <div class="form-group">
                <label>E-MAIL *</label>
                <input type="email" name="email" class="form-control" required placeholder="Nhập địa chỉ email">
            </div>
            <%-- Nhóm trường input cho SỐ ĐIỆN THOẠI --%>
            <div class="form-group">
                <label>SỐ ĐIỆN THOẠI *</label>
                <input type="text" name="phoneNumber" class="form-control" required placeholder="Nhập số điện thoại">
            </div>
            <%-- Nhóm trường input cho MẬT KHẨU --%>
            <div class="form-group">
                <label>MẬT KHẨU *</label>
                <input type="password" name="password" class="form-control" required placeholder="Nhập mật khẩu">
            </div>
            <%-- Nút gửi form để tạo tài khoản --%>
            <button type="submit" class="btn">TẠO</button>
            <%-- Liên kết để quay lại trang chủ --%>
            hoặc <a href="${pageContext.request.contextPath}/home">Quay lại trang chủ</a>
        </form>
    </div>
</body>
</html>