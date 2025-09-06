<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu là tiếng Việt -->
<html lang="vi">
<head>
    <!-- Định nghĩa bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác -->
    <meta charset="UTF-8">
    <!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
    <title>Đăng nhập Admin - TopShoe</title>
    <!-- Nhúng thư viện Bootstrap CSS phiên bản 5.3.3 từ CDN để tạo giao diện responsive và hiện đại -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <!-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Định nghĩa các kiểu CSS tùy chỉnh cho trang đăng nhập Admin -->
    <style>
        /* Thiết lập màu nền, font chữ và căn giữa nội dung trên toàn bộ body */
        body {
            background-color: #e9ecef; /* Nền màu xám nhạt */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center; /* Căn giữa theo chiều ngang */
            align-items: center; /* Căn giữa theo chiều dọc */
            min-height: 100vh; /* Đảm bảo chiếm toàn bộ chiều cao màn hình */
            margin: 0; /* Bỏ margin mặc định */
        }
        /* Kiểu cho khung card đăng nhập */
        .login-card {
            background-color: #ffffff; /* Nền trắng */
            border-radius: 15px; /* Bo tròn góc */
            box-shadow: 0 8px 25px rgba(0,0,0,0.1); /* Đổ bóng */
            padding: 40px; /* Khoảng đệm bên trong */
            max-width: 450px; /* Chiều rộng tối đa */
            width: 100%; /* Chiếm toàn bộ chiều rộng có sẵn */
            text-align: center; /* Căn giữa nội dung văn bản */
        }
        /* Kiểu cho tiêu đề "Đăng nhập Admin" */
        .login-card h2 {
            font-size: 2rem;
            font-weight: 700;
            color: #343a40;
            margin-bottom: 30px;
        }
        /* Kiểu cho nhãn của các trường input */
        .login-card .form-label {
            font-weight: 600;
            color: #495057;
        }
        /* Kiểu cho các trường input */
        .login-card .form-control {
            border-radius: 8px; /* Bo tròn góc input */
            padding: 12px 15px; /* Khoảng đệm bên trong input */
            border: 1px solid #ced4da; /* Viền input */
            transition: border-color 0.2s ease-in-out, box-shadow 0.2s ease-in-out; /* Hiệu ứng chuyển tiếp khi focus */
        }
        /* Kiểu khi input được focus */
        .login-card .form-control:focus {
            border-color: #80bdff; /* Màu viền khi focus */
            box-shadow: 0 0 0 0.25rem rgba(0,123,255,.25); /* Đổ bóng khi focus */
        }
        /* Kiểu cho nút Đăng nhập */
        .btn-login {
            background-color: #007bff; /* Màu nền xanh primary */
            border: none;
            border-radius: 8px;
            padding: 12px 25px;
            font-size: 1.1rem;
            font-weight: 600;
            transition: background-color 0.2s ease-in-out, transform 0.2s ease-in-out; /* Hiệu ứng chuyển tiếp */
            width: 100%; /* Chiếm toàn bộ chiều rộng */
            margin-top: 20px;
        }
        /* Kiểu khi di chuột qua nút Đăng nhập */
        .btn-login:hover {
            background-color: #0056b3; /* Màu nền tối hơn khi hover */
            transform: translateY(-2px); /* Di chuyển nút lên trên một chút */
        }
        /* Kiểu cho các thông báo (alert) */
        .alert {
            margin-top: 20px;
            border-radius: 8px;
        }
        /* Kiểu cho biểu tượng người dùng admin */
        .login-icon {
            font-size: 3rem; /* Kích thước biểu tượng */
            color: #007bff; /* Màu xanh primary */
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- Khung card chứa form đăng nhập -->
    <div class="login-card">
        <!-- Biểu tượng người dùng admin -->
        <i class="fas fa-user-shield login-icon"></i>
        <!-- Tiêu đề trang đăng nhập -->
        <h2>Đăng nhập Admin</h2>

        <!-- Hiển thị thông báo lỗi nếu có -->
        <!-- Sử dụng JSTL 'c:if' để kiểm tra nếu biến 'error' trong requestScope không rỗng -->
        <c:if test="${not empty error}">
            <!-- Hiển thị một alert Bootstrap màu đỏ cho thông báo lỗi -->
            <div class="alert alert-danger" role="alert">
                ${error} <!-- In ra nội dung của biến 'error' -->
            </div>
        </c:if>

        <!-- Form đăng nhập, gửi dữ liệu bằng phương thức POST đến URL /admin/login -->
        <form action="${pageContext.request.contextPath}/admin/login" method="post">
            <!-- Nhóm trường input cho Email -->
            <div class="mb-3 text-start">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="Nhập email" required>
            </div>
            <!-- Nhóm trường input cho Mật khẩu -->
            <div class="mb-3 text-start">
                <label for="password" class="form-label">Mật khẩu</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu" required>
            </div>
            <!-- Nút gửi form đăng nhập -->
            <button type="submit" class="btn btn-primary btn-login">
                <!-- Biểu tượng và văn bản cho nút -->
                <i class="fas fa-sign-in-alt me-2"></i> Đăng nhập
            </button>
        </form>
    </div>

    <!-- Nhúng thư viện Bootstrap JS (gồm Popper.js) từ CDN để hỗ trợ các thành phần tương tác -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>