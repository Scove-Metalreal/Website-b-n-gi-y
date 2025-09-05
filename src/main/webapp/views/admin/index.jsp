<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trang Quản Trị</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background-color: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .dashboard-card {
            margin-top: 100px;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
            padding: 40px;
            background: #fff;
            text-align: center;
        }
        .dashboard-card h1 {
            font-size: 26px;
            font-weight: bold;
            color: #333;
        }
        .dashboard-card p {
            font-size: 16px;
            margin-top: 15px;
            color: #666;
        }
        .btn-manage {
            margin-top: 30px;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="dashboard-card">
            <h1><i class="fa fa-user-shield text-primary"></i> Chào mừng, ${sessionScope.account.fullName}!</h1>
            <p>Đây là trang quản trị website bán giày. Hãy chọn tính năng bạn muốn quản lý.</p>
            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-primary btn-lg btn-manage">
                <i class="fa fa-box"></i> Quản lý sản phẩm
            </a>
        </div>
    </div>
</body>
</html>
