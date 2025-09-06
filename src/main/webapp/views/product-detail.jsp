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
        /* Các nút mua/thêm vào giỏ khi bị disable */
        .btn-disabled {
            background-color: #cccccc !important;
            cursor: not-allowed;
            opacity: 0.7;
        }
        .form-group label {
            font-weight: 600;
            color: #1d3557;
        }
        /* Style cho thông báo tồn kho */
        #stock-message {
            margin-top: 15px;
            padding: 10px;
            border-radius: 5px;
            font-weight: bold;
            display: none; /* Mặc định ẩn, sẽ hiển thị bằng JS/JSTL */
        }
        .stock-available {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            display: block !important;
        }
        .stock-unavailable {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            display: block !important;
        }
        .stock-warning { /* Dùng cho trường hợp số lượng yêu cầu > tồn kho nhưng vẫn còn hàng */
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeeba;
            display: block !important;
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
                    
                    <%-- Các thông báo lỗi/thành công từ server-side sau khi submit form (add-to-cart) --%>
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

                    <%-- Form này gửi request đến chính ProductDetailServlet để kiểm tra tồn kho --%>
                    <form action="${pageContext.request.contextPath}/product-detail" method="get" id="stockCheckForm">
                        <input type="hidden" name="id" value="${product.id}"> <%-- productId cho ProductDetailServlet --%>

                        <div class="form-group mb-3">
                            <label for="productSize" class="fw-bold">SIZE:</label>
                            <select name="selectedSize" id="productSize" class="form-select" style="max-width: 200px;" required>
                                <option value="" disabled <c:if test="${empty selectedSize}">selected</c:if>>Chọn size</option>
                                <c:forEach var="size" items="${availableSizes}">
                                    <option value="${size}" <c:if test="${selectedSize == size}">selected</c:if>>${size}</option>
                                </c:forEach>
                            </select>
                        </div>
                    
                        <div class="form-group mb-4">
                            <label for="productColor" class="fw-bold">MÀU SẮC:</label>
                            <select name="selectedColor" id="productColor" class="form-select" style="max-width: 200px;" required>
                                <option value="" disabled <c:if test="${empty selectedColor}">selected</c:if>>Chọn màu sắc</option>
                                <c:forEach var="color" items="${availableColors}">
                                    <option value="${color}" <c:if test="${selectedColor == color}">selected</c:if>>${color}</option>
                                </c:forEach>
                            </select>
                        </div>
                    
                        <div class="form-group mb-4">
                            <label for="productQuantity" class="fw-bold">SỐ LƯỢNG:</label>
                            <input type="number" name="quantity" id="productQuantity" class="form-control" 
                                   value="${not empty requestedQuantity ? requestedQuantity : 1}" 
                                   min="${not empty maxQuantity && maxQuantity == 0 ? 0 : 1}" <%-- Đặt min=0 nếu hết hàng --%>
                                   max="${not empty maxQuantity ? maxQuantity : ''}" <%-- Đặt max bằng tồn kho --%>
                                   style="max-width: 120px;" required>
                            <small id="quantityHelp" class="form-text text-muted">
                                <c:if test="${not empty maxQuantity}">Tồn kho: ${maxQuantity}</c:if>
                            </small>
                        </div>
                        
                        <%-- Vị trí hiển thị thông báo tồn kho --%>
                        <div id="stock-message" class="alert 
                            <c:if test="${isAvailable == true}">stock-available</c:if>
                            <c:if test="${isAvailable == false && not empty selectedSize && not empty selectedColor}">
                                <c:choose>
                                    <c:when test="${requestedQuantity > maxQuantity && maxQuantity > 0}">stock-warning</c:when>
                                    <c:otherwise>stock-unavailable</c:otherwise>
                                </c:choose>
                            </c:if>
                            <c:if test="${empty stockMessage}">d-none</c:if>"
                            role="alert">
                            ${stockMessage}
                        </div>

                        <%-- Các nút Thêm vào giỏ/Mua ngay, gửi đến AddToCartServlet --%>
                        <div class="d-flex align-items-center">
                            <button type="submit" form="addToCartActualForm" id="buyNowBtn" class="btn btn-primary me-2" onclick="setAction('buyNow')" 
                                <c:if test="${isAvailable == false || empty selectedSize || empty selectedColor}">disabled class="btn-disabled"</c:if>>
                                <i class="fa fa-shopping-bag"></i> MUA NGAY
                            </button>
                            <button type="submit" form="addToCartActualForm" id="addToCartBtn" class="btn btn-outline-primary" onclick="setAction('addToCart')"
                                <c:if test="${isAvailable == false || empty selectedSize || empty selectedColor}">disabled class="btn-disabled"</c:if>>
                                <i class="fa fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                        </div>
                    </form>

                    <%-- Form ẩn thực sự gửi đến AddToCartServlet --%>
                    <form action="${pageContext.request.contextPath}/add-to-cart" method="post" id="addToCartActualForm" style="display: none;">
                        <input type="hidden" name="productId" value="${product.id}">
                        <input type="hidden" name="size" id="hiddenSize">
                        <input type="hidden" name="color" id="hiddenColor">
                        <input type="hidden" name="quantity" id="hiddenQuantity">
                        <input type="hidden" name="action" id="formAction" value="addToCart">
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
    // Hàm này thiết lập action cho form gửi đến AddToCartServlet
    function setAction(actionType) {
        document.getElementById('formAction').value = actionType;

        // Cập nhật giá trị từ các trường hiển thị vào các trường ẩn trước khi submit
        document.getElementById('hiddenSize').value = document.getElementById('productSize').value;
        document.getElementById('hiddenColor').value = document.getElementById('productColor').value;
        document.getElementById('hiddenQuantity').value = document.getElementById('productQuantity').value;
    }

    document.addEventListener('DOMContentLoaded', function() {
        const productSizeSelect = document.getElementById('productSize');
        const productColorSelect = document.getElementById('productColor');
        const productQuantityInput = document.getElementById('productQuantity');
        const stockCheckForm = document.getElementById('stockCheckForm');

        // Hàm này sẽ submit form kiểm tra tồn kho khi các lựa chọn thay đổi
        function submitStockCheckForm() {
            stockCheckForm.submit();
        }

        // Gán sự kiện 'change' cho các trường để tự động submit form
        productSizeSelect.addEventListener('change', submitStockCheckForm);
        productColorSelect.addEventListener('change', submitStockCheckForm);
        productQuantityInput.addEventListener('change', submitStockCheckForm);
        // Có thể thêm keyup nếu muốn phản hồi nhanh hơn khi gõ số lượng, nhưng sẽ gây nhiều request hơn
        // productQuantityInput.addEventListener('keyup', submitStockCheckForm);

        // Đảm bảo số lượng không vượt quá maxQuantity khi người dùng nhập tay
        productQuantityInput.addEventListener('input', function() {
            const max = parseInt(this.max);
            const value = parseInt(this.value);
            if (!isNaN(max) && !isNaN(value) && value > max) {
                this.value = max;
            }
        });
        
        // Cập nhật giá trị min cho số lượng nếu maxQuantity là 0 (hết hàng)
        if (parseInt(productQuantityInput.max) === 0) {
            productQuantityInput.min = 0;
            productQuantityInput.value = 0;
        }
    });
</script>
</html>