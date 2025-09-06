<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt -->
<html>
<head>
    <!-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác -->
    <meta charset="UTF-8">
    <!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
    <title>Quản lý sản phẩm</title>
    <!-- Nhúng file CSS theme chung của dự án để có giao diện cơ bản -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <!-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Các kiểu CSS tùy chỉnh cho trang quản lý sản phẩm -->
    <style>
        /* Màu nền chung cho body của trang */
        body {
            background-color: #f4f6f9;
        }
        /* Kiểu dáng chung cho card chứa nội dung chính */
        .card {
            border-radius: 12px; /* Bo tròn góc card */
            box-shadow: 0 4px 8px rgba(0,0,0,0.05); /* Đổ bóng nhẹ cho card */
        }
        /* Kiểu dáng cho header của bảng */
        .table th {
            background-color: #f8f9fa; /* Màu nền xám nhạt */
            text-align: center; /* Căn giữa văn bản */
        }
        /* Kiểu dáng cho các ô dữ liệu trong bảng */
        .table td {
            vertical-align: middle; /* Căn giữa theo chiều dọc */
            text-align: center; /* Căn giữa theo chiều ngang */
        }
        /* Kiểu dáng cho nút "Thêm Mới" */
        .btn-add {
            border-radius: 8px; /* Bo tròn góc nút */
        }
        /* Kiểu dáng chung cho các badge (nhãn trạng thái) */
        .badge {
            padding: 6px 10px;
            font-size: 90%;
            border-radius: 8px; /* Bo tròn góc */
        }
        /* Kiểu dáng cho các liên kết hành động trong bảng */
        .action-links a {
            margin: 0 5px; /* Khoảng cách giữa các liên kết */
            text-decoration: none; /* Bỏ gạch chân mặc định */
        }
        /* Hiệu ứng khi di chuột qua các liên kết hành động */
        .action-links a:hover {
            text-decoration: underline; /* Gạch chân khi hover */
        }
    </style>
