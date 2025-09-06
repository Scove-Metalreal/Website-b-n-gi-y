<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bảng điều khiển Admin - TopShoe</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .dashboard-header {
            background-color: #343a40; /* Dark background */
            color: white;
            padding: 2.5rem 1rem;
            text-align: center;
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            margin-bottom: 50px; /* Space for cards to float up */
        }
        .dashboard-header h1 {
            font-size: 2.8rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        .dashboard-header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        .dashboard-card {
            background-color: #ffffff;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform .3s ease-in-out, box-shadow .3s ease-in-out;
            border: none;
            overflow: hidden; /* Ensure card-footer adheres to radius */
        }
        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.2);
        }
        .dashboard-card .card-body {
            padding: 2.5rem;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 180px; /* Ensure consistent card height */
        }
        .dashboard-card .card-footer {
            background-color: #e9ecef; /* Light gray footer */
            color: #495057;
            font-weight: 600;
            padding: 1rem 1.5rem;
            border-top: 1px solid #dee2e6;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .card-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            color: #0d6efd; /* Primary blue */
        }
        .card-icon.orders { color: #198754; } /* Success green for orders */
        .card-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: #343a40;
        }
        .btn-logout {
            margin-top: 1rem;
            border: 1px solid rgba(255,255,255,0.5);
            padding: 0.6rem 1.5rem;
            font-size: 1rem;
        }
    </style>
</head>
<body>
    <div class="dashboard-header">
        <h1>Bảng điều khiển Admin</h1>
        <p>Chào mừng, <strong>${sessionScope.account.fullName}</strong>!</p>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm btn-logout">Đăng xuất</a>
    </div>

    <div class="container" style="margin-top: -80px; position: relative; z-index: 1;">
        <div class="row justify-content-center">
            <div class="col-md-5 mb-4">
                <a href="${pageContext.request.contextPath}/admin/products" class="text-decoration-none">
                    <div class="card dashboard-card h-100">
                        <div class="card-body">
                            <i class="fas fa-boxes-stacked card-icon"></i>
                            <h5 class="card-title mt-3">Quản lý Sản phẩm</h5>
                        </div>
                        <div class="card-footer">
                            Xem & Chỉnh sửa Sản phẩm <i class="fas fa-arrow-circle-right"></i>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-5 mb-4">
                <a href="${pageContext.request.contextPath}/admin/orders" class="text-decoration-none">
                    <div class="card dashboard-card h-100">
                        <div class="card-body">
                            <i class="fas fa-receipt card-icon orders"></i>
                            <h5 class="card-title mt-3">Quản lý Đơn hàng</h5>
                        </div>
                        <div class="card-footer">
                            Xem & Cập nhật Đơn hàng <i class="fas fa-arrow-circle-right"></i>
                        </div>
                    </div>
                </a>
            </div>
            
        </div>
    </div>
    
    <!-- Optional: Add Bootstrap JS for better interactivity if needed -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>