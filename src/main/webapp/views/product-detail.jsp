<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<%-- Định nghĩa ngôn ngữ của tài liệu HTML là tiếng Việt --%>
<html lang="vi">
<head>
    <%-- Thiết lập bộ mã ký tự cho tài liệu, đảm bảo hiển thị tiếng Việt chính xác --%>
    <meta charset="UTF-8">
    <%-- Tiêu đề của trang, hiển thị tên sản phẩm động trên tab trình duyệt --%>
    <title>${product.name}</title>
    <%-- Nhúng file CSS theme chung của dự án để có giao diện Bootstrap cơ bản --%>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
	<%-- Nhúng thư viện Font Awesome CSS phiên bản 6.4.0 từ CDN để sử dụng các biểu tượng (icons) --%>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <%-- Các kiểu CSS tùy chỉnh cho trang chi tiết sản phẩm --%>
    <style>
        /* Kiểu dáng cho container chính của trang sản phẩm, điều chỉnh vị trí */
        .product-container {
            margin-top: 60px; /* Khoảng cách trên */
            margin-bottom: 60px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho hình ảnh sản phẩm chính */
        .product-image {
            max-width: 80%; /* Chiều rộng tối đa */
            max-height: 400px; /* Chiều cao tối đa */
            object-fit: contain; /* Đảm bảo hình ảnh vừa khung mà không bị méo */
            margin: 0 auto; /* Căn giữa hình ảnh */
            display: block; /* Hiển thị dạng block */
            border-radius: 12px; /* Bo tròn góc */
            box-shadow: 0 6px 15px rgba(0,0,0,0.1); /* Đổ bóng nhẹ */
            border: 1px solid #ddd; /* Viền */
            padding: 8px; /* Khoảng đệm bên trong */
            background: #fff; /* Nền trắng */
        }
        /* Kiểu dáng cho tiêu đề sản phẩm */
        .product-title {
            font-weight: 700; /* Chữ rất đậm */
            font-size: 24px; /* Cỡ chữ */
            margin-bottom: 15px; /* Khoảng cách dưới */
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Kiểu dáng cho giá sản phẩm */
        .product-price {
            color: #e63946; /* Màu đỏ nổi bật */
            font-size: 22px; /* Cỡ chữ */
            font-weight: bold; /* Chữ đậm */
            margin-bottom: 20px; /* Khoảng cách dưới */
        }
        /* Kiểu dáng cho chữ in đậm trong phần chi tiết sản phẩm */
        .product-details strong {
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Kiểu dáng cho mô tả sản phẩm */
        .product-description {
            margin: 15px 0; /* Khoảng cách trên dưới */
            color: #333; /* Màu chữ xám đậm */
            line-height: 1.6; /* Chiều cao dòng */
        }
        /* Kiểu dáng cho các nút mua/thêm vào giỏ khi bị disable */
        .btn-disabled {
            background-color: #cccccc !important; /* Màu nền xám */
            cursor: not-allowed; /* Con trỏ không được phép */
            opacity: 0.7; /* Giảm độ mờ */
        }
        /* Kiểu dáng cho nhãn của các trường form */
        .form-group label {
            font-weight: 600; /* Độ đậm chữ */
            color: #1d3557; /* Màu chữ xanh đậm */
        }
        /* Style cho thông báo tồn kho */
        #stock-message {
            margin-top: 15px; /* Khoảng cách trên */
            padding: 10px; /* Khoảng đệm */
            border-radius: 5px; /* Bo tròn góc */
            font-weight: bold; /* Chữ đậm */
            display: none; /* Mặc định ẩn, sẽ hiển thị bằng JS/JSTL */
        }
        /* Kiểu dáng cho thông báo tồn kho khi có sẵn */
        .stock-available {
            background-color: #d4edda; /* Nền xanh nhạt */
            color: #155724; /* Chữ xanh đậm */
            border: 1px solid #c3e6cb; /* Viền xanh */
            display: block !important; /* Luôn hiển thị */
        }
        /* Kiểu dáng cho thông báo tồn kho khi không có sẵn */
        .stock-unavailable {
            background-color: #f8d7da; /* Nền đỏ nhạt */
            color: #721c24; /* Chữ đỏ đậm */
            border: 1px solid #f5c6cb; /* Viền đỏ */
            display: block !important; /* Luôn hiển thị */
        }
        /* Kiểu dáng cho thông báo tồn kho khi số lượng yêu cầu > tồn kho nhưng vẫn còn hàng */
        .stock-warning {
            background-color: #fff3cd; /* Nền vàng nhạt */
            color: #856404; /* Chữ vàng đậm */
            border: 1px solid #ffeeba; /* Viền vàng */
            display: block !important; /* Luôn hiển thị */
        }
    </style>
</head>
<body>
    <%-- Bao gồm phần Header chung của trang web --%>
    <jsp:include page="common/header.jsp"/>

    <%-- Container chính chứa nội dung chi tiết sản phẩm --%>
    <div class="container product-container">
        <%-- Kiểm tra nếu đối tượng 'product' tồn tại để hiển thị thông tin --%>
        <c:if test="${product != null}">
            <div class="row">
                <%-- Cột hiển thị hình ảnh sản phẩm --%>
                <div class="col-md-6 text-center">
                    <%-- Hình ảnh sản phẩm. Lưu ý: Đường dẫn hình ảnh đang là tĩnh --%>
                    <img src="${pageContext.request.contextPath}/templates/shopper/images/product/product-01.jpg"
                         alt="${product.name}" 
                         class="product-image">
                </div>

                <%-- Cột hiển thị thông tin chi tiết sản phẩm và form đặt hàng --%>
                <div class="col-md-6">
                    <%-- Tiêu đề và giá sản phẩm --%>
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
                    
                    <%-- Thông tin cơ bản về thương hiệu và danh mục --%>
                    <p class="product-details">
                        <strong>Thương hiệu:</strong> ${product.brand.name} <br>
                        <strong>Danh mục:</strong> ${product.category.name}
                    </p>
                    
                    <hr>
                    
                    <%-- Mô tả chi tiết sản phẩm --%>
                    <p class="product-description">${product.description}</p>
                    
                    <hr>

                    <%-- Form này gửi request GET đến chính ProductDetailServlet để kiểm tra tồn kho khi người dùng thay đổi lựa chọn --%>
                    <form action="${pageContext.request.contextPath}/product-detail" method="get" id="stockCheckForm">
                        <%-- Trường ẩn chứa ID sản phẩm để gửi lại khi kiểm tra tồn kho --%>
                        <input type="hidden" name="id" value="${product.id}"> 

                        <%-- Nhóm form cho lựa chọn SIZE sản phẩm --%>
                        <div class="form-group mb-3">
                            <label for="productSize" class="fw-bold">SIZE:</label>
                            <select name="selectedSize" id="productSize" class="form-select" style="max-width: 200px;" required>
                                <option value="" disabled <%-- Mặc định chọn nếu selectedSize rỗng --%>
                                    <c:if test="${empty selectedSize}">selected</c:if>>Chọn size</option>
                                <%-- Lặp qua các size có sẵn để tạo các option --%>
                                <c:forEach var="size" items="${availableSizes}">
                                    <option value="${size}" <%-- Đánh dấu 'selected' nếu khớp với size đã chọn --%>
                                        <c:if test="${selectedSize == size}">selected</c:if>>${size}</option>
                                </c:forEach>
                            </select>
                        </div>
                    
                        <%-- Nhóm form cho lựa chọn MÀU SẮC sản phẩm --%>
                        <div class="form-group mb-4">
                            <label for="productColor" class="fw-bold">MÀU SẮC:</label>
                            <select name="selectedColor" id="productColor" class="form-select" style="max-width: 200px;" required>
                                <option value="" disabled <%-- Mặc định chọn nếu selectedColor rỗng --%>
                                    <c:if test="${empty selectedColor}">selected</c:if>>Chọn màu sắc</option>
                                <%-- Lặp qua các màu có sẵn để tạo các option --%>
                                <c:forEach var="color" items="${availableColors}">
                                    <option value="${color}" <%-- Đánh dấu 'selected' nếu khớp với màu đã chọn --%>
                                        <c:if test="${selectedColor == color}">selected</c:if>>${color}</option>
                                </c:forEach>
                            </select>
                        </div>
                    
                        <%-- Nhóm form cho nhập SỐ LƯỢNG sản phẩm --%>
                        <div class="form-group mb-4">
                            <label for="productQuantity" class="fw-bold">SỐ LƯỢNG:</label>
                            <input type="number" name="quantity" id="productQuantity" class="form-control" 
                                   value="${not empty requestedQuantity ? requestedQuantity : 1}" <%-- Giá trị mặc định là 1 hoặc số lượng đã yêu cầu --%>
                                   min="${not empty maxQuantity && maxQuantity == 0 ? 0 : 1}" <%-- Đặt min=0 nếu hết hàng, nếu không là 1 --%>
                                   max="${not empty maxQuantity ? maxQuantity : ''}" <%-- Đặt max bằng số lượng tồn kho --%>
                                   style="max-width: 120px;" required>
                            <small id="quantityHelp" class="form-text text-muted">
                                <%-- Hiển thị số lượng tồn kho nếu có --%>
                                <c:if test="${not empty maxQuantity}">Tồn kho: ${maxQuantity}</c:if>
                            </small>
                        </div>
                        
                        <%-- Vị trí hiển thị thông báo tồn kho, với các class CSS động dựa trên trạng thái --%>
                        <div id="stock-message" class="alert 
                            <%-- Thêm class 'stock-available' nếu sản phẩm có sẵn --%>
                            <c:if test="${isAvailable == true}">stock-available</c:if>
                            <%-- Thêm class 'stock-unavailable' hoặc 'stock-warning' nếu sản phẩm không có sẵn hoặc số lượng yêu cầu vượt quá tồn kho --%>
                            <c:if test="${isAvailable == false && not empty selectedSize && not empty selectedColor}">
                                <c:choose>
                                    <c:when test="${requestedQuantity > maxQuantity && maxQuantity > 0}">stock-warning</c:when>
                                    <c:otherwise>stock-unavailable</c:otherwise>
                                </c:choose>
                            </c:if>
                            <%-- Ẩn thông báo nếu không có nội dung --%>
                            <c:if test="${empty stockMessage}">d-none</c:if>"
                            role="alert">
                            ${stockMessage} <%-- Nội dung thông báo tồn kho --%>
                        </div>

                        <%-- Các nút Thêm vào giỏ/Mua ngay, sẽ gửi dữ liệu đến AddToCartServlet thông qua form ẩn --%>
                        <div class="d-flex align-items-center">
                            <%-- Nút MUA NGAY, bị disable nếu sản phẩm không có sẵn hoặc chưa chọn size/màu --%>
                            <button type="submit" form="addToCartActualForm" id="buyNowBtn" class="btn btn-primary me-2" onclick="setAction('buyNow')" 
                                <c:if test="${isAvailable == false || empty selectedSize || empty selectedColor}">disabled class="btn-disabled"</c:if>>
                                <i class="fa fa-shopping-bag"></i> MUA NGAY
                            </button>
                            <%-- Nút Thêm vào giỏ, bị disable nếu sản phẩm không có sẵn hoặc chưa chọn size/màu --%>
                            <button type="submit" form="addToCartActualForm" id="addToCartBtn" class="btn btn-outline-primary" onclick="setAction('addToCart')"
                                <c:if test="${isAvailable == false || empty selectedSize || empty selectedColor}">disabled class="btn-disabled"</c:if>>
                                <i class="fa fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                        </div>
                    </form>

                    <%-- Form ẩn này thực sự gửi request POST đến AddToCartServlet để thêm sản phẩm vào giỏ --%>
                    <form action="${pageContext.request.contextPath}/add-to-cart" method="post" id="addToCartActualForm" style="display: none;">
                        <input type="hidden" name="productId" value="${product.id}"> <%-- ID sản phẩm --%>
                        <input type="hidden" name="size" id="hiddenSize"> <%-- Size được chọn --%>
                        <input type="hidden" name="color" id="hiddenColor"> <%-- Màu được chọn --%>
                        <input type="hidden" name="quantity" id="hiddenQuantity"> <%-- Số lượng đã chọn --%>
                        <input type="hidden" name="action" id="formAction" value="addToCart"> <%-- Hành động (addToCart hoặc buyNow) --%>
                    </form>
                </div>
            </div>
        </c:if>

        <%-- Hiển thị thông báo nếu không tìm thấy sản phẩm --%>
        <c:if test="${product == null}">
            <p class="text-center mt-5">Không tìm thấy sản phẩm.</p>
        </c:if>
    </div>

    <%-- Bao gồm phần Footer chung của trang web --%>
    <jsp:include page="common/footer.jsp"/>
</body>

<script>
    <%-- Hàm này thiết lập giá trị action và các trường ẩn của form `addToCartActualForm` trước khi submit --%>
    function setAction(actionType) {
        document.getElementById('formAction').value = actionType;

        <%-- Cập nhật giá trị từ các trường hiển thị vào các trường ẩn trước khi submit --%>
        document.getElementById('hiddenSize').value = document.getElementById('productSize').value;
        document.getElementById('hiddenColor').value = document.getElementById('productColor').value;
        document.getElementById('hiddenQuantity').value = document.getElementById('productQuantity').value;
    }

    <%-- Lắng nghe sự kiện DOMContentLoaded để đảm bảo DOM đã được tải đầy đủ --%>
    document.addEventListener('DOMContentLoaded', function() {
        const productSizeSelect = document.getElementById('productSize');
        const productColorSelect = document.getElementById('productColor');
        const productQuantityInput = document.getElementById('productQuantity');
        const stockCheckForm = document.getElementById('stockCheckForm');

        <%-- Hàm này sẽ submit form kiểm tra tồn kho khi các lựa chọn thay đổi --%>
        function submitStockCheckForm() {
            stockCheckForm.submit();
        }

        <%-- Gán sự kiện 'change' cho các trường chọn size và màu sắc để tự động submit form --%>
        productSizeSelect.addEventListener('change', submitStockCheckForm);
        productColorSelect.addEventListener('change', submitStockCheckForm);
        <%-- Gán sự kiện 'change' cho trường số lượng để tự động submit form (khi giá trị thay đổi và input mất focus) --%>
        productQuantityInput.addEventListener('change', submitStockCheckForm);
        <%-- Có thể thêm sự kiện 'keyup' nếu muốn phản hồi nhanh hơn khi gõ số lượng, nhưng sẽ gây nhiều request hơn --%>
        // productQuantityInput.addEventListener('keyup', submitStockCheckForm);

        <%-- Đảm bảo số lượng không vượt quá maxQuantity khi người dùng nhập tay --%>
        productQuantityInput.addEventListener('input', function() {
            const max = parseInt(this.max);
            const value = parseInt(this.value);
            if (!isNaN(max) && !isNaN(value) && value > max) {
                this.value = max; <%-- Đặt lại giá trị về max nếu vượt quá --%>
            }
        });
        
        <%-- Cập nhật giá trị min cho số lượng nếu maxQuantity là 0 (hết hàng) khi trang tải lần đầu --%>
        if (parseInt(productQuantityInput.max) === 0) {
            productQuantityInput.min = 0;
            productQuantityInput.value = 0;
        }
    });
</script>
</html>