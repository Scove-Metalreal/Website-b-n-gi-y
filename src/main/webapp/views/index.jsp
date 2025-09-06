<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<!-- Định nghĩa tài liệu HTML5 -->
<html>
<head>
	<!-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác -->
	<meta charset="UTF-8">
	<!-- Thiết lập viewport để trang hiển thị tốt trên mọi thiết bị -->
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<!-- Tiêu đề của trang, hiển thị trên tab trình duyệt -->
	<title>TopShoe - Cửa hàng giày</title>
	
	<!-- Nhúng file CSS theme chung của dự án để có giao diện cơ bản -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<!-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) -->
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

	<!-- Các kiểu CSS tùy chỉnh cho trang chủ -->
	<style>	 
	 	/* Kiểu dáng cho từng thẻ sản phẩm */
	 	.product-card {
	 		border: 1px solid #eee; /* Viền nhẹ */
	 		border-radius: 8px; /* Bo tròn góc */
	 		overflow: hidden; /* Che đi phần nội dung tràn ra ngoài */
	 		transition: transform 0.2s, box-shadow 0.2s; /* Hiệu ứng chuyển động khi hover */
	 		background: #fff; /* Nền trắng */
	 		margin-bottom: 30px; /* Khoảng cách dưới */
	 		text-align: center; /* Căn giữa nội dung */		
	 	}
	 	/* Hiệu ứng khi di chuột qua thẻ sản phẩm */
	 	.product-card:hover {
	 		transform: translateY(-5px); /* Di chuyển lên trên một chút */
	 		box-shadow: 0 6px 18px rgba(0,0,0,0.1); /* Đổ bóng mạnh hơn */
	 	}
	 	/* Kiểu dáng cho hình ảnh sản phẩm trong thẻ */
	 	.product-card img {
             display: block; /* Hiển thị dạng block */
			 width: 100%; /* Chiếm toàn bộ chiều rộng */
			 padding-top: 15px;   /* Tạo khoảng cách với viền trên */
			 padding-left: 10px;  /* Tạo khoảng cách với viền trái */
			 padding-right: 10px; /* Tạo khoảng cách với viền phải */
			 object-fit: contain; /* Giữ tỉ lệ ảnh, không bị méo, hình ảnh sẽ vừa với khung chứa */
        }
        /* Kiểu dáng cho phần thông tin sản phẩm (tên, giá) */
        .product-card .product-info {
            padding: 15px; /* Khoảng đệm bên trong */
        }
        /* Kiểu dáng cho tên sản phẩm */
        .product-card h5 {
        	font-size: 16px; /* Cỡ chữ */
        	font-weight: 600; /* Độ đậm chữ */
        	margin-bottom: 10px; /* Khoảng cách dưới */
        	color: #333; /* Màu chữ */
        }
        /* Kiểu dáng cho giá sản phẩm (lưu ý: có thể bị ghi đè bởi thẻ h5 định dạng tiền) */
        .product-card p {
        	color: #e74c3c; /* Màu đỏ */
        	font-weight: bold; /* Chữ đậm */
        	margin-bottom: 15px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho nút "Xem chi tiết" */
        .btn-detail {
        	background-color: #007bff; /* Màu xanh dương primary */
        	color: #fff; /* Chữ màu trắng */
        	padding: 8px 16px; /* Khoảng đệm */
        	border-radius: 5px; /* Bo tròn góc */
        	text-decoration: none; /* Bỏ gạch chân */
        	transition: 0.2s; /* Hiệu ứng chuyển động nhẹ */
        }
        /* Hiệu ứng khi di chuột qua nút "Xem chi tiết" */
        .btn-detail:hover {
        	background-color: #0056b3; /* Màu xanh dương đậm hơn */
        	color: #fff; /* Giữ chữ màu trắng */
        }
        /* Kiểu dáng cho banner chính (Hero Banner) */
        .hero-banner {
			  background: url("${pageContext.request.contextPath}/templates/shopper/images/custom/banner.jpg") no-repeat center center; /* Hình nền, không lặp, căn giữa */
			  background-size: cover; /* Phủ toàn bộ khu vực */
			  color: white; /* Chữ màu trắng */
			  text-align: center; /* Căn giữa văn bản */
			  padding: 100px 20px; /* Khoảng đệm trên dưới và hai bên */
		}
		/* Kiểu dáng cho tiêu đề chính trong banner */
		.hero-banner h1 {
			  font-size: 48px; /* Cỡ chữ lớn */
			  font-weight: bold; /* Chữ đậm */
			  text-shadow: 2px 2px 8px rgba(0,0,0,0.5); /* Đổ bóng chữ */
		}
		/* Kiểu dáng cho đoạn văn bản phụ trong banner */
		.hero-banner p {
			  font-size: 20px; /* Cỡ chữ */
			  text-shadow: 1px 1px 6px rgba(0,0,0,0.5); /* Đổ bóng chữ */
		}

	</style>
</head>

<body>
	<!-- Bao gồm phần Header chung của trang web -->
	<jsp:include page="/views/common/header.jsp"></jsp:include>
	
	<!-- Container chính chứa nội dung trang -->
	<div class="container">
	    <!-- Banner giới thiệu sản phẩm -->
	    <section class="hero-banner">
	        <h1>Chào mừng đến với TopShoe!</h1>
	        <p>Khám phá bộ sưu tập giày mới nhất, phong cách và chất lượng.</p>
	    </section>
	    
		<!-- Form tìm kiếm sản phẩm -->
		<!-- Cập nhật action về /products để xử lý tìm kiếm sản phẩm -->
		<form action="${pageContext.request.contextPath}/products" method="get" 
		      class="d-flex justify-content-center mt-4" 
		      style="max-width:700px; margin:auto;">
		    <!-- Trường nhập từ khóa tìm kiếm -->
		    <input type="text" name="keyword" class="form-control me-2" placeholder="Tìm kiếm sản phẩm..." value="${currentKeyword}">
		    <!-- Nút gửi form tìm kiếm -->
		    <button class="btn btn-primary" type="submit">
		        <i class="fa fa-search"></i>
		    </button>
		</form>
		
		<!-- Phần lọc sản phẩm theo Thương hiệu, Danh mục, Mức giá -->
		<!-- Cập nhật action về /products để xử lý lọc sản phẩm -->
		<section class="container my-4">
		    <div class="card p-3 shadow-sm">
		        <form action="${pageContext.request.contextPath}/products" method="get" class="row g-3 align-items-end">
		            
		            <!-- Lọc theo Thương hiệu -->
		            <div class="col-md-3">
		                <label for="brandFilter" class="form-label fw-bold">Thương hiệu</label>
		                <select id="brandFilter" name="brandId" class="form-select">
		                    <option value="">Tất cả thương hiệu</option>
		                    <!-- Lặp qua danh sách thương hiệu để tạo các option -->
		                    <c:forEach var="brand" items="${brands}">
		                        <option value="${brand.id}" ${currentBrandId == brand.id ? 'selected' : ''}>${brand.name}</option>
		                    </c:forEach>
		                </select>
		            </div>
		
		            <!-- Lọc theo Danh mục -->
		            <div class="col-md-3">
		                <label for="categoryFilter" class="form-label fw-bold">Danh mục</label>
		                <select id="categoryFilter" name="categoryId" class="form-select">
		                    <option value="">Tất cả danh mục</option>
		                    <!-- Lặp qua danh sách danh mục để tạo các option -->
		                    <c:forEach var="category" items="${categories}">
		                        <option value="${category.id}" ${currentCategoryId == category.id ? 'selected' : ''}>${category.name}</option>
		                    </c:forEach>
		                </select>
		            </div>
		
		            <!-- Lọc theo Mức giá -->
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
		            
		            <!-- Nút gửi form lọc sản phẩm -->
		            <div class="col-md-3">
		                <button type="submit" class="btn btn-primary w-100">
		                    <i class="fa fa-filter"></i> Lọc sản phẩm
		                </button>
		            </div>
		        </form>
		    </div>
		</section>
	    
	    <!-- Phần hiển thị các sản phẩm mới nhất -->
		<section class="product-section mt-5">
		    <h2 class="mb-3">Sản phẩm mới nhất</h2>
		    <hr>
		    <div class="row">
		        <!-- Lặp qua danh sách sản phẩm để hiển thị từng sản phẩm -->
		        <c:forEach items="${productList}" var="product">
		            <div class="col-md-3 col-sm-6">
		                <div class="product-card">
		                    <!-- Hình ảnh sản phẩm. Lưu ý: Đường dẫn hình ảnh đang là tĩnh -->
		                    <img class="" src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${product.name}">
		                    <div class="product-info">
		                        <h5>${product.name}</h5> <!-- Tên sản phẩm -->
		                        <!-- Hiển thị giá sản phẩm, định dạng tiền tệ -->
		                        <p>${String.format("%,.0f", product.price)} ₫</p>
		                        <h5><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="VND " maxFractionDigits="0"/></h5>
		                        <!-- Nút liên kết đến trang chi tiết sản phẩm -->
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

	<!-- Bao gồm phần Footer chung của trang web -->
	<jsp:include page="/views/common/footer.jsp"></jsp:include>

    <!-- Nhúng thư viện jQuery -->
    <script src="${pageContext.request.contextPath}/templates/shopper/external/jquery/jquery.min.js"></script>
    <!-- Nhúng file JavaScript chính của ứng dụng -->
    <script src="${pageContext.request.contextPath}/templates/shopper/js/main.js"></script>
</body>
</html>