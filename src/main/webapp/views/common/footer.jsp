<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!-- Phần footer (chân trang) của trang web -->
<footer class="bg-dark text-light mt-5 pt-4 pb-3">
    <!-- Container bao quanh nội dung footer, giúp căn chỉnh và tạo khoảng cách -->
    <div class="container">
        <!-- Hàng (row) chứa các cột thông tin trong footer -->
        <div class="row">
            <!-- Cột "Giới thiệu" -->
            <div class="col-md-4 mb-3">
                <h5>TopShoe</h5>
                <p>
                    Cửa hàng giày uy tín với các mẫu giày thể thao, sneaker và giày thời trang.
                    Cam kết hàng chính hãng, chất lượng cao, giá hợp lý.
                </p>
            </div>
            
            <!-- Cột "Liên hệ" -->
            <div class="col-md-4 mb-3">
                <h5>Liên hệ</h5>
                <!-- Danh sách không có dấu chấm đầu dòng để hiển thị thông tin liên hệ -->
                <ul class="list-unstyled">
                    <li><i class="fa fa-map-marker-alt"></i> 123 Đường ABC, Quận 1, TP.HCM</li>
                    <li><i class="fa fa-phone"></i> 0123 456 789</li>
                    <li><i class="fa fa-envelope"></i> support@topshoe.com</li>
                </ul>
            </div>
            
            <!-- Cột "Mạng xã hội" -->
            <div class="col-md-4 mb-3">
                <h5>Kết nối với chúng tôi</h5>
                <!-- Các liên kết đến mạng xã hội với biểu tượng Font Awesome -->
                <a href="#" class="text-light me-3"><i class="fab fa-facebook fa-lg"></i></a>
                <a href="#" class="text-light me-3"><i class="fab fa-instagram fa-lg"></i></a>
                <a href="#" class="text-light me-3"><i class="fab fa-tiktok fa-lg"></i></a>
                <a href="#" class="text-light"><i class="fab fa-youtube fa-lg"></i></a>
            </div>
        </div>
        
        <!-- Đường phân cách ngang -->
        <hr class="bg-light">
        
        <!-- Thông tin bản quyền (Copyright) -->
        <div class="text-center">
            <p class="mb-0">© 2025 TopShoe. All rights reserved.</p>
        </div>
    </div>
</footer>