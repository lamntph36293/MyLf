<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: black;
            padding: 10px 20px;
            color: white;
            position: relative;
        }

        .navbar-left {
            display: flex;
            align-items: center;
        }

        .navbar-left img {
            height: 50px;
        }

        .navbar-center {
            display: flex;
            align-items: center;
            flex-grow: 1;
            justify-content: center;
        }

        .search-bar {
            display: flex;
        }

        .search-bar input {
            width: 400px;
            padding: 10px;
            border-radius: 5px; /* Giảm bo tròn */
            border: 1px solid #ccc;
        }

        .search-button {
            background-color: black;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-left: 10px;
            ransition: background-color 0.3s, transform 0.2s;
        }
        .search-button:hover {
            background-color: red;
            transform: scale(1.05);
        }
        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .navbar-right a {
            color: white;
            font-size: 20px;
            position: relative;
        }
        .navbar-right a:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: scale(1.1);
        }
        .navbar-right a span {
            position: absolute;
            top: -10px;
            right: -10px;
            background-color: red;
            color: white;
            padding: 3px 6px;
            border-radius: 50%;
            font-size: 12px;
        }

        /*Thanh chạy ngang*/

        @keyframes slide {
            0% {
                transform: translateX(-100%);
            }
            100% {
                transform: translateX(120%);
            }
        }

        .discount-banner-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 40px;
            background-color: white;
            border-bottom: 1px solid #ddd;
            overflow: hidden;
            z-index: 9998;
        }

        .discount-banner {
            width: 100%;
            position: absolute;
            white-space: nowrap;
            font-size: 14px;
            color: black;
            padding: 10px 0;
            animation: slide 20s linear infinite;
        }

        @keyframes slide {
            0% {
                transform: translateX(-100%);
            }
            100% {
                transform: translateX(90%);
            }
        }


        .navbar {
            margin-top: 40px;
        }

        /*.main-content {*/
        /*    display: flex;*/
        /*    padding: 20px;*/
        /*}*/

        .sidebar {
            width: 20%;
            padding: 20px;
            border-right: 1px solid #ddd;
        }
        .filter-header {
            display: flex;
            align-items: center;
            font-size: 20px;
            color: #333;
            margin-bottom: 20px;
        }

        .filter-header i {
            margin-right: 10px;
            color: #333;
            font-size: 24px;
        }

        .filter-category {
            margin-bottom: 20px;
            cursor: pointer;
        }

        .filter-category h4 {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .filter-category h4 i {
            margin-right: 10px;
        }

        .filter-options {
            display: none;
            padding-left: 20px;
            margin-top: 10px;
        }

        .filter-options input {
            margin-right: 10px;
        }

        .filter-options label {
            display: block;
            margin-bottom: 5px;
        }

        .product-card {
            /*margin-left: 20px;*/
            height: 600px;
            width: 425px;
            /*border-radius: 20px;*/
            /*border: 1px solid #ddd;*/
            /*box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);*/
            padding: 0;
            /*text-align: center;*/
            /*transition: transform 0.3s, box-shadow 0.3s;*/
            background-color: #fff;
        }


        .product-card img {
            /*border-radius: 20px;*/
            width: 100%;
            height: 600px;
            object-fit: cover;
        }
        /*.product-card:hover {*/
        /*    transform: scale(1.05);*/
        /*}*/
        /*.product-name {*/
        /*    color: black;*/
        /*    transition: color 0.3s;*/
        /*}*/

        /*.product-card:hover {*/
        /*    color: red;*/
        /*}*/
        .product-grid {
            width: 100%;
            display: flex;
            grid-template-columns: repeat(4, 1fr);
            gap: 0;
            justify-content: center;
            margin-bottom: 200px;
        }

        .product-discount {
            background-color: red;
            color: white;
            padding: 5px;
            position: absolute;
            top: 10px;
            right: 10px;
            font-size: 12px;
            border-radius: 5px;
        }

        .old-price {
            text-decoration: line-through;
            color: #888;
        }

        .new-price {
            color: red;
            font-weight: bold;
        }

        .product-buttons form {
            margin-top: 10px;
        }

        .product-card button {
            padding: 10px 15px;
            font-size: 1rem;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        .product-card button[type="submit"] {
            background-color: #007bff;
            color: white;
        }

        .product-card button:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        /*Button mua ngay*/
        .buy-now-button, .add-to-cart-button {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.3s, transform 0.2s;
        }

        .buy-now-button {
            background-color: red;
            color: white;
        }

        .buy-now-button:hover {
            background-color: darkred;
            transform: scale(1.05);
        }

        /*Button thêm vào giỏ*/
        .add-to-cart-button {
            background-color: #0066CC;
            color: white;
        }

        .add-to-cart-button:hover {
            background-color: darkgreen;
            transform: scale(1.05);
        }
        .btn-success {
            width: 100px;
            height: 30px;
            background-color: #007bff; /* Màu xanh lá cây */
            border: 1px solid #343a40;
            border-radius: 10px;
            color: white;
        }
        .btn-outline-dark {
            width: 100px;
            height: 30px;
            background-color: white;
            border: 1px solid #343a40; /* Viền đen */
            border-radius: 10px;
        }

        .btn-outline-dark.text-dark {
            color: #343a40; /* Chữ đen */
        }
        /*Mũi tên trỏ xuống (Bộ lọc)*/
        .dropdown-menu {
            display: none;
            position: absolute;
            top: 50px;
            right: 20px;
            background-color: white;
            border: 1px solid #ccc;
            padding: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            z-index: 1000;
            border-radius: 5px;
        }

        .dropdown-menu a {
            display: block;
            color: black;
            text-decoration: none;
            padding: 8px 0;
        }

        .dropdown-menu a:hover {
            background-color: #f1f1f1;
        }

        .dropdown-menu button {
            background-color: black;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            text-align: left;
            margin-bottom: 10px;
        }

        .dropdown-menu button:last-child {
            margin-bottom: 0;
        }


        .dropdown-menu button:hover {
            background-color: red;
        }

        /*Lọc theo loại*/
        #filter-section {
            margin: 20px;
        }

        #filter-section label {
            display: block;
            margin-bottom: 10px;
        }

        /*Button Apply*/
        #apply-filters {
            margin-top: 10px;
            padding: 5px 10px;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }

        #apply-filters:hover {
            background-color: #0056b3;
        }
        .pagination-container {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            margin-bottom: 30px;
        }
        /*Phân trang*/
        .pagination {
            display: flex;
            gap: 10px;
        }

        .pagination a {
            padding: 10px 15px;
            margin: 0;
            text-decoration: none;
            color: black;
            border: 1px solid #ddd;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .pagination a.active {
            background-color: red;
            color: white;
            pointer-events: none;
        }

        .pagination a:hover {
            background-color: black;
            color: white;
        }
        .site-footer {
            background: #111;
            color: #fff;
            padding: 40px 20px;
            font-family: Arial, sans-serif;
        }

        .footer-container {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap; /* tự xuống dòng nếu màn hình nhỏ */
            gap: 30px;
        }

        .footer-container > div {
            flex: 1;
            min-width: 200px; /* đảm bảo không quá hẹp khi co màn hình */
        }

        .site-footer h4,
        .site-footer h5 {
            margin-bottom: 15px;
            font-weight: bold;
            color: #fff;
        }

        .site-footer p {
            margin: 5px 0;
            font-size: 14px;
            color: #ccc;
        }

        .site-footer ul {
            list-style: none;
            padding: 0;
        }

        .site-footer ul li {
            margin-bottom: 8px;
        }

        .site-footer ul li a {
            color: #ccc;
            text-decoration: none;
        }

        .site-footer ul li a:hover {
            color: #fff;
        }

        .footer-newsletter form {
            display: flex;
            margin-top: 10px;
        }

        .footer-newsletter input[type="email"] {
            padding: 8px;
            border: none;
            flex: 1;
            border-radius: 3px 0 0 3px;
        }

        .footer-newsletter button {
            background: #e91e63;
            border: none;
            color: #fff;
            padding: 8px 16px;
            border-radius: 0 3px 3px 0;
            cursor: pointer;
        }

        .footer-newsletter button:hover {
            background: #d81b60;
        }

        .footer-copy {
            text-align: center;
            margin-top: 30px;
            font-size: 13px;
            color: #aaa;
        }

        .dropdown-box {
            display: none;
            position: absolute;
            top: 40px;
            left: 0;
            background: white; /* nền Beige nhẹ */
            border: 1px solid #e5d9c6; /* viền màu Gold / Beige */
            padding: 10px;
            width: 180px;
            border-radius: 6px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            z-index: 999;
            animation: fadeIn 0.18s ease-in-out;
            /*font-family: 'Arial Black', Arial, sans-serif; !* chữ đậ  m *!*/
            color: #2c2c2c; /* chữ màu tối sang trọng */
        }

        .dropdown-box ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .dropdown-box li {
            padding: 8px;
            cursor: pointer;
            border-radius: 4px;
            font-size: 15px;
            transition: background 0.2s;
        }

        .dropdown-box li:hover {
            background: #f0e8db; /* hover nhẹ vàng/beige */
        }

        .category-wrapper:hover .dropdown-box {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-6px); }
            to { opacity: 1; transform: translateY(0); }
        }
        /* CSS cho slider chính */
        #main-slider {
            height: 800px;
            overflow: hidden;
        }

        .carousel-item {
            height: 800px;
        }

        .carousel-item img {
            height: 100%;
            object-fit: cover;
            width: 100%;
        }


        .carousel-item {
            transition: transform 0.8s ease-in-out;
        }


        .carousel-control-prev,
        .carousel-control-next {
            width: 50px;
            height: 50px;
            background-color: rgba(0, 0, 0, 0.3);
            border-radius: 50%;
            top: 50%;
            transform: translateY(-50%);
            opacity: 0;
            transition: opacity 0.3s, background-color 0.3s;
        }

        #main-slider:hover .carousel-control-prev,
        #main-slider:hover .carousel-control-next {
            opacity: 1;
        }

        .carousel-control-prev:hover,
        .carousel-control-next:hover {
            background-color: rgba(0, 0, 0, 0.7);
        }

        .carousel-control-prev {
            left: 20px;
        }

        .carousel-control-next {
            right: 20px;
        }


        .carousel-indicators button {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            margin: 0 5px;
            border: 2px solid white;
            background-color: transparent;
        }

        .carousel-indicators button.active {
            background-color: white;
        }


        .carousel-caption {
            bottom: 80px;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.8);
            background: rgba(0, 0, 0, 0.5);
            padding: 20px;
            border-radius: 10px;
            max-width: 600px;
            margin: 0 auto;
        }

        .carousel-caption h3 {
            font-size: 2.5rem;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .carousel-caption p {
            font-size: 1.2rem;
        }


        .carousel-caption {
            animation: fadeInUp 0.8s ease 0.3s both;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        #product-carousel {
            position: relative;
            width: 100%;
            margin: 30px 0 60px;
            padding: 0 50px;
        }

        .product-slide {
            display: flex;
            justify-content: center;
            /*gap: 25px;*/
            padding: 0 15px;
        }

        .product-item {
            width: 280px;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            text-align: center;
        }

        .product-item:hover {
            transform: translateY(-12px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }

        .item-image {
            height: 350px;
            overflow: hidden;
        }

        .item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.7s ease;
        }

        .product-item:hover .item-image img {
            transform: scale(1.15);
        }

        .item-info {
            padding: 20px;
        }

        .item-info h5 {
            margin: 0 0 8px 0;
            font-size: 16px;
            color: #333;
        }

        .item-info p {
            margin: 0;
            color: #666;
            font-size: 14px;
        }

        /*điều khiểnproduct  */
        #product-carousel .carousel-control-prev,
        #product-carousel .carousel-control-next {
            width: 40px;
            height: 40px;
            background-color: rgba(0, 0, 0, 0.5);
            opacity: 0.7;
        }

        #product-carousel .carousel-control-prev {
            left: -10px;
        }

        #product-carousel .carousel-control-next {
            right: -10px;
        }

        #product-carousel .carousel-control-prev:hover,
        #product-carousel .carousel-control-next:hover {
            background-color: rgba(0, 0, 0, 0.8);
            opacity: 1;
        }

        /* Indicators cho product carousel */
        #product-carousel .carousel-indicators {
            bottom: -40px;
        }

        #product-carousel .carousel-indicators button {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin: 0 4px;
            border: 1px solid #333;
            background-color: transparent;
        }

        #product-carousel .carousel-indicators button.active {
            background-color: #333;
        }
        .alert-overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.45);
            z-index: 999999;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .alert-box {
            background: white;
            padding: 25px 30px;
            border-radius: 12px;
            min-width: 320px;
            text-align: center;
            animation: scaleIn .25s ease;
        }

        .alert-box.success h4 { color: #28a745; }
        .alert-box.error h4 { color: #dc3545; }

        .alert-box button {
            margin-top: 15px;
            padding: 8px 20px;
            border: none;
            border-radius: 6px;
            background: black;
            color: white;
            cursor: pointer;
        }

        @keyframes scaleIn {
            from { transform: scale(.85); opacity: 0; }
            to   { transform: scale(1); opacity: 1; }
        }
    </style>
</head>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<body>

<!-- Thanh chạy ngang với mã giảm giá -->
<div class="discount-banner-container">
    <div class="discount-banner">
        FREESHIP NỘI THÀNH HÀ NỘI || ĐỒNG GIÁ VẬN CHUYỂN 30.000VNĐ 34 TỈNH THÀNH
    </div>
</div>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left" style="position: relative; display: flex; align-items: center;">

        <a href="trang-chu">
            <img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="OMEN SHOP">
        </a>

        <div class="category-wrapper" style="position: relative; margin-left: 50px;">
            <h3 class="category-title"
                style="font-family: 'Arial Black', Arial, sans-serif;
                   font-size: 30px;
                   margin: 0;
                   cursor: pointer;">
                ÁO NAM
            </h3>

            <!-- Dropdown mini -->
            <div class="dropdown-box">
                <ul>
                    <c:forEach var="item" items="${loai}">
                        <li onclick="window.location.href='/trang-chu/loc?loaiSP=${item}'">${item}</li>
                    </c:forEach>
                </ul>
            </div>

        </div>

    </div>

    <div class="navbar-center">
        <form action="/trang-chu/tim">
            <div style="display: flex">
                <div class="search-bar">
                    <input type="text" placeholder="Bạn cần tìm gì?" name="Search">
                </div>
                <button class="search-button" type="submit">Tìm Kiếm</button>
            </div>
        </form>
    </div>

    <c:if test="${not empty message}">
        <script>
            alert("${message}");
            window.location.href = '/trang-chu/trang-chu'; // Đường dẫn đến trang chủ
        </script>
    </c:if>
    <c:if test="${not empty messaage}">
        <script>
            alert("${messaage}");
        </script>
    </c:if>

    <div class="navbar-right">
        <p style="margin-top: 14px">Xin chào, ${customerName}</p>

        <a href="<c:choose>
             <c:when test="${isLoggedIn}">
                 /trang-chu/thong-tin-khach-hang
             </c:when>
             <c:otherwise>
                 # <!-- Stay on the same page if not logged in -->
             </c:otherwise>
         </c:choose>" onclick="<c:if test='${not isLoggedIn}'>toggleDropdown()</c:if>">
            <i class="fas fa-user"></i>
        </a>

        <c:choose>
            <c:when test="${not isLoggedIn}">
                <div id="profile-dropdown" class="dropdown-menu">
                    <button onclick="window.location.href='/dang-nhap/login'">Đăng Nhập</button>
                    <button onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>
                </div>
            </c:when>
            <c:otherwise>
                <div id="profile-dropdown" class="dropdown-menu" style="display:none;">
                    <button onclick="window.location.href='/dang-nhap/login'">Đăng Nhập</button>
                    <button onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>
                </div>
            </c:otherwise>
        </c:choose>


        <c:choose>
            <c:when test="${not isLoggedIn}">
                <button style="display: none" onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>

            </c:when>
            <c:otherwise>
                <a href="/trang-chu/gio-hang"><i class="fas fa-shopping-cart"></i></a> <!-- Giỏ hàng -->
                <a href=""></a>

                <a href="/dang-nhap/logout">Đăng Xuất</a>

            </c:otherwise>
        </c:choose> <!-- Giỏ hàng -->
    </div>

</div>

<div class="main-content">
    <script>
        // Kiểm tra khi người dùng submit form
        function validateForm() {
            // Kiểm tra nếu không có radio button nào được chọn
            if (!document.querySelector('input[name="loaiSP"]:checked')) {
                // Nếu chưa chọn, giữ trạng thái làm mờ nút và ngừng submit form
                return false;
            }
            return true;
        }

        //thay đổi trạng thái của radio button
        document.querySelectorAll('input[name="loaiSP"]').forEach(function(input) {
            input.addEventListener('change', function() {

                document.getElementById('btnSubmit').style.opacity = '1';
                document.getElementById('btnSubmit').style.pointerEvents = 'auto';
            });
        });
    </script>

    <!-- Slider chính -->
    <div id="main-slider" class="carousel slide" data-bs-ride="carousel" style="width: 100%; height: 800px;">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#main-slider" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#main-slider" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#main-slider" data-bs-slide-to="2"></button>
        </div>

        <div class="carousel-inner" style="height: 100%;">
            <!-- Ảnh hiện tại-->
            <div class="carousel-item active" style="height: 100%;">
                <a href="${pageContext.request.contextPath}/trang-chu/mua-ngay">
                    <img src="https://www.way.com.vn/vnt_upload/File/Image/500.jpg"
                         class="d-block w-100"
                         alt="Thời trang nam"
                         style="height: 100%; object-fit: cover;">
                </a>
                <div class="carousel-caption d-none d-md-block" style="background: rgba(0,0,0,0.5); padding: 20px; border-radius: 10px;">
                    <h3>Phong cách đương đại</h3>
                    <p>Khám phá bộ sưu tập mới nhất</p>
                </div>
            </div>

            <!-- Ảnh: Thời trang -->
            <div class="carousel-item" style="height: 100%;">
                <a href="${pageContext.request.contextPath}/trang-chu/mua-ngay">
                    <img src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?q=80&w=2070&auto=format&fit=crop"
                         class="d-block w-100"
                         alt="Thời trang nam sang trọng"
                         style="height: 100%; object-fit: cover;">
                </a>
                <div class="carousel-caption d-none d-md-block" style="background: rgba(0,0,0,0.5); padding: 20px; border-radius: 10px;">
                    <h3>Sang trọng & Tinh tế</h3>
                    <p>Bộ sưu tập áo sơ mi cao cấp</p>
                </div>
            </div>

            <!-- Ảnh: Phong cách-->
            <div class="carousel-item" style="height: 100%;">
                <a href="${pageContext.request.contextPath}/trang-chu/mua-ngay">
                    <img src="https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?q=80&w=2070&auto=format&fit=crop"
                         class="d-block w-100"
                         alt="Streetwear thời trang"
                         style="height: 100%; object-fit: cover;">
                </a>
                <div class="carousel-caption d-none d-md-block" style="background: rgba(0,0,0,0.5); padding: 20px; border-radius: 10px;">
                    <h3>Phong cách đường phố</h3>
                    <p>Trẻ trung, năng động, cá tính</p>
                </div>
            </div>
        </div>

        <!-- Nút điều khiển -->
        <button class="carousel-control-prev" type="button" data-bs-target="#main-slider" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#main-slider" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>
    </div>
    <br><br>

    <h3 style="padding-left: 100px; margin-top: 40px;">
        <strong>Phong cách đơn giản</strong>
    </h3>
    <br>

    <!-- Sản phẩm->SPCT -->
    <div id="product-carousel" class="carousel slide" data-bs-ride="false">

        <c:set var="totalProducts" value="${sanPham.size()}" />
        <c:set var="slidesCount" value="${(totalProducts + 3) / 4}" />
        <div class="carousel-indicators">
            <c:forEach begin="0" end="${slidesCount - 1}" var="slideIndex">
                <button type="button"
                        data-bs-target="#product-carousel"
                        data-bs-slide-to="${slideIndex}"
                        <c:if test="${slideIndex == 0}">class="active"</c:if>>
                </button>
            </c:forEach>
        </div>

        <!-- Slides -->
        <div class="carousel-inner">
            <c:forEach begin="0" end="${slidesCount - 1}" var="slideIndex">
                <div class="carousel-item <c:if test="${slideIndex == 0}">active</c:if>">
                    <div class="product-slide">
                        <c:forEach begin="${slideIndex * 4}" end="${slideIndex * 4 + 3}" var="productIndex">
                            <c:if test="${productIndex < totalProducts}">
                                <c:set var="sp" value="${sanPham[productIndex]}" />
                                <div class="product-card" onclick="location.href='/trang-chu/san-pham-chi-tiet?idSanPham=${sp.id}'">
<%--                                    <div class="item-image">--%>
                                        <img src="${sp.anh}" alt="${sp.ten}">
<%--                                    </div>--%>
<%--                                    <div class="item-info">--%>
                                        <h5>${sp.ten}</h5>
                                        <p>
                                            <fmt:formatNumber value="${sp.gia_ban}" type="number" groupingUsed="true"/> Đ
                                        </p>

<%--                                    </div>--%>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Nút điều khiển -->
        <button class="carousel-control-prev" type="button" data-bs-target="#product-carousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#product-carousel" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>
    </div>

    <div style="text-align:center; margin-top:20px;">
        <a href="http://localhost:8080/trang-chu/mua-ngay"
           style="
           height: 50px;
           width: 200px;
           font-size: 26px;
            display:inline-block;
            background-color:black;
            color:white;
            padding:6px 24px;
            text-decoration:none;
            font-weight:bold;
            border-radius:5px;
            transition: background-color 0.3s;
       "
           onmouseover="this.style.backgroundColor='#333'"
           onmouseout="this.style.backgroundColor='black'">
            MUA NGAY
        </a>
    </div>
    <br><br><br>

    <div class="logo"
         style=" display: flex; justify-content: center; height: auto; padding-bottom: 100px; gap: 100px">
        <a href="http://localhost:8080/trang-chu/trang-chu">
            <img src="https://haitrieu.com/wp-content/uploads/2022/05/Logo-Owen-Black-768x205.png"
                 alt="Tên Thương Hiệu"
                 style="height: 75px; width: 300px; cursor:pointer;">
        </a>
        <a href="https://duonglinkcuaBan.com">
            <img src="https://mcdn.coolmate.me/image/February2024/COOLMATE_FULL_LOGO_-_BLACK_(1).jpg"
                 alt="Tên Thương Hiệu"
                 style="height: 180px; width: 300px; cursor:pointer;">
        </a>
        <a href="http://localhost:8080/trang-chu/trang-chu">
            <img src="https://cdn.mos.cms.futurecdn.net/786NzPhpXo6G8hkutJkHTM.jpg"
                 alt="Tên Thương Hiệu"
                 style="height: 120px; width: 200px; cursor:pointer;">
        </a>
        <a href="http://localhost:8080/trang-chu/trang-chu">
            <img src="https://www.spl.com.pk/wp/wp-content/uploads/2020/09/PEDRO_Primary-Black-Logo-1116x293.png"
                 alt="Tên Thương Hiệu"
                 style="height: 75px; width: 300px; cursor:pointer;">
        </a>
    </div>

</div>

<% if (request.getAttribute("redirectMessage") != null) { %>
<script>
    alert("<%= request.getAttribute("redirectMessage") %>");
    window.location.href = "/dang-nhap/login"; // Chuyển hướng sau khi nhấn OK
</script>
<% } %>
<script>
    document.getElementById('apply-filters').addEventListener('click', function () {
        const selectedTypes = Array.from(
            document.querySelectorAll('input[name="product-type"]:checked')
        ).map(checkbox => checkbox.value);

        const products = document.querySelectorAll('.product');

        products.forEach(product => {
            const productType = product.dataset.type; // Sử dụng dataset để dễ dàng lấy loại
            if (selectedTypes.length === 0 || selectedTypes.includes(productType)) {
                product.style.display = 'block';
            } else {
                product.style.display = 'none';
            }
        });
    });

    function toggleDropdown() {
        const dropdown = document.getElementById('profile-dropdown');
        dropdown.style.display = dropdown.style.display === 'block' ? 'none' : 'block';
    }

    window.onclick = function(event) {
        if (!event.target.matches('.fa-user')) {
            const dropdown = document.getElementById('profile-dropdown');
            if (dropdown.style.display === 'block') {
                dropdown.style.display = 'none';
            }
        }
    }

    function toggleFilter(id) {
        const filterOptions = document.getElementById(id);
        filterOptions.style.display = filterOptions.style.display === "none" || filterOptions.style.display === "" ? "block" : "none";
    }

    function searchProducts() {
        let query = document.querySelector('.search-bar input').value;
        query = query.trim().replace(/\s+/g, ' ');
        window.location.href = '/home/search?query=' + encodeURIComponent(query);
    }

    function filterByCategory(category) {
        window.location.href = '/home/filter?loai=' + encodeURIComponent(category);
    }
</script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const productCarousel = document.getElementById('product-carousel');

        const carousel = new bootstrap.Carousel(productCarousel, { interval: 5000 });
    });