</head>
<body>
<!-- Container chính của trang, có khoảng cách top -->
<div class="container" style="margin-top: 40px;">
    <!-- Card chứa toàn bộ nội dung quản lý sản phẩm -->
    <div class="card p-4">
        <!-- Phần tiêu đề và nút "Thêm Mới", căn chỉnh giữa hai bên -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="mb-0"><i class="fa-solid fa-boxes-stacked text-primary"></i> Danh Sách Sản Phẩm</h3>
            <!-- Nút liên kết đến trang thêm sản phẩm mới -->
            <a href="${pageContext.request.contextPath}/admin/product/add" class="btn btn-primary btn-add">
                <i class="fa fa-plus"></i> Thêm Mới
            </a>
        </div>

        <!-- Form tìm kiếm và lọc sản phẩm -->
        <form action="${pageContext.request.contextPath}/admin/products" method="get" class="row g-2 mb-3">
            <!-- Trường nhập từ khóa tìm kiếm theo tên sản phẩm -->
            <div class="col-md-4">
                <input type="text" name="keyword" class="form-control" placeholder="Tìm theo tên..." value="${keyword}">
            </div>
            <!-- Dropdown chọn thương hiệu để lọc -->
            <div class="col-md-3">
                <select name="brandId" class="form-control">
                    <option value="">Tất cả thương hiệu</option>
                    <!-- Lặp qua danh sách các thương hiệu để tạo các option -->
                    <c:forEach items="${brands}" var="brand">
                        <option value="${brand.id}" ${brand.id == selectedBrandId ? 'selected' : ''}>${brand.name}</option>
                    </c:forEach>
                </select>
            </div>
            <!-- Dropdown chọn trạng thái sản phẩm để lọc -->
            <div class="col-md-3">
                <select name="status" class="form-control">
                    <option value="">Tất cả trạng thái</option>
                    <option value="ACTIVE" ${'ACTIVE' == selectedStatus ? 'selected' : ''}>Đang bán</option>
                    <option value="INACTIVE" ${'INACTIVE' == selectedStatus ? 'selected' : ''}>Ngưng bán</option>
                </select>
            </div>
            <!-- Nút gửi form tìm kiếm -->
            <div class="col-md-2">
                <button type="submit" class="btn btn-info w-100"><i class="fa fa-search"></i> Tìm kiếm</button>
            </div>
        </form>

        <!-- Bảng hiển thị danh sách sản phẩm -->
        <table class="table table-bordered table-hover  w-100">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Tên sản phẩm</th>
                    <th>Thương hiệu</th>
                    <th>Giá bán</th>
                    <th>Trạng thái</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <!-- Lặp qua danh sách sản phẩm được truyền từ controller -->
                <c:forEach items="${productList}" var="product" varStatus="loop">
                    <tr>
                        <!-- Hiển thị số thứ tự, có tính đến trang hiện tại và số lượng mục trên mỗi trang -->
                        <td>${loop.index + 1 + (currentPage - 1) * 10}</td>
                        <!-- Tên sản phẩm, căn trái -->
                        <td class="text-left">${product.name}</td>
                        <!-- Tên thương hiệu của sản phẩm -->
                        <td>${product.brand.name}</td>
                        <!-- Giá bán sản phẩm, định dạng hiển thị tiền tệ -->
                        <td><strong>${String.format("%,.0f", product.price)} ₫</strong></td>
                        <!-- Trạng thái sản phẩm với badge màu và biểu tượng phù hợp -->
                        <td>
                            <c:if test="${product.status == 'ACTIVE'}">
                                <span class="badge badge-success"><i class="fa fa-check-circle"></i> Đang bán</span>
                            </c:if>
                            <c:if test="${product.status == 'INACTIVE'}">
                                <span class="badge badge-danger"><i class="fa fa-ban"></i> Ngưng bán</span>
                            </c:if>
                        </td>
                        <!-- Các liên kết hành động (Sửa, Ngừng bán/Đăng bán, Xóa) -->
                        <td class="action-links">
                        	<!-- Liên kết đến trang chỉnh sửa sản phẩm -->
                        	<a href="${pageContext.request.contextPath}/admin/product/edit?id=${product.id}" class="text-primary"><i class="fa fa-edit"></i> Sửa</a> |
						    <!-- Liên kết chuyển đổi trạng thái sản phẩm (ACTIVE/INACTIVE) -->
						    <c:choose>
						        <c:when test="${product.status == 'ACTIVE'}">
						            <a href="${pageContext.request.contextPath}/admin/product/toggle-status?id=${product.id}"
						               onclick="return confirm('Bạn có chắc muốn ngừng bán sản phẩm này?');"
						               class="text-primary"
						               >
						               Ngừng bán
						            </a>
						        </c:when>
						        <c:otherwise>
						            <a href="${pageContext.request.contextPath}/admin/product/toggle-status?id=${product.id}"
						               onclick="return confirm('Bạn có chắc muốn đăng bán sản phẩm này?');"
						               class="text-primary">
						               Đăng bán
						            </a>
						        </c:otherwise>
						    </c:choose>
						     | <!-- Liên kết xóa sản phẩm -->
						     <a href="${pageContext.request.contextPath}/admin/product/delete?id=${product.id}"
      							onclick="return confirm('Bạn chắc chắn muốn xóa sản phẩm này?');"  class="text-danger"><i class="fa fa-trash"></i> Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <!-- Thanh phân trang (Pagination) -->
        <nav>
            <ul class="pagination justify-content-center">
                <!-- Lặp từ 1 đến tổng số trang để tạo các nút phân trang -->
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <!-- Xây dựng URL cho mỗi trang, giữ lại các tham số tìm kiếm/lọc hiện có -->
                    <c:url var="pageUrl" value="/admin/products">
                        <c:param name="keyword" value="${keyword}" />
                        <c:param name="brandId" value="${selectedBrandId}" />
                        <c:param name="status" value="${selectedStatus}" />
                        <c:param name="page" value="${i}" />
                    </c:url>
                    <!-- Đánh dấu nút trang hiện tại là 'active' -->
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link" href="${pageUrl}">${i}</a>
                    </li>
                </c:forEach>
            </ul>
        </nav>
    </div>
</div>
</body>
</html>