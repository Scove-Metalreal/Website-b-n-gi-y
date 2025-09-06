<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu là tiếng Việt -->
<html lang="vi">
<head>
    <!-- Định nghĩa bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác -->
    <meta charset="UTF-8">
    <!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
    <title>Bảng điều khiển Admin - TopShoe</title>
    <!-- Nhúng thư viện Bootstrap CSS phiên bản 5.3.3 từ CDN để tạo giao diện responsive và hiện đại -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <!-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Định nghĩa các kiểu CSS tùy chỉnh cho trang Dashboard Admin -->
    <style>
        /* Thiết lập màu nền và font chữ chung cho toàn bộ body */
        body { background-color: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        /* Kiểu cho phần tiêu đề của Dashboard */
        .dashboard-header {
            background-color: #343a40; /* Nền tối */
            color: white; /* Chữ màu trắng */
            padding: 2.5rem 1rem;
            text-align: center;
            border-bottom-left-radius: 15px; /* Bo tròn góc dưới bên trái */
            border-bottom-right-radius: 15px; /* Bo tròn góc dưới bên phải */
            box-shadow: 0 4px 15px rgba(0,0,0,0.2); /* Đổ bóng */
            margin-bottom: 50px; /* Tạo khoảng trống để các card có thể "nổi" lên trên */
        }
        /* Kiểu cho tiêu đề chính trong header */
        .dashboard-header h1 {
            font-size: 2.8rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        /* Kiểu cho đoạn văn bản phụ trong header */
        .dashboard-header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        /* Kiểu chung cho các card trên dashboard */
        .dashboard-card {
            background-color: #ffffff; /* Nền trắng */
            border-radius: 15px; /* Bo tròn góc */
            box-shadow: 0 4px 15px rgba(0,0,0,0.1); /* Đổ bóng nhẹ */
            transition: transform .3s ease-in-out, box-shadow .3s ease-in-out; /* Hiệu ứng chuyển động khi hover */
            border: none; /* Bỏ viền mặc định */
            overflow: hidden; /* Đảm bảo footer cũng tuân thủ bo tròn góc */
        }
        /* Hiệu ứng khi di chuột qua card */
        .dashboard-card:hover {
            transform: translateY(-8px); /* Di chuyển card lên trên một chút */
            box-shadow: 0 12px 30px rgba(0,0,0,0.2); /* Đổ bóng mạnh hơn */
        }
        /* Kiểu cho phần thân của card */
        .dashboard-card .card-body {
            padding: 2.5rem;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 180px; /* Đảm bảo chiều cao thống nhất cho các card */
        }
        /* Kiểu cho phần chân của card */
        .dashboard-card .card-footer {
            background-color: #e9ecef; /* Nền màu xám nhạt */
            color: #495057; /* Chữ màu xám đậm */
            font-weight: 600;
            padding: 1rem 1.5rem;
            border-top: 1px solid #dee2e6; /* Viền trên */
            display: flex;
            align-items: center;
            justify-content: space-between; /* Căn chỉnh các thành phần */
        }
        /* Kiểu cho các biểu tượng trong card */
        .card-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            color: #0d6efd; /* Màu xanh dương chủ đạo */
        }
        /* Kiểu riêng cho biểu tượng đơn hàng */
        .card-icon.orders { color: #198754; } /* Màu xanh lá cây (success) */
        /* Kiểu cho tiêu đề trong card */
        .card-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: #343a40;
        }
        /* Kiểu cho nút Đăng xuất */
        .btn-logout {
            margin-top: 1rem;
            border: 1px solid rgba(255,255,255,0.5); /* Viền màu trắng trong suốt */
            padding: 0.6rem 1.5rem;
            font-size: 1rem;
        }
    </style>
</head>
<body>
    <!-- Phần tiêu đề và thông tin chào mừng của bảng điều khiển Admin -->
    <div class="dashboard-header">
        <h1>Bảng điều khiển Admin</h1>
        <!-- Hiển thị tên đầy đủ của người dùng ADMIN đã đăng nhập từ session -->
        <p>Chào mừng, <strong>${sessionScope.account.fullName}</strong>!</p>
        <!-- Nút đăng xuất, chuyển hướng về trang /logout khi nhấp vào -->
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm btn-logout">Đăng xuất</a>
    </div>

    <!-- Container chính chứa các card chức năng, được đặt chồng lên phần header một chút -->
    <div class="container" style="margin-top: -80px; position: relative; z-index: 1;">
        <!-- Hàng chứa các cột card, căn giữa các cột -->
        <div class="row justify-content-center">
            <!-- Cột cho card "Quản lý Sản phẩm" -->
            <div class="col-md-5 mb-4">
                <!-- Liên kết toàn bộ card đến trang quản lý sản phẩm -->
                <a href="${pageContext.request.contextPath}/admin/products" class="text-decoration-none">
                    <!-- Card hiển thị thông tin quản lý sản phẩm -->
                    <div class="card dashboard-card h-100">
                        <div class="card-body">
                            <!-- Biểu tượng cho sản phẩm -->
                            <i class="fas fa-boxes-stacked card-icon"></i>
                            <h5 class="card-title mt-3">Quản lý Sản phẩm</h5>
                        </div>
                        <div class="card-footer">
                            <!-- Chú thích và biểu tượng mũi tên -->
                            Xem & Chỉnh sửa Sản phẩm <i class="fas fa-arrow-circle-right"></i>
                        </div>
                    </div>
                </a>
            </div>

            <!-- Cột cho card "Quản lý Đơn hàng" -->
            <div class="col-md-5 mb-4">
                <!-- Liên kết toàn bộ card đến trang quản lý đơn hàng -->
                <a href="${pageContext.request.contextPath}/admin/orders" class="text-decoration-none">
                    <!-- Card hiển thị thông tin quản lý đơn hàng -->
                    <div class="card dashboard-card h-100">
                        <div class="card-body">
                            <!-- Biểu tượng cho đơn hàng, với màu sắc khác -->
                            <i class="fas fa-receipt card-icon orders"></i>
                            <h5 class="card-title mt-3">Quản lý Đơn hàng</h5>
                        </div>
                        <div class="card-footer">
                            <!-- Chú thích và biểu tượng mũi tên -->
                            Xem & Cập nhật Đơn hàng <i class="fas fa-arrow-circle-right"></i>
                        </div>
                    </div>
                </a>
            </div>
            
        </div>
    </div>
    
    <!-- Nhúng thư viện Bootstrap JS (gồm Popper.js) từ CDN để hỗ trợ các thành phần tương tác -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>