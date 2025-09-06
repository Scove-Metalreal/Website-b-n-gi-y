<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>TopShoe - Cửa hàng giày</title>
	
	<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

	<style>	 
	 	.product-card {
	 		border: 1px solid #eee;
	 		border-radius: 8px;
	 		overflow: hidden;
	 		transition: transform 0.2s, box-shadow 0.2s;
	 		background: #fff;
	 		margin-bottom: 30px;
	 		text-align: center;		
	 	}
	 	.product-card:hover {
	 		transform: translateY(-5px);
	 		box-shadow: 0 6px 18px rgba(0,0,0,0.1);
	 	}
	 	.product-card img {
             display: block;
			 width: 100%;
			 padding-top: 15px;   /* tạo khoảng cách với viền trên */
			 padding-left: 10px;  /* nếu muốn cách 2 bên một chút */
			 padding-right: 10px;
			 object-fit: contain; /* giữ tỉ lệ ảnh, không bị méo */
        }
        .product-card .product-info {
            padding: 15px;
        }
        .product-card h5 {
        	font-size: 16px;
        	font-weight: 600;
        	margin-bottom: 10px;
        	color: #333;
        }
        .product-card p {
        	color: #e74c3c;
        	font-weight: bold;
        	margin-bottom: 15px;
        }
        .btn-detail {
        	background-color: #007bff;
        	color: #fff;
        	padding: 8px 16px;
        	border-radius: 5px;
        	text-decoration: none;
        	transition: 0.2s;
        }
        .btn-detail:hover {
        	background-color: #0056b3;
        	color: #fff;
        }
        .hero-banner {
			  background: url("${pageContext.request.contextPath}/templates/shopper/images/custom/banner.jpg") no-repeat center center;
			  background-size: cover; 
			  color: white;
			  text-align: center;
			  padding: 100px 20px;
		}
		
		.hero-banner h1 {
			  font-size: 48px;
			  font-weight: bold;
			  text-shadow: 2px 2px 8px rgba(0,0,0,0.5);
		}
		
		.hero-banner p {
			  font-size: 20px;
			  text-shadow: 1px 1px 6px rgba(0,0,0,0.5);
		}

	</style>
</head>

<body>
	<jsp:include page="/views/common/header.jsp"></jsp:include>
	
	<div class="container">
	    <!-- Banner -->
	    <section class="hero-banner">
	        <h1>Chào mừng đến với TopShoe!</h1>
	        <p>Khám phá bộ sưu tập giày mới nhất, phong cách và chất lượng.</p>
	    </section>
	    
		<!-- Search box - Cập nhật action về /home thay vì /products -->
		<form action="${pageContext.request.contextPath}/products" method="get" 
		      class="d-flex justify-content-center mt-4" 
		      style="max-width:700px; margin:auto;">
		    <input type="text" name="keyword" class="form-control me-2" placeholder="Tìm kiếm sản phẩm..." value="${currentKeyword}">
		    <button class="btn btn-primary" type="submit">
		        <i class="fa fa-search"></i>
		    </button>
		</form>
		
		<!-- Filter Section - Cập nhật action về /home -->
		<section class="container my-4">
		    <div class="card p-3 shadow-sm">
		        <form action="${pageContext.request.contextPath}/products" method="get" class="row g-3 align-items-end">
		            
		            <div class="col-md-3">
		                <label for="brandFilter" class="form-label fw-bold">Thương hiệu</label>
		                <select id="brandFilter" name="brandId" class="form-select">
		                    <option value="">Tất cả thương hiệu</option>
		                    <c:forEach var="brand" items="${brands}">
		                        <option value="${brand.id}" ${currentBrandId == brand.id ? 'selected' : ''}>${brand.name}</option>
		                    </c:forEach>
		                </select>
		            </div>
		
		            <div class="col-md-3">
		                <label for="categoryFilter" class="form-label fw-bold">Danh mục</label>
		                <select id="categoryFilter" name="categoryId" class="form-select">
		                    <option value="">Tất cả danh mục</option>
		                    <c:forEach var="category" items="${categories}">
		                        <option value="${category.id}" ${currentCategoryId == category.id ? 'selected' : ''}>${category.name}</option>
		                    </c:forEach>
		                </select>
		            </div>
		
		            <div class="col-md-3">
		                <label for="priceFilter" class="form-label fw-bold">Mức giá</label>
		                <select id="priceFilter" name="price" class="form-select">
		                    <option value="">Tất cả mức giá</option>
		                    <option value="0-1000000" ${currentPrice == '0-1000000' ? 'selected' : ''}>Dưới 1,000,000₫</option>
		                    <option value="1000000-2000000" ${currentPrice == '1000000-2000000' ? 'selected' : ''}>1,000,000₫ - 2,000,000₫</option>
		                    <option value="2000000-5000000" ${currentPrice == '2000000-5000000' ? 'selected' : ''}>2,000,000₫ - 5,000,000₫</option>
		                    <option value="5000000" ${currentPrice == '5000000' ? 'selected' : ''}>Trên 5,000,000₫</option>
		                </select>
		            </div>
		            
		            <div class="col-md-3">
		                <button type="submit" class="btn btn-primary w-100">
		                    <i class="fa fa-filter"></i> Lọc sản phẩm
		                </button>
		            </div>
		        </form>
		    </div>
		</section>
	    
	    <!-- Sản phẩm mới -->
		<section class="product-section mt-5">
		    <h2 class="mb-3">Sản phẩm mới nhất</h2>
		    <hr>
		    <div class="row">
		        <c:forEach items="${productList}" var="product">
		            <div class="col-md-3 col-sm-6">
		                <div class="product-card">
		                    <img class="" src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${product.name}">
		                    <div class="product-info">
		                        <h5>${product.name}</h5>
		                        <p>${String.format("%,.0f", product.price)} ₫</p>
		                        <h5><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="VND " maxFractionDigits="0"/></h5>
		                        <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" class="btn-detail">
		                            <i class="fa fa-eye"></i> Xem chi tiết
		                        </a>
		                    </div>
		                </div>
		            </div>
		        </c:forEach>
		    </div>
		</section>
	</div>    

	<jsp:include page="/views/common/footer.jsp"></jsp:include>

    <script src="${pageContext.request.contextPath}/templates/shopper/external/jquery/jquery.min.js"></script>
    <script src="${pageContext.request.contextPath}/templates/shopper/js/main.js"></script>
</body>
</html>
