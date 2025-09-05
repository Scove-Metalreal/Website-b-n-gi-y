<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<c:choose>
    <c:when test="${not empty product}">
        <title>Cập nhật Sản phẩm</title>
    </c:when>
    <c:otherwise>
        <title>Thêm Sản Phẩm Mới</title>
    </c:otherwise>
</c:choose>
<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
<style>
    body {
        background-color: #f8f9fa;
    }
    .card {
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    .card-header {
        background: linear-gradient(45deg, #007bff, #6610f2);
        color: #fff;
        border-radius: 12px 12px 0 0;
        text-align: center;
        font-size: 20px;
        font-weight: 600;
        padding: 15px;
    }
    .form-label {
        font-weight: 500;
        margin-top: 10px;
    }
    .btn {
        border-radius: 6px;
        padding: 8px 20px;
    }
    .btn-primary {
        background: linear-gradient(45deg, #007bff, #6610f2);
        border: none;
    }
    .btn-primary:hover {
        background: linear-gradient(45deg, #0056b3, #520dc2);
    }
</style>
</head>
<body>
<div class="container" style="margin-top: 60px; max-width: 650px;">
    <div class="card">
        <div class="card-header">
            <c:choose>
                <c:when test="${not empty product}">
                    <i class="fas fa-edit"></i> Cập nhật Sản phẩm
                </c:when>
                <c:otherwise>
                    <i class="fas fa-plus-circle"></i> Thêm Sản Phẩm Mới
                </c:otherwise>
            </c:choose>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/product/edit" method="post">
                <input type="hidden" name="id" value="${product.id}">
                
                <div class="mb-3">
                    <label class="form-label">Tên sản phẩm</label>
                    <input type="text" name="name" class="form-control" 
                           value="${product.name}" required placeholder="Nhập tên sản phẩm">
                </div>
                <div class="mb-3">
                    <label class="form-label">Mô tả</label>
                    <textarea name="description" class="form-control" rows="3" 
                              placeholder="Mô tả chi tiết sản phẩm">${product.description}</textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label">Giá bán (VND)</label>
                    <input type="number" name="price" class="form-control" 
                           value="${product.price}" required placeholder="Nhập giá bán">
                </div>
                <div class="mb-3">
                    <label class="form-label">Thương hiệu (Hãng)</label>
                    <select name="brandId" class="form-control">
                        <c:forEach items="${brands}" var="brand">
                            <option value="${brand.id}" 
                                <c:if test="${not empty product && brand.id == product.brand.id}">selected</c:if>>
                                ${brand.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label">Danh mục</label>
                    <select name="categoryId" class="form-control">
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.id}" 
                                <c:if test="${not empty product && category.id == product.category.id}">selected</c:if>>
                                ${category.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label">Trạng thái</label>
                    <select name="status" class="form-control">
                        <option value="ACTIVE" <c:if test="${product.status == 'ACTIVE'}">selected</c:if>>Đang bán</option>
                        <option value="INACTIVE" <c:if test="${product.status == 'INACTIVE'}">selected</c:if>>Ngưng bán</option>
                    </select>
                </div>
                
                <div class="d-flex justify-content-between mt-4">
                    <c:choose>
                        <c:when test="${not empty product}">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Lưu thay đổi
                            </button>
                        </c:when>
                        <c:otherwise>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-plus"></i> Thêm
                            </button>
                        </c:otherwise>
                    </c:choose>
                    <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Đóng
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- FontAwesome -->
<script src="https://kit.fontawesome.com/yourcode.js" crossorigin="anonymous"></script>
</body>
</html>
