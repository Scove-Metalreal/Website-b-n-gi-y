<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<%-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt --%>
<html lang="vi">
<head>
    <%-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác --%>
    <meta charset="UTF-8">
    <%-- Thiết lập viewport để trang hiển thị tốt trên mọi thiết bị --%>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <%-- Tiêu đề của trang, hiển thị trên tab trình duyệt --%>
    <title>Danh Sách Sản Phẩm - TopShoe</title>
    
    <%-- Nhúng file CSS theme chung của dự án để có giao diện Bootstrap cơ bản --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <%-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) --%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <%-- Các kiểu CSS tùy chỉnh cho trang danh sách sản phẩm --%>
    <style>
        /* Màu nền chung cho body của trang */
        body {
            background-color: #f9f9f9;
        }

        /* Kiểu dáng cho container tùy chỉnh, điều chỉnh khoảng đệm */
        .container-custom {
            padding: 30px 15px;
        }

        /* Kiểu dáng cho sidebar (nếu được sử dụng, hiện tại đã bị loại bỏ khỏi layout chính) */
        .sidebar { 
            padding: 20px;
            border-right: 1px solid #eee;
            background: #fff;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        /* Kiểu dáng cho nhóm filter */
        .filter-group {
            margin-bottom: 25px;
        }
        /* Kiểu dáng cho tiêu đề nhóm filter */
        .filter-group h5 {
            font-weight: 600;
            margin-bottom: 12px;
        }
        
        /* Kiểu dáng cho thanh filter ngang */
        .filter-bar {
		    border: 1px solid #eee;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
		}
		/* Kiểu dáng cho nhãn trong thanh filter */
		.filter-bar label {
		    font-size: 0.9rem;
		    font-weight: 600;
		    margin-bottom: 4px;
            color: #333;
		}

        /* Kiểu dáng cho từng thẻ sản phẩm */
        .product-card {
            border: 1px solid #eee; /* Viền nhẹ */
            border-radius: 8px; /* Bo tròn góc */
            overflow: hidden; /* Che đi phần nội dung tràn ra ngoài */
            transition: 0.3s; /* Hiệu ứng chuyển động */
            background: #fff; /* Nền trắng */
            height: 100%; /* Đảm bảo chiều cao đồng nhất */
            display: flex; /* Sử dụng flexbox */
            flex-direction: column; /* Xếp chồng nội dung theo chiều dọc */
        }
        /* Hiệu ứng khi di chuột qua thẻ sản phẩm */
        .product-card:hover {
            transform: translateY(-5px); /* Di chuyển lên trên một chút */
            box-shadow: 0 6px 18px rgba(0,0,0,0.1); /* Đổ bóng mạnh hơn */
        }
        /* Kiểu dáng cho hình ảnh sản phẩm trong thẻ */
        .product-card img {
            max-height: 220px; /* Chiều cao tối đa */
            object-fit: contain; /* Giữ tỉ lệ ảnh, vừa với khung */
            width: 100%; /* Chiếm toàn bộ chiều rộng */
            padding: 15px; /* Khoảng đệm */
            background: #fafafa; /* Nền xám rất nhạt */
        }
        /* Kiểu dáng cho phần thân của thẻ sản phẩm */
        .product-card .card-body {
            flex-grow: 1; /* Cho phép phần thân mở rộng để lấp đầy không gian còn lại */
            padding: 15px; /* Khoảng đệm */
            text-align: center; /* Căn giữa văn bản */
        }
        /* Kiểu dáng cho tiêu đề sản phẩm trong thẻ */
        .product-card .card-title {
            font-size: 1rem; /* Cỡ chữ */
            font-weight: 600; /* Độ đậm chữ */
            height: 2.5em; /* Giới hạn 2 dòng để đảm bảo đồng nhất */
            overflow: hidden; /* Che đi phần văn bản tràn ra ngoài */
            margin-bottom: 10px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho giá sản phẩm trong thẻ */
        .product-card h5 {
            color: #e74c3c; /* Màu đỏ */
            font-weight: bold; /* Chữ đậm */
        }
        /* Kiểu dáng cho phần footer của thẻ sản phẩm */
        .product-card .card-footer {
            display: flex; /* Sử dụng flexbox */
            justify-content: space-around; /* Căn chỉnh đều các mục */
            align-items: center; /* Căn giữa các mục theo chiều dọc */
            padding: 12px; /* Khoảng đệm */
            background-color: #f8f9fa; /* Nền xám nhạt */
        }
        /* Kiểu dáng tùy chỉnh cho các nút */
        .custom-btn {
	        font-size: 14px;      /* Cỡ icon */
	        padding: 4px 8px;     /* Thu nhỏ khoảng padding */
	        border-radius: 5px;   /* Bo góc mềm mại */
	    }
        /* Kiểu dáng cho tiêu đề danh sách sản phẩm */
        .product-list-title {
            font-weight: 700; /* Chữ rất đậm */
            color: #1d3557; /* Màu chữ xanh đậm */
            margin-bottom: 25px; /* Khoảng cách dưới */
            text-align: center; /* Căn giữa văn bản */
        }
    </style>
</head>
<body>
    <%-- Bao gồm phần Header chung của trang web --%>
    <jsp:include page="common/header.jsp" />

    <%-- Container chính chứa nội dung danh sách sản phẩm --%>
    <div class="container container-custom">
        <div class="row g-4">
        
			<%-- Thanh filter (tìm kiếm và lọc) --%>
			<div class="filter-bar mb-4 p-3 bg-white rounded shadow-sm">
			    <form action="${pageContext.request.contextPath}/products" method="get">
			        <%-- Thanh tìm kiếm full width --%>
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
			
			        <%-- Các filter ngang --%>
			        <div class="row g-2 align-items-end">
			            <%-- Filter theo Thương hiệu --%>
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Thương hiệu</label>
			                <select class="form-select" name="brandId">
			                    <option value="">Tất cả</option>
			                    <%-- Lặp qua danh sách thương hiệu để tạo các option --%>
			                    <c:forEach var="brand" items="${brands}">
			                        <option value="${brand.id}" ${param.brandId == brand.id ? 'selected' : ''}>${brand.name}</option>
			                    </c:forEach>
			                </select>
			            </div>
			
			            <%-- Filter theo Danh mục --%>
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Danh mục</label>
			                <select class="form-select" name="categoryId">
			                    <option value="">Tất cả</option>
			                    <%-- Lặp qua danh sách danh mục để tạo các option --%>
			                    <c:forEach var="category" items="${categories}">
			                        <option value="${category.id}" ${param.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
			                    </c:forEach>
			                </select>
			            </div>
			
			            <%-- Filter theo Khoảng giá --%>
			            <div class="col-md-3 col-sm-12">
			                <label class="form-label">Khoảng giá</label>
			                <div class="input-group">
			                    <input type="number" class="form-control" name="minPrice" placeholder="Từ" value="${param.minPrice}">
			                    <input type="number" class="form-control" name="maxPrice" placeholder="Đến" value="${param.maxPrice}">
			                </div>
			            </div>
			
			            <%-- Filter theo Size --%>
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Size</label>
			                <input type="number" class="form-control" name="size" placeholder="VD: 40" value="${param.size}">
			            </div>
			
			            <%-- Filter theo Màu sắc --%>
			            <div class="col-md-2 col-sm-6">
			                <label class="form-label">Màu sắc</label>
			                <input type="text" class="form-control" name="color" placeholder="VD: Black" value="${param.color}">
			            </div>
			
			            <%-- Nút áp dụng filter --%>
			            <div class="col-md-1 col-sm-12 d-grid">
			                <button type="submit" class="btn btn-dark">
			                    <i class="fa fa-filter"></i>
			                </button>
			            </div>
			        </div>
			
			        <%-- Trường ẩn để giữ trạng thái 'ACTIVE' và 'pageSize' --%>
			        <input type="hidden" name="status" value="ACTIVE">
                    <input type="hidden" name="pageSize" value="${pageSize}"> <%-- Giữ pageSize để phân trang --%>
			    </form>
			</div>


            <%-- Khu vực nội dung chính --%>
            <div class="col-12"> <%-- Sử dụng col-12 vì không có sidebar --%>
                <h2 class="product-list-title"><i class="fa-solid fa-shoe-prints"></i> SẢN PHẨM CỦA CHÚNG TÔI</h2>
                <div class="row g-4">
                    <%-- Kiểm tra nếu có sản phẩm để hiển thị --%>
                    <c:choose>
                        <c:when test="${not empty productList}">
                            <%-- Lặp qua danh sách sản phẩm để hiển thị từng thẻ sản phẩm --%>
                            <c:forEach var="product" items="${productList}">
                                <div class="col-lg-3 col-md-4 col-sm-6 col-12"> <%-- Định nghĩa kích thước cột cho các màn hình --%>
                                    <div class="card product-card">
                                        <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}">
                                            <%-- Đặt URL ảnh mặc định và cập nhật nếu có ảnh sản phẩm --%>
                                            <c:set var="imageUrl" value="${pageContext.request.contextPath}/templates/shopper/images/product/product-small-empty.png" />
                                            <c:if test="${not empty product.productImages}">
                                                <%-- Lấy ảnh đầu tiên nếu có từ collection productImages --%>
                                                <c:set var="imageUrl" value="${pageContext.request.contextPath}/templates/shopper/images/product/${product.productImages.iterator().next().imageUrl}" />
                                            </c:if>
                                            <%-- Hiện tại đang sử dụng ảnh tĩnh product-01.jpg --%>
                                            <img class="card-img-top" src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg" alt="${product.name}">
                                            <%-- Khi có dữ liệu ảnh động: <img class="card-img-top" src="${imageUrl}" alt="${product.name}"> --%>
                                        </a>
                                        <div class="card-body">
                                            <h4 class="card-title">
                                                <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}">${product.name}</a>
                                            </h4>
                                            <%-- Hiển thị giá sản phẩm, định dạng tiền tệ --%>
                                            <h5><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="VND " maxFractionDigits="0"/></h5>
                                        </div>
                                        <div class="card-footer text-center">
										    <%-- Nút xem chi tiết sản phẩm --%>
										    <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" 
										       class="btn btn-secondary btn-sm custom-btn" title="Chi tiết sản phẩm">
										        <i class="fa fa-info-circle"></i> Xem chi tiết
										    </a>
                                            <%-- Có thể thêm nút "Thêm vào giỏ hàng" trực tiếp tại đây nếu muốn --%>
										</div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <%-- Nếu không tìm thấy sản phẩm nào --%>
                        <c:otherwise>
                            <div class="col-12">
                                <p class="alert alert-info text-center">Không tìm thấy sản phẩm nào với các tiêu chí tìm kiếm này.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <%-- Thanh phân trang (Pagination) --%>
                <nav aria-label="Page navigation example" class="mt-4">
                    <ul class="pagination justify-content-center">
                        <%-- Chỉ hiển thị phân trang nếu có tổng số trang lớn hơn 0 --%>
                        <c:if test="${totalPages > 0}">
                            <%-- Lặp từ 1 đến tổng số trang để tạo các nút phân trang --%>
                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <%-- Xây dựng URL cho mỗi trang, giữ lại các tham số tìm kiếm/lọc hiện có --%>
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
                                <%-- Đánh dấu nút trang hiện tại là 'active' --%>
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

    <%-- Bao gồm phần Footer chung của trang web --%>
    <jsp:include page="common/footer.jsp" />
</body>
</html>