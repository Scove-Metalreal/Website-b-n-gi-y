<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background-color: #f4f6f9;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }
        .table th {
            background-color: #f8f9fa;
            text-align: center;
        }
        .table td {
            vertical-align: middle;
            text-align: center;
        }
        .btn-add {
            border-radius: 8px;
        }
        .badge {
            padding: 6px 10px;
            font-size: 90%;
            border-radius: 8px;
        }
        .action-links a {
            margin: 0 5px;
            text-decoration: none;
        }
        .action-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container" style="margin-top: 40px;">
    <div class="card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="mb-0"><i class="fa-solid fa-boxes-stacked text-primary"></i> Danh Sách Sản Phẩm</h3>
            <a href="${pageContext.request.contextPath}/admin/product/add" class="btn btn-primary btn-add">
                <i class="fa fa-plus"></i> Thêm Mới
            </a>
        </div>

        <!-- Form tìm kiếm -->
        <form action="${pageContext.request.contextPath}/admin/products" method="get" class="row g-2 mb-3">
            <div class="col-md-4">
                <input type="text" name="keyword" class="form-control" placeholder="Tìm theo tên..." value="${keyword}">
            </div>
            <div class="col-md-3">
                <select name="brandId" class="form-control">
                    <option value="">Tất cả thương hiệu</option>
                    <c:forEach items="${brands}" var="brand">
                        <option value="${brand.id}" ${brand.id == selectedBrandId ? 'selected' : ''}>${brand.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-md-3">
                <select name="status" class="form-control">
                    <option value="">Tất cả trạng thái</option>
                    <option value="ACTIVE" ${'ACTIVE' == selectedStatus ? 'selected' : ''}>Đang bán</option>
                    <option value="INACTIVE" ${'INACTIVE' == selectedStatus ? 'selected' : ''}>Ngưng bán</option>
                </select>
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-info w-100"><i class="fa fa-search"></i> Tìm kiếm</button>
            </div>
        </form>

        <!-- Bảng sản phẩm -->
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
                <c:forEach items="${productList}" var="product" varStatus="loop">
                    <tr>
                        <td>${loop.index + 1 + (currentPage - 1) * 10}</td>
                        <td class="text-left">${product.name}</td>
                        <td>${product.brand.name}</td>
                        <td><strong>${String.format("%,.0f", product.price)} ₫</strong></td>
                        <td>
                            <c:if test="${product.status == 'ACTIVE'}">
                                <span class="badge badge-success"><i class="fa fa-check-circle"></i> Đang bán</span>
                            </c:if>
                            <c:if test="${product.status == 'INACTIVE'}">
                                <span class="badge badge-danger"><i class="fa fa-ban"></i> Ngưng bán</span>
                            </c:if>
                        </td>
                        <td class="action-links">
                        
                        	<a href="${pageContext.request.contextPath}/admin/product/edit?id=${product.id}" class="text-primary"><i class="fa fa-edit"></i> Sửa</a> |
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
						     | <a href="${pageContext.request.contextPath}/admin/product/delete?id=${product.id}"
      							onclick="return confirm('Bạn chắc chắn muốn xóa sản phẩm này?');"  class="text-danger"><i class="fa fa-trash"></i> Xóa</a>
                        
                            
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <!-- Pagination giữ tham số tìm kiếm -->
        <nav>
            <ul class="pagination justify-content-center">
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <c:url var="pageUrl" value="/admin/products">
                        <c:param name="keyword" value="${keyword}" />
                        <c:param name="brandId" value="${selectedBrandId}" />
                        <c:param name="status" value="${selectedStatus}" />
                        <c:param name="page" value="${i}" />
                    </c:url>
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
