<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Sản Phẩm - TopShoe</title>
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background-color: #f9f9f9;
        }

        .container-custom {
            padding: 30px 15px;
        }

        .sidebar { /* Nếu bạn không dùng sidebar thì có thể bỏ CSS này */
            padding: 20px;
            border-right: 1px solid #eee;
            background: #fff;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .filter-group {
            margin-bottom: 25px;
        }
        .filter-group h5 {
            font-weight: 600;
            margin-bottom: 12px;
        }
        
        .filter-bar {
		    border: 1px solid #eee;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
		}
		.filter-bar label {
		    font-size: 0.9rem;
		    font-weight: 600;
		    margin-bottom: 4px;
            color: #333;
		}

        .product-card {
            border: 1px solid #eee;
            border-radius: 8px;
            overflow: hidden;
            transition: 0.3s;
            background: #fff;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }
        .product-card img {
            max-height: 220px;
            object-fit: contain;
            width: 100%;
            padding: 15px;
            background: #fafafa;
        }
        .product-card .card-body {
            flex-grow: 1;
            padding: 15px;
            text-align: center;
        }
        .product-card .card-title {
            font-size: 1rem;
            font-weight: 600;
            height: 2.5em; /* Giới hạn 2 dòng */
            overflow: hidden;
            margin-bottom: 10px;
        }
        .product-card h5 {
            color: #e74c3c;
            font-weight: bold;
        }
        .product-card .card-footer {
            display: flex;
            justify-content: space-around;
            align-items: center;
            padding: 12px;
            background-color: #f8f9fa;
        }
        .custom-btn {
	        font-size: 14px;      /* cỡ icon */
	        padding: 4px 8px;     /* thu nhỏ khoảng padding */
	        border-radius: 5px;   /* bo góc mềm mại */
	    }
        .product-list-title {
            font-weight: 700;
            color: #1d3557;
            margin-bottom: 25px;
            text-align: center;
        }
    </style>
</head>
<body>
    <jsp:include page="common/header.jsp" />

    <div class="container container-custom">
        <div class="row g-4">
        
			<!-- Filter bar -->
			<div class="filter-bar mb-4 p-3 bg-white rounded shadow-sm">
			    <form action="${pageContext.request.contextPath}/products" method="get">
			        <!-- Thanh tìm kiếm full width -->
			        <div class="row mb-3">
			            <div class="col-12">
			                <div class="input-group">
			                    <input type="text" class="form-control" name="keyword" placeholder="Tìm sản phẩm..."
			                           value="${param.keyword}">
			                    <button class="btn btn-primary" type="submit">
			                        <i class="fa fa-search"></i> Tìm kiếm
			                    </button>
			                </div>
			            </div>
			        </div>
			
			        <!-- Các filter ngang -->
			        <div class="row g-2 align-items-end">
			            <!-- Thương hiệu -->
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Thương hiệu</label>
			                <select class="form-select" name="brandId">
			                    <option value="">Tất cả</option>
			                    <c:forEach var="brand" items="${brands}">
			                        <option value="${brand.id}" ${param.brandId == brand.id ? 'selected' : ''}>${brand.name}</option>
			                    </c:forEach>
			                </select>
			            </div>
			
			            <!-- Danh mục -->
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Danh mục</label>
			                <select class="form-select" name="categoryId">
			                    <option value="">Tất cả</option>
			                    <c:forEach var="category" items="${categories}">
			                        <option value="${category.id}" ${param.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
			                    </c:forEach>
			                </select>
			            </div>
			
			            <!-- Giá -->
			            <div class="col-md-3 col-sm-12">
			                <label class="form-label">Khoảng giá</label>
			                <div class="input-group">
			                    <input type="number" class="form-control" name="minPrice" placeholder="Từ" value="${param.minPrice}">
			                    <input type="number" class="form-control" name="maxPrice" placeholder="Đến" value="${param.maxPrice}">
			                </div>
			            </div>
			
			            <!-- Size -->
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Size</label>
			                <input type="number" class="form-control" name="size" placeholder="VD: 40" value="${param.size}">
			            </div>
			
			            <!-- Màu sắc -->
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Màu sắc</label>
			                <input type="text" class="form-control" name="color" placeholder="VD: Black" value="${param.color}">
			            </div>
			
			            <!-- Nút áp dụng -->
			            <div class="col-md-1 col-sm-12 d-grid">
			                <button type="submit" class="btn btn-dark">
			                    <i class="fa fa-filter"></i>
			                </button>
			            </div>
			        </div>
			
			        <input type="hidden" name="status" value="ACTIVE">
                    <input type="hidden" name="pageSize" value="${pageSize}"> <%-- Giữ pageSize --%>
			    </form>
			</div>


            <!-- Main Content Area -->
            <div class="col-12"> <%-- Không còn sidebar nên col-lg-9 đổi thành col-12 --%>
                <h2 class="product-list-title"><i class="fa-solid fa-shoe-prints"></i> SẢN PHẨM CỦA CHÚNG TÔI</h2>
                <div class="row g-4">
                    <c:choose>
                        <c:when test="${not empty productList}">
                            <c:forEach var="product" items="${productList}">
                                <div class="col-lg-3 col-md-4 col-sm-6 col-12"> <%-- Sửa thành col-lg-3 để có 4 cột trên màn hình lớn --%>
                                    <div class="card product-card">
                                        <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}">
                                            <c:set var="imageUrl" value="${pageContext.request.contextPath}/templates/shopper/images/product/product-small-empty.png" />
                                            <c:if test="${not empty product.productImages}">
                                                <%-- Lấy ảnh đầu tiên nếu có --%>
                                                <c:set var="imageUrl" value="${pageContext.request.contextPath}/templates/shopper/images/product/${product.productImages.iterator().next().imageUrl}" />
                                            </c:if>
                                            <img class="card-img-top" src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${product.name}">
                                            <%-- <img class="card-img-top" src="${imageUrl}" alt="${product.name}"> --%>
                                        </a>
                                        <div class="card-body">
                                            <h4 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}">${product.name}</a>
                                            </h4>
                                            <h5><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="VND " maxFractionDigits="0"/></h5>
                                        </div>
                                        <div class="card-footer text-center">
										    <!-- Nút chi tiết -->
										    <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" 
										       class="btn btn-secondary btn-sm custom-btn" title="Chi tiết sản phẩm">
										        <i class="fa fa-info-circle"></i> Xem chi tiết
										    </a>
                                            <%-- Hoặc có thể thêm nút Add to Cart trực tiếp ở đây --%>
										</div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12">
                                <p class="alert alert-info text-center">Không tìm thấy sản phẩm nào với các tiêu chí tìm kiếm này.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <nav aria-label="Page navigation example" class="mt-4">
                    <ul class="pagination justify-content-center">
                        <c:if test="${totalPages > 0}">
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:url var="pageUrl" value="/products">
                                    <c:param name="page" value="${i}" />
                                    <c:param name="pageSize" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="brandId" value="${selectedBrandId}" />
                                    <c:param name="categoryId" value="${selectedCategoryId}" />
                                    <c:param name="minPrice" value="${minPrice}" />
                                    <c:param name="maxPrice" value="${maxPrice}" />
                                    <c:param name="size" value="${selectedSize}" />
                                    <c:param name="color" value="${selectedColor}" />
                                    <c:param name="status" value="ACTIVE" /> <%-- Luôn giữ status ACTIVE cho trang này --%>
                                </c:url>
                                <li class="page-item ${currentPage == i ? 'active' : ''}">
                                    <a class="page-link" href="${pageUrl}">${i}</a>
                                </li>
                            </c:forEach>
                        </c:if>
                    </ul>
                </nav>
            </div>
        </div>
    </div>

    <jsp:include page="common/footer.jsp" />
</body>
</html>