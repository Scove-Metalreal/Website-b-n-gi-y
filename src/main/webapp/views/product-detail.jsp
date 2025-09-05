<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${product.name}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/templates/shopper/css/theme.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        .product-container {
            margin-top: 50px;
        }
        .product-image {
            max-width: 80%;
            max-height: 400px;
            object-fit: contain;
            margin: 0 auto;
            display: block;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .product-title {
            font-weight: 600;
            margin-bottom: 15px;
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
        }
        .btn-buy {
            background-color: #1d3557;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-buy:hover {
            background-color: #457b9d;
        }
    </style>
</head>
<body>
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
                    
                    <p class="product-details">
                        <strong>Thương hiệu:</strong> ${product.brand.name} <br>
                        <strong>Danh mục:</strong> ${product.category.name}
                    </p>
                    
                    <hr>
                    
                    <p class="product-description">${product.description}</p>
                    
                    <hr>

                    <!-- Form chọn size và mua -->
                    <form action="${pageContext.request.contextPath}/add-to-cart" method="post">
                        <input type="hidden" name="productId" value="${product.id}">
    
					    <div class="form-group">
					        <label for="quantity">SỐ LƯỢNG:</label>
					        <input type="number" name="quantity" class="form-control" value="1" min="1" style="max-width: 100px;">
					    </div>
                        <div class="form-group mb-3">
                            <label for="size">SIZE:</label>
                            <select class="form-control" id="size" style="max-width: 120px;">
                                <option>37</option>
                                <option>38</option>
                                <option>39</option>
                                <option>40</option>
                                <option>41</option>
                                <option>42</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-buy">CHỌN MUA</button>
                    </form>
                </div>
            </div>
        </c:if>

        <c:if test="${product == null}">
            <p>Không tìm thấy sản phẩm.</p>
        </c:if>
    </div>
</body>
</html>