</script>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<!-- Không cần Bootstrap 4.5.2 vì đã dùng Bootstrap 5.3.3 -->
<c:if test="${not empty successMessage}">
    <div class="alert-overlay">
        <div class="alert-box success">
            <h4>Thành công</h4>
            <p>${successMessage}</p>
            <button onclick="closeAlert()">OK</button>
        </div>
    </div>
</c:if>

<c:if test="${not empty errorMessage}">
    <div class="alert-overlay">
        <div class="alert-box error">
            <h4>Lỗi</h4>
            <p>${errorMessage}</p>
            <button onclick="closeAlert()">OK</button>
        </div>
    </div>
</c:if>
<script>
    function closeAlert() {
        const overlay = document.querySelector('.alert-overlay');
        if (overlay) {
            overlay.remove();
        }
    }

    document.addEventListener("keydown", function (event) {
        if (event.key === "Enter") {
            const alertBox = document.querySelector('.alert-overlay');
            if (alertBox) {
                event.preventDefault();
                closeAlert();
            }
        }
    });
</script>

</body>
<script>
    function closeAlert() {
        document.querySelector('.alert-overlay')?.remove();
    }
</script>
<footer class="site-footer">
    <div class="footer-container">

        <div class="footer-info">
            <a href="trang-chu"><img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="Style life" style="height: 50px; width: 200px"></a>
            <h4>CÔNG TY CỔ PHẦN THỜI TRANG KOWIL VIỆT NAM</h4>
            <h4>Hotline: 1900 8079 <br>
                8:30 - 19:00 tất cả các ngày trong tuần</h4>
            <p>VP Hà Nội: Tầng 17 tòa Viwaseen, 48 Tố Hữu, Nam Từ Liêm</p>
            <p>VP TP.HCM: 186A Nam Kỳ Khởi Nghĩa, Quận 3</p>
        </div>

        <div class="footer-links">
            <h5>GIỚI THIỆU OMEN</h5>
            <ul>
                <li><a href="#">Giới thiệu</a></li>
                <li><a href="#">Blog</a></li>
                <li><a href="#">Hệ thống cửa hàng</a></li>
                <li><a href="#">Liên hệ</a></li>
                <li><a href="#">Chính sách bảo mật</a></li>
            </ul>
        </div>

        <div class="footer-support">
            <h5>HỖ TRỢ KHÁCH HÀNG</h5>
            <ul>
                <li><a href="#">Hỏi đáp</a></li>
                <li><a href="#">Chính sách vận chuyển</a></li>
                <li><a href="#">Hướng dẫn chọn size</a></li>
                <li><a href="#">Thanh toán</a></li>
                <li><a href="#">Đổi trả</a></li>
            </ul>
        </div>

        <div class="footer-social">
            <h5>KẾT NỐI</h5>
            <ul>
                <li><a href="#">Facebook</a></li>
                <li><a href="#">Instagram</a></li>
                <li><a href="#">YouTube</a></li>
                <li><a href="#">Zalo</a></li>
            </ul>
        </div>
    </div>

    <div class="footer-copy">
        <p>© 2020 by Kowil Fashion - Phú Thái Holdings</p>
    </div>
</footer>

</html>