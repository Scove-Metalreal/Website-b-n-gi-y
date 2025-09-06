<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<!-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt -->
<html>
<head>
<meta charset="UTF-8">
<!-- Thiết lập tiêu đề trang động dựa trên việc có hay không có đối tượng sản phẩm (product) -->
<c:choose>
    <c:when test="${not empty product}">
        <title>Cập nhật Sản phẩm</title> <!-- Tiêu đề khi cập nhật sản phẩm -->
    </c:when>
    <c:otherwise>
        <title>Thêm Sản Phẩm Mới</title> <!-- Tiêu đề khi thêm sản phẩm mới -->
    </c:otherwise>
</c:choose>
<!-- Nhúng file CSS theme chung của dự án để có giao diện cơ bản -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<!-- Các kiểu CSS tùy chỉnh cho trang thêm/cập nhật sản phẩm -->
<style>
    /* Màu nền chung cho body của trang */
    body {
        background-color: #f8f9fa; /* Light gray background */
    }
    /* Kiểu dáng chung cho card chứa form */
    .card {
        border-radius: 12px; /* Bo tròn góc card */
        box-shadow: 0 4px 12px rgba(0,0,0,0.1); /* Đổ bóng nhẹ cho card */
    }
    /* Kiểu dáng cho phần header của card */
    .card-header {
        background: linear-gradient(45deg, #007bff, #6610f2); /* Gradient màu xanh tím */
        color: #fff; /* Màu chữ trắng */
        border-radius: 12px 12px 0 0; /* Bo tròn góc trên */
        text-align: center; /* Căn giữa văn bản */
        font-size: 20px; /* Cỡ chữ */
        font-weight: 600; /* Độ đậm chữ */
        padding: 15px; /* Khoảng đệm bên trong */
    }
    /* Kiểu dáng cho nhãn của các trường form */
    .form-label {
        font-weight: 500; /* Độ đậm chữ */
        margin-top: 10px; /* Khoảng cách trên */
    }
    /* Kiểu dáng chung cho các nút */
    .btn {
        border-radius: 6px; /* Bo tròn góc nút */
        padding: 8px 20px; /* Khoảng đệm bên trong nút */
    }
    /* Kiểu dáng riêng cho nút chính (primary) */
    .btn-primary {
        background: linear-gradient(45deg, #007bff, #6610f2); /* Gradient màu xanh tím */
        border: none; /* Bỏ viền */
    }
    /* Hiệu ứng khi di chuột qua nút chính */
    .btn-primary:hover {
        background: linear-gradient(45deg, #0056b3, #520dc2); /* Gradient màu tối hơn */
    }
</style>
</head>
<body>
<!-- Container chính của trang, căn giữa và giới hạn chiều rộng -->
<div class="container" style="margin-top: 60px; max-width: 650px;">
    <div class="card">
        <!-- Phần header của card, hiển thị tiêu đề động (Thêm/Cập nhật) -->
        <div class="card-header">
            <c:choose>
                <c:when test="${not empty product}">
                    <i class="fas fa-edit"></i> Cập nhật Sản phẩm <!-- Icon và tiêu đề khi cập nhật -->
                </c:when>
                <c:otherwise>
                    <i class="fas fa-plus-circle"></i> Thêm Sản Phẩm Mới <!-- Icon và tiêu đề khi thêm mới -->
                </c:otherwise>
            </c:choose>
        </div>
        <!-- Phần thân của card, chứa form -->
        <div class="card-body">
            <!-- Form gửi dữ liệu sản phẩm, luôn trỏ về /admin/product/edit để xử lý cả thêm và cập nhật -->
            <form action="${pageContext.request.contextPath}/admin/product/edit" method="post">
                <!-- Trường ẩn để lưu ID sản phẩm. Nếu là thêm mới thì rỗng, nếu là cập nhật thì có ID -->
                <input type="hidden" name="id" value="${product.id}">
                
                <!-- Trường nhập tên sản phẩm -->
                <div class="mb-3">
                    <label class="form-label">Tên sản phẩm</label>
                    <input type="text" name="name" class="form-control" 
                           value="${product.name}" required placeholder="Nhập tên sản phẩm">
                </div>
                <!-- Trường nhập mô tả sản phẩm (textarea) -->
                <div class="mb-3">
                    <label class="form-label">Mô tả</label>
                    <textarea name="description" class="form-control" rows="3" 
                              placeholder="Mô tả chi tiết sản phẩm">${product.description}</textarea>
                </div>
                <!-- Trường nhập giá bán sản phẩm -->
                <div class="mb-3">
                    <label class="form-label">Giá bán (VND)</label>
                    <input type="number" name="price" class="form-control" 
                           value="${product.price}" required placeholder="Nhập giá bán">
                </div>
                <!-- Dropdown chọn Thương hiệu -->
                <div class="mb-3">
                    <label class="form-label">Thương hiệu (Hãng)</label>
                    <select name="brandId" class="form-control">
                        <!-- Lặp qua danh sách các thương hiệu để tạo các option -->
                        <c:forEach items="${brands}" var="brand">
                            <option value="${brand.id}" >
                                <!-- Đánh dấu 'selected' nếu là sản phẩm đang được cập nhật và khớp thương hiệu -->
                                <c:if test="${not empty product && brand.id == product.brand.id}">selected</c:if>>
                                ${brand.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <!-- Dropdown chọn Danh mục -->
                <div class="mb-3">
                    <label class="form-label">Danh mục</label>
                    <select name="categoryId" class="form-control">
                        <!-- Lặp qua danh sách các danh mục để tạo các option -->
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.id}" >
                                <!-- Đánh dấu 'selected' nếu là sản phẩm đang được cập nhật và khớp danh mục -->
                                <c:if test="${not empty product && category.id == product.category.id}">selected</c:if>>
                                ${category.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <!-- Dropdown chọn Trạng thái sản phẩm -->
                <div class="mb-3">
                    <label class="form-label">Trạng thái</label>
                    <select name="status" class="form-control">
                        <!-- Các option cho trạng thái sản phẩm (ACTIVE/INACTIVE) -->
                        <option value="ACTIVE" <c:if test="${product.status == 'ACTIVE'}">selected</c:if>>Đang bán</option>
                        <option value="INACTIVE" <c:if test="${product.status == 'INACTIVE'}">selected</c:if>>Ngưng bán</option>
                    </select>
                </div>
                
                <!-- Nhóm nút hành động (Lưu/Thêm và Đóng) -->
                <div class="d-flex justify-content-between mt-4">
                    <c:choose>
                        <c:when test="${not empty product}">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Lưu thay đổi <!-- Nút lưu khi cập nhật -->
                            </button>
                        </c:when>
                        <c:otherwise>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-plus"></i> Thêm <!-- Nút thêm khi tạo mới -->
                            </button>
                        </c:otherwise>
                    </c:choose>
                    <!-- Nút Đóng, quay về trang danh sách sản phẩm -->
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Đóng
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Script của FontAwesome (cần thay 'yourcode.js' bằng mã thực tế của bạn nếu có) -->
<script src="https://kit.fontawesome.com/yourcode.js" crossorigin="anonymous"></script>
</body>
</html>