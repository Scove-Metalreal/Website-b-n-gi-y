<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
            max-width: 100%;
            height: 220px;
            object-fit: cover;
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
        	background: url('${pageContext.request.contextPath}/templates/shopper/images/custom/banner.jpg') center/cover no-repeat;
        	color: #fff;
        	text-align: center;
        	padding: 100px 20px;
        	border-radius: 10px;
        	margin-bottom: 50px;
        }
        .hero-banner h1 {
        	font-size: 48px;
        	font-weight: bold;
        }
        .hero-banner p {
        	font-size: 20px;
        	margin-top: 10px;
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
	    
	    <!-- Search box here -->
	    <form action="${pageContext.request.contextPath}/products" method="get" class="d-flex justify-content-center mt-4" style="max-width:600px; margin:auto;">
	        <input type="text" name="keyword" class="form-control me-2" placeholder="Tìm kiếm sản phẩm...">
	        <button class="btn btn-primary" type="submit"><i class="fa fa-search"></i></button>
	    </form>
	    
	    <!-- Sản phẩm mới -->
	    <section>
	        <h2 class="mb-3">Sản phẩm mới nhất</h2>
	        <hr>
	        <div class="row">
	            <c:forEach items="${productList}" var="product">
	                <div class="col-md-3 col-sm-6">
	                    <div class="product-card">
	                        <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${product.name}">
	                        <div class="product-info">
	                            <h5>${product.name}</h5>
	                            <p>${String.format("%,.0f", product.price)} ₫</p>
	                            <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn-detail">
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
