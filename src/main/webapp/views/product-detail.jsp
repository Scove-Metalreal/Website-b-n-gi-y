<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${product.name}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        .product-container {
            margin-top: 60px;
            margin-bottom: 60px;
        }
        .product-image {
            max-width: 80%;
            max-height: 400px;
            object-fit: contain;
            margin: 0 auto;
            display: block;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            border: 1px solid #ddd;
            padding: 8px;
            background: #fff;
        }
        .product-title {
            font-weight: 700;
            font-size: 24px;
            margin-bottom: 15px;
            color: #1d3557;
        }
        .product-price {
            color: #e63946;
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 20px;
        }
        .product-details strong {
            color: #1d3557;
        }
        .product-description {
            margin: 15px 0;
            color: #333;
            line-height: 1.6;
        }
        .btn-buy {
            background-color: #1d3557;
            border: none;
            padding: 10px 24px;
            font-size: 16px;
            font-weight: 500;
            border-radius: 8px;
            transition: 0.3s;
            color: #fff;
        }
        .btn-buy:hover {
            background-color: #457b9d;
            color: #fff;
        }
        .form-group label {
            font-weight: 600;
            color: #1d3557;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <jsp:include page="common/header.jsp"/>

    <div class="container product-container">
        <c:if test="${product != null}">
            <div class="row">
                <!-- Ảnh sản phẩm -->
                <div class="col-md-6 text-center">
                    <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg"
                         alt="${product.name}" 
                         class="product-image">
                </div>

                <!-- Thông tin sản phẩm -->
                <div class="col-md-6">
                    <h3 class="product-title">${product.name}</h3>
                    <h4 class="product-price">${String.format("%,.0f", product.price)} ₫</h4>
                    
                    <%-- Đoạn mã đã thêm vào đây --%>
                    <c:if test="${param.addSuccess == 'true'}">
                        <div class="alert alert-success" role="alert">
                            Đã thêm sản phẩm vào giỏ hàng thành công!
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'variant_not_found'}">
                        <div class="alert alert-danger" role="alert">
                            Thêm sản phẩm thất bại. Biến thể sản phẩm (size/màu) không tồn tại.
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'insufficient_stock'}">
                        <div class="alert alert-danger" role="alert">
                            Thêm sản phẩm thất bại. Số lượng yêu cầu vượt quá số lượng tồn kho.
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'add_failed'}">
                        <div class="alert alert-danger" role="alert">
                            Thêm sản phẩm vào giỏ thất bại. Vui lòng thử lại.
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'invalid_parameters'}">
                        <div class="alert alert-danger" role="alert">
                            Tham số không hợp lệ. Vui lòng kiểm tra lại.
                        </div>
                    </c:if>
                    <c:if test="${param.error == 'system_error'}">
                        <div class="alert alert-danger" role="alert">
                            Đã xảy ra lỗi hệ thống. Vui lòng thử lại sau.
                        </div>
                    </c:if>
                    
                    <p class="product-details">
                        <strong>Thương hiệu:</strong> ${product.brand.name} <br>
                        <strong>Danh mục:</strong> ${product.category.name}
                    </p>
                    
                    <hr>
                    
                    <p class="product-description">${product.description}</p>
                    
                    <hr>

                    <!-- Form chọn size và mua -->
					<form action="${pageContext.request.contextPath}/add-to-cart" method="post" id="addToCartForm">
					    <input type="hidden" name="productId" value="${product.id}">
					
					    <input type="hidden" name="action" id="formAction" value="addToCart">
					
					    <div class="form-group mb-3">
					        <label for="size" class="fw-bold">SIZE:</label>
					        <select name="size" class="form-select" style="max-width: 200px;" required>
					            <option value="" disabled selected>Chọn size</option>
					            <c:forEach var="size" items="${availableSizes}">
					                <option value="${size}">${size}</option>
					            </c:forEach>
					        </select>
					    </div>
					
					    <div class="form-group mb-4">
					        <label for="color" class="fw-bold">MÀU SẮC:</label>
					        <select name="color" class="form-select" style="max-width: 200px;" required>
					            <option value="" disabled selected>Chọn màu sắc</option>
					            <c:forEach var="color" items="${availableColors}">
					                <option value="${color}">${color}</option>
					            </c:forEach>
					        </select>
					    </div>
					
					    <div class="form-group mb-4">
					        <label for="quantity" class="fw-bold">SỐ LƯỢNG:</label>
					        <input type="number" name="quantity" class="form-control" value="1" min="1" style="max-width: 120px;">
					    </div>
					
					    <div class="d-flex align-items-center">
					        <button type="submit" class="btn btn-primary me-2" onclick="setAction('buyNow')">
					            <i class="fa fa-shopping-bag"></i> MUA NGAY
					        </button>
					        <button type="submit" class="btn btn-outline-primary" onclick="setAction('addToCart')">
					            <i class="fa fa-cart-plus"></i> Thêm vào giỏ
					        </button>
					    </div>
					</form>
                </div>
            </div>
        </c:if>

        <c:if test="${product == null}">
            <p class="text-center mt-5">Không tìm thấy sản phẩm.</p>
        </c:if>
    </div>

    <!-- Footer -->
    <jsp:include page="common/footer.jsp"/>
</body>

<script>
    function setAction(actionType) {
        document.getElementById('formAction').value = actionType;
    }
</script>
</html>