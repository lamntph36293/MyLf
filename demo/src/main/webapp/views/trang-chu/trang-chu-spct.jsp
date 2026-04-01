<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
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

        .main-content {
            display: flex;
            padding: 20px;
        }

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
            margin-left: 20px;
            width: 300px;
            border-radius: 20px;
            border: 1px solid #ddd;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            padding: 15px;
            text-align: center;
            position: relative;
            transition: transform 0.3s, box-shadow 0.3s;
            background-color: #fff;
        }


        .product-card img {
            border-radius: 20px;
            width: 95%;
            height: 300px;
            object-fit: cover;
        }
        .product-card:hover {
            transform: scale(1.05);
        }
        .product-name {
            color: black;
            transition: color 0.3s;
        }

        .product-card:hover {
            color: red;
        }
        .product-grid {
            width: 100%;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin: 0 auto;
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
        .product-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: 10px;
        }
        .kichCo-container {
            display: flex;
            flex-wrap: wrap;       /* xuống dòng nếu vượt quá 4 nút */
            gap: 20px;             /* khoảng cách giữa các nút */
            justify-content: flex-start; /* căn trái, có thể đổi center nếu muốn */
        }

        .btn-kich-co {
            background-color: #EEEEEE;
            color: #111111;
            border: none;
            border-radius: 5px;
            height: 40px;
            min-width: 50px;
            padding: 0 20px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-kich-co:hover {
            background-color: #111111;
            color: white
        }

        .btn-kich-co.selected {
            background-color: white;
            color: black;
            border: 2px solid black;
        }

        .btn-mau {
            background-color: #EEEEEE;
            color: #111111;
            border: none;
            border-radius: 5px;
            height: 40px;              /* cao nút */
            min-width: 50px;          /* rộng nút */
            padding: 0 20px;           /* padding ngang */
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-mau:hover {
            background-color: #111111;
            color: white
        }

        /* Nút được chọn */
        .btn-mau.selected {
            background-color: white;   /* nền trắng */
            color: black;              /* chữ đen */
            border: 2px solid black;   /* viền đen */
        }

        /* Khung nền mờ */
        .size-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }
        /* Khung popup */
        .size-modal-content {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            max-width: 2000px;
            animation: fadeIn 0.3s;
        }
        @keyframes fadeIn {
            from { transform: scale(0.7); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .btn-kich-co.disabled {
            background: #bfbfbf;    /* xám */
            color: white;           /* chữ trắng */
            border-color: #999;
            cursor: not-allowed;
            pointer-events: none;   /* không click được */
        }

        /*.btn-kich-co {*/
        /*    padding: 10px 15px;*/
        /*    margin: 5px;*/
        /*    border-radius: 6px;*/
        /*    background: #fff;*/
        /*    border: 1px solid #ccc;*/
        /*    cursor: pointer;*/
        /*}*/
        .btn-kich-co.disabled {
            background: #8c8c8c;
            color: white;
            border-color: #999;
            cursor: not-allowed;
            pointer-events: none;
        }
        .btn-mau {
            padding: 8px 12px;
            margin: 5px;
            border: 1px solid #ccc;
            cursor: pointer;
            border-radius: 6px;
        }
        .btn-mau.selected {
            border: 2px solid black;
            background: white;
            color: black;
        }
        .btn-leuleu {
            padding: 8px 12px;
            margin: 5px;
            border: 1px solid #ccc;
            cursor: pointer;
            border-radius: 6px;
        }

        .review-box {
            width: 100%;
            max-width: 60%;
            background: #f8f9fb;
            border: 1px solid #e3e6ed;
            border-radius: 12px;
            padding: 20px;
            margin: 20px auto;
            font-family: Arial, sans-serif;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .review-header {
            font-size: 20px;
            font-weight: bold;
            color: black;
            margin-bottom: 15px;
            margin-left: 20px;
            /*text-align: center;*/
        }

        .rating-stars span {
            padding-left: 2px;
            font-size: 24px;
            color: #f5c518; /* màu sao */
            cursor: pointer;
            transition: 0.2s;
        }

        .rating-stars span:hover {
            transform: scale(1.2);
        }

        .review-input {
            width: 95%;
            padding: 12px;
            border: 1px solid #d0d4dd;
            border-radius: 8px;
            margin: 15px;
            font-size: 14px;
            resize: none;
        }

        .review-submit {
            margin: 15px 0px 0px 10%;
            background: black;
            border: none;
            padding: 12px 10px;
            color: white;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            width: 20%;
            transition: 0.25s;
        }

        .review-submit:hover {
            border: 1px solid lightgrey;
            background: white;
            color: black;
        }
        /* CSS cho sản phẩm gợi ý */
        .suggested-products {
            margin: 60px 0;
            padding: 0 100px;
        }

        .suggested-title {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #333;
            text-align: left;
        }

        .suggested-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin: 0 auto;
        }

        .suggested-item {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            text-align: center;
        }

        .suggested-item:hover {
            transform: translateY(-12px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }

        .suggested-image {
            height: 350px;
            overflow: hidden;
        }

        .suggested-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.7s ease;
        }

        .suggested-item:hover .suggested-image img {
            transform: scale(1.15);
        }

        .suggested-info {
            padding: 20px;
        }

        .suggested-info h5 {
            margin: 0 0 8px 0;
            font-size: 16px;
            color: #333;
        }

        .suggested-info p {
            margin: 0;
            color: #666;
            font-size: 14px;
        }
        .buy-now-btn {
            background-color: #EE0000;
            color: #fff;
            padding: 14px 30px;
            font-size: 16px;
            border: none;
            cursor: pointer;
            transition: background-color 0.25s ease, transform 0.15s ease;
        }

        .buy-now-btn:not(.disabled):hover {
            background-color: #CC0000;
            transform: translateY(-1px);
        }

        .buy-now-btn.disabled,
        .buy-now-btn:disabled {
            background-color: #cfcfcf;
            color: #666;
            cursor: not-allowed;
            transform: none;
        }

        .buy-now-btn.disabled:hover,
        .buy-now-btn:disabled:hover {
            background-color: #cfcfcf;
        }
        .add-cart-btn {
            background-color: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 12px 28px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
            transition: all 0.3s ease; }
        .add-cart-btn:disabled {
            background-color: #f2f2f2;
            border-color: #ccc;
            color: #888;
            cursor: not-allowed;
            transform: none;
        }
        .toast {
            position: fixed;
            top: 25px;
            right: 25px;
            min-width: 300px;
            max-width: 380px;
            padding: 14px 18px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 15px;
            font-weight: 500;
            color: #fff;
            box-shadow: 0 10px 30px rgba(0,0,0,0.18);
            z-index: 9999;
            animation: slideIn 0.5s ease, fadeOut 0.5s ease 3s forwards;
        }

        .toast-success {
            background: linear-gradient(135deg, #20c997, #38d9a9);
        }

        .toast-error {
            background: linear-gradient(135deg, #ff6b6b, #fa5252);
        }

        .toast-icon {
            font-size: 20px;
        }

        @keyframes slideIn {
            from {
                transform: translateX(120%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes fadeOut {
            to {
                opacity: 0;
                transform: translateX(120%);
            }
        }
        .edit-icon {
            color: #0d6efd;
            cursor: pointer;
            font-size: 15px;
            transition: 0.2s;
        }

        .edit-icon:hover {
            color: #084298;
            transform: scale(1.1);
        }
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        /* Modal box */
        .modal-box {
            background: white;
            padding: 30px;
            border-radius: 12px;
            width: 90%;
            max-width: 500px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        }

        .modal-box h3 {
            margin: 0 0 20px 0;
            font-size: 20px;
            color: #333;
        }

        .modal-box textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            resize: vertical;
            margin-bottom: 15px;
            font-family: inherit;
        }

        .modal-box textarea:focus {
            outline: none;
            border-color: #4CAF50;
        }

        /* Rating stars trong modal */
        .edit-stars {
            display: flex;
            gap: 5px;
            margin-bottom: 20px;
            font-size: 30px;
        }

        .edit-stars span {
            cursor: pointer;
            color: #ccc;
            transition: color 0.2s;
        }

        .edit-stars span:hover {
            color: gold;
        }

        /* Modal actions */
        .modal-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        .btn-cancel, .btn-confirm {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-cancel {
            background: #f5f5f5;
            color: #666;
        }

        .btn-cancel:hover {
            background: #e0e0e0;
        }

        .btn-confirm {
            background: #0099FF;
            color: white;
        }

        .btn-confirm:hover {
            background: #0066FF;
        }

        /* Edit icon styling */
        .edit-icon {
            color: #0099FF;
            cursor: pointer;
            font-size: 16px;
            margin-left: 8px;
            transition: color 0.2s;
        }

        .edit-icon:hover {
            color: #0099FF;
        }
        .my-review-badge {
            background: #0099FF;
            color: white;
            font-size: 12px;
            padding: 3px 8px;
            border-radius: 12px;
        }

    </style>
</head>
<body>
<!-- Thanh chạy ngang với mã giảm giá -->
<div class="discount-banner-container">
    <div class="discount-banner">
        FREESHIP NỘI THÀNH HÀ NỘI || ĐỒNG GIÁ VẬN CHUYỂN 30.000VNĐ 34 TỈNH THÀNH
    </div>
</div>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">
        <a href="trang-chu"><img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="OMEN"></a>
        <%--        <a href="trang-chu"><span style="color: white; font-size: 20px; margin-left: 10px;">OMEN SHOP</span></a>--%>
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
            window.location.href = '/trang-chu/trang-chu';
        </script>
    </c:if>
    <c:if test="${not empty messaage}">
        <script>
            alert("${messaage}");
        </script>
    </c:if>
    <div class="navbar-right">
        <p>Xin chào, ${customerName}</p>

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
                <!-- Show login dropdown menu if user is not logged in -->
                <button style="display: none" onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>

            </c:when>
            <c:otherwise>
                <a href="/trang-chu/gio-hang"><i class="fas fa-shopping-cart"></i></a> <!-- Giỏ hàng -->
                <a href=""></a>

                <a href="/dang-nhap/logout">Đăng Xuất</a>

            </c:otherwise>
        </c:choose> <!-- Giỏ hàng -->
        <%--        <button class="search-button" onclick="">Đăng xuất</button>--%>
    </div>

</div>

<div class="main-content">
    <div style="display: flex; justify-content: center; gap: 100px; padding: 0px 20% 0px 20%; width: 100%">
        <div>
            <img src="${anhKhongTrung[0]}" alt="Ảnh sản phẩm" style="height: 800px; width: 600px">
        </div>
        <div>
            <h1 style="width: 70%">${tenKhongTrung[0]}</h1>
            <p style="font-size:28px; font-weight:bold; color:#d0021b;">
                <c:if test="${coSanPhamChiTiet}">
                    <fmt:formatNumber value="${danhSachSanPhamChiTiet[0].gia_ban}"
                                      type="number" groupingUsed="true"/> Đ
                </c:if>

                <c:if test="${!coSanPhamChiTiet}">
                    <span style="color: gray; font-size:20px;">Đang cập nhật</span>
                </c:if>
            </p>

            <br><br>
            <hr>
            <div style="display: flex; justify-content: space-between">
                <p  style="margin: 20px 0px 15px 0px; font-size: 30px">
                    <strong>
                        Kích cỡ:
                    </strong>
                </p>
                <a href="javascript:void(0)"
                   onclick="openSizeGuide()"
                   style="color: black; margin-top: 10px; text-decoration: underline; cursor: pointer; font-size: 16px;">
                    Hướng dẫn chọn size
                </a>
            </div>
            <div id="sizeModal" class="size-modal" onclick="closeSizeGuide()">
                <div class="size-modal-content" onclick="event.stopPropagation()">
                    <img style="width: 1200px; height: auto" src="${pageContext.request.contextPath}/anhh/anhsize.png">
                    <br><br>
                    <button onclick="closeSizeGuide()" style="padding: 8px 15px;">Đóng</button>
                </div>
            </div>

            <div class="kichCo-container">
                <c:if test="${coSanPhamChiTiet}">
                    <c:forEach var="size" items="${kichCoKhongTrung}">
                        <button type="button"
                                class="btn-kich-co"
                                data-id="${size.id_kich_co}"
                                value="${size.id_kich_co}">
                                ${size.ten_kich_co}
                        </button>
                    </c:forEach>
                </c:if>
                <c:if test="${!coSanPhamChiTiet}">
                    <p style="color: gray; font-style: italic;">
                        Chưa có kích cỡ khả dụng
                    </p>
                </c:if>
            </div>
            <br><br><hr>

            <p style="margin: 20px 0px 15px 0px; font-size: 30px">
                <strong>Màu sắc:</strong>
            </p>

            <!-- Hiển thị màu sắc theo size -->
            <div id="mauSac-container">
                <c:if test="${coSanPhamChiTiet}">
                    <c:forEach var="kc" items="${tatCaKichCo}">
                        <c:set var="dsMau" value="${mauSacTheoKichCo[kc.id_kich_co]}" />
                        <div class="mau-sac-list" data-size-id="${kc.id_kich_co}" style="display: none;">
                            <c:forEach var="m" items="${dsMau}">
                                <button type="button" class="btn-mau" data-id="${m.id_mau_sac}">
                                        ${m.ten_mau_sac}
                                </button>
                            </c:forEach>
                        </div>
                    </c:forEach>
                </c:if>

                <c:if test="${!coSanPhamChiTiet}">
                    <p style="color: gray; font-style: italic;">
                        Chưa có màu sắc khả dụng
                    </p>
                </c:if>
            </div>

            <br><hr>

            <form action="/trang-chu/thanh-toan-mua-ngay" method="GET">
                <input type="hidden" name="idSanPhamChiTiet" value="${spct.id_san_pham_ct}"/>
                <button type="submit" class="btn-leuleu buy-now-btn"
                        style="<c:if test='${spct.so_luong_ton <= 0}'>opacity: 0.5; pointer-events: none; cursor: not-allowed;</c:if>">
                    Mua ngay
                </button>
                <c:if test="${!coSanPhamChiTiet}">
                    <p style="color:red; font-size:14px; margin-top:5px;">
                        Sản phẩm đang được cập nhật phiên bản để bán
                    </p>
                </c:if>
            </form>
            <form action="/trang-chu/gio-hang/add" method="POST">
                <input type="hidden" name="idSanPhamChiTiet" value="${spct.id_san_pham_ct}"/>
                <input type="hidden" name="idSanPham" value="${idSanPham}"/>
                <button class="btn-leuleu btn btn-primary add-cart-btn" type="submit"
                        style="<c:if test='${spct.so_luong_ton <= 0}'>opacity: 0.5; pointer-events: none; cursor: not-allowed;</c:if>">
                    Thêm vào giỏ hàng
                </button>
            </form>


            <p style="margin: 20px 0px 15px 0px; font-size: 30px">
                <strong>Mô tả:</strong>
            </p>

            <p style="margin: 20px 0px 15px 0px; font-size: 20px">
                ${danhSachSanPhamChiTiet[0].sanPham.moTa}
            </p>
        </div>
    </div>

</div>
<br>
<hr style="width: 60%; padding-right: 20%">
<br>
<div>
    <div class="review-box">
        <div class="review-header">Đánh giá sản phẩm</div>
        <form id="reviewForm" action="/trang-chu/danh-gia/add" method="post">
            <input type="hidden" name="idSanPham" value="${idSanPham}">
            <input type="hidden" name="soSao" id="soSaoInput" value="5">

            <textarea class="review-input" name="noiDung" rows="4" minlength="5" id="noiDungInput"
                      maxlength="500" placeholder="Viết cảm nhận của bạn về sản phẩm (5-500 ký tự)..." required></textarea>
            <div style="text-align: right; margin: 5px 20px; color: #666; font-size: 13px;">
                <span id="charCount">0</span>/500 ký tự
            </div>
            <span id="loginWarning" style="color:red; font-size:16px; display:none; padding: 25px; margin-bottom: 20px">Bạn chưa đăng nhập</span>

            <div style="display: flex; justify-content: space-between; width: 97%; margin-left: 20px">
                <div class="rating-stars" id="starRating">
                    <span data-value="1">★</span>
                    <span data-value="2">★</span>
                    <span data-value="3">★</span>
                    <span data-value="4">★</span>
                    <span data-value="5">★</span>
                </div>


                <button type="submit" class="review-submit">Gửi đánh giá</button>
            </div>
        </form>

        <c:if test="${not empty message}">
            <script>
                alert("${message}");
            </script>
        </c:if>
        <div class="DanhGia">
            <c:forEach items="${lstDanhGia}" var="c">
                <div style="margin-left: 20px; margin-bottom: 15px">

                    <div style="display: flex; align-items: center; gap: 10px">
                        <strong>${c.khachHang.tenKhachHang}</strong>
                        <span>
                <fmt:formatDate value="${c.ngayTao}" pattern="dd-MM-yyyy"/>
            </span>

                        <c:if test="${loggedInCustomerId == c.khachHang.id}">
                            <span class="my-review-badge">Đánh giá của bạn</span>
                            <i class="fa-solid fa-pen-to-square edit-icon"
                               onclick="editReview(this)"
                               data-noidung="${fn:escapeXml(c.noiDung)}"
                               data-sosao="${c.soSao}"
                               title="Sửa đánh giá"></i>
                        </c:if>
                    </div>

                    <p class="review-text">${c.noiDung}</p>

                    <div class="rating-stars">
                        <c:forEach begin="1" end="5" var="i">
                            <span style="color: ${i <= c.soSao ? 'gold' : 'lightgray'}">★</span>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
<%--<div style="display: flex">--%>
<%--    <c:forEach var="spct" items="${danhSachSanPhamChiTiet}">--%>
<%--        <div class="product-card">--%>
<%--            <img src="${spct.sanPham.anh}" alt="${spct.sanPham.id}">--%>
<%--            <h3>${spct.sanPham.ten}</h3>--%>
<%--            <p>Kích cỡ: ${spct.kichCo.ten_kich_co}</p>--%>
<%--            <p>Số lượng còn lại: ${spct.so_luong_ton}</p>--%>
<%--            <p>Giá:--%>
<%--                    &lt;%&ndash;                            ${spct.gia_ban}&ndash;%&gt;--%>
<%--                <fmt:formatNumber value="${spct.gia_ban}" type="number" groupingUsed="true" /> Đ--%>
<%--            </p>--%>
<%--            <p>Màu sắc: ${spct.mauSac.ten_mau_sac}</p>--%>
<%--                &lt;%&ndash;                <p>Thương hiệu: ${spct.thuongHieu.ten_thuong_hieu}</p>&ndash;%&gt;--%>
<%--            <div class="product-buttons">--%>
<%--                <td>--%>
<%--                    <form action="/trang-chu/thanh-toan-mua-ngay" method="GET">--%>
<%--                        <input type="text" name="idSanPhamChiTiet" value="${spct.id_san_pham_ct}"/>--%>
<%--                        <button type="submit"--%>
<%--                                style="<c:if test='${spct.so_luong_ton <= 0}'>opacity: 0.5; pointer-events: none; cursor: not-allowed;</c:if>">--%>
<%--                            Mua ngay--%>
<%--                        </button>--%>
<%--                    </form>--%>
<%--                    <form action="/trang-chu/gio-hang/add" method="POST">--%>
<%--                        <input type="text" name="idSanPhamChiTiet" value="${spct.id_san_pham_ct}"/>--%>
<%--                        <input type="text" name="idSanPham" value="${spct.sanPham.id}"/>--%>
<%--                        <button class="btn btn-primary" type="submit"--%>
<%--                                style="<c:if test='${spct.so_luong_ton <= 0}'>opacity: 0.5; pointer-events: none; cursor: not-allowed;</c:if>">--%>
<%--                            Thêm vào giỏ hàng--%>
<%--                        </button>--%>
<%--                    </form>--%>
<%--                </td>--%>
<%--            </div>--%>
<%--            <br>--%>
<%--        </div>--%>
<%--    </c:forEach>--%>
<%--</div>--%>
<div class="suggested-products">
    <h3 class="suggested-title">Có thể bạn cũng thích</h3>
    <div class="suggested-grid">
        <c:forEach var="sp" items="${sanPham}" begin="0" end="4">
            <c:if test="${sp.id != danhSachSanPhamChiTiet[0].sanPham.id}">
                <div class="suggested-item" onclick="location.href='/trang-chu/san-pham-chi-tiet?idSanPham=${sp.id}'">
                    <div class="suggested-image">
                        <img src="${sp.anh}" alt="${sp.ten}">
                    </div>
                    <div class="suggested-info">
                        <h5>${sp.ten}</h5>
                        <p>${sp.loai}</p>
                    </div>
                </div>
            </c:if>
        </c:forEach>
    </div>
</div>
<div id="editModal" class="modal-overlay">
    <div class="modal-box">
        <h3>Sửa đánh giá</h3>

        <textarea id="editNoiDung" rows="4" minlength="5" maxlength="500"
                  placeholder="Nhập nội dung đánh giá (5-500 ký tự)..."></textarea>
        <div style="text-align: right; margin: 5px 0; color: #666; font-size: 13px;">
            <span id="editCharCount">0</span>/500 ký tự
        </div>
        <input type="hidden" id="editSoSao">

        <div class="rating-stars edit-stars">
            <span data-value="1">★</span>
            <span data-value="2">★</span>
            <span data-value="3">★</span>
            <span data-value="4">★</span>
            <span data-value="5">★</span>
        </div>

        <div class="modal-actions">
            <button class="btn-cancel" onclick="closeEditModal()">Hủy</button>
            <button class="btn-confirm" onclick="submitEdit()">Cập nhật</button>
        </div>
    </div>
</div>
<script>
    // ✅ Lấy các elements
    const noiDungInput = document.getElementById("noiDungInput");
    const charCount = document.getElementById("charCount");
    const editModal = document.getElementById("editModal");
    const editNoiDung = document.getElementById("editNoiDung");
    const editCharCount = document.getElementById("editCharCount");
    const editSoSao = document.getElementById("editSoSao");

    // ✅ Đếm ký tự cho form chính
    if (noiDungInput && charCount) {
        // Đếm ngay khi load trang (nếu có giá trị sẵn)
        charCount.textContent = noiDungInput.value.length;

        noiDungInput.addEventListener("input", function() {
            const length = this.value.length;
            charCount.textContent = length;

            if (length > 500) {
                charCount.style.color = "red";
            } else if (length < 5) {
                charCount.style.color = "orange";
            } else {
                charCount.style.color = "#666";
            }
        });
    }

    // ✅ Đếm ký tự cho modal edit
    if (editNoiDung && editCharCount) {
        editNoiDung.addEventListener("input", function() {
            const length = this.value.length;
            editCharCount.textContent = length;

            if (length > 500) {
                editCharCount.style.color = "red";
            } else if (length < 5) {
                editCharCount.style.color = "orange";
            } else {
                editCharCount.style.color = "#666";
            }
        });
    }

    // ✅ Validate trước khi submit form chính
    function validateReview() {
        const noiDung = noiDungInput.value.trim();

        if (noiDung.length < 5) {
            alert("Nội dung đánh giá phải có ít nhất 5 ký tự!");
            return false;
        }

        if (noiDung.length > 500) {
            alert("Nội dung đánh giá không được vượt quá 500 ký tự!");
            return false;
        }

        return true;
    }

    // ✅ Mở modal edit
    function editReview(el) {
        editNoiDung.value = el.dataset.noidung;
        editSoSao.value = el.dataset.sosao;

        // Cập nhật số ký tự ngay khi mở modal
        editCharCount.textContent = editNoiDung.value.length;

        // Cập nhật màu sắc
        const length = editNoiDung.value.length;
        if (length > 500) {
            editCharCount.style.color = "red";
        } else if (length < 5) {
            editCharCount.style.color = "orange";
        } else {
            editCharCount.style.color = "#666";
        }

        highlightStars(el.dataset.sosao);
        editModal.style.display = "flex";
    }

    // ✅ Đóng modal
    function closeEditModal() {
        editModal.style.display = "none";
    }

    // ✅ Submit edit với validation
    function submitEdit() {
        const noiDung = editNoiDung.value.trim();
        const soSao = editSoSao.value;

        if (noiDung.length < 5) {
            alert("Nội dung đánh giá phải có ít nhất 5 ký tự!");
            return;
        }

        if (noiDung.length > 500) {
            alert("Nội dung đánh giá không được vượt quá 500 ký tự!");
            return;
        }

        // Gán giá trị vào form chính
        noiDungInput.value = noiDung;
        document.getElementById("soSaoInput").value = soSao;

        // Đóng modal và submit
        editModal.style.display = "none";
        document.querySelector("#reviewForm").submit();
    }

    // ⭐ Chọn sao trong modal
    document.querySelectorAll(".edit-stars span").forEach(star => {
        star.onclick = () => {
            const value = star.dataset.value;
            editSoSao.value = value;
            highlightStars(value);
        };
    });

    // ⭐ Highlight stars
    function highlightStars(value) {
        document.querySelectorAll(".edit-stars span").forEach(s => {
            s.style.color = s.dataset.value <= value ? "gold" : "#ccc";
        });
    }

    // ⭐ Chọn sao trong form chính
    document.querySelectorAll("#starRating span").forEach(star => {
        star.onclick = () => {
            const value = star.dataset.value;
            document.getElementById("soSaoInput").value = value;

            // Highlight sao đã chọn
            document.querySelectorAll("#starRating span").forEach(s => {
                s.style.color = s.dataset.value <= value ? "gold" : "#ccc";
            });
        };
    });

    // Đóng modal khi click bên ngoài
    if (editModal) {
        editModal.onclick = (e) => {
            if (e.target === editModal) {
                closeEditModal();
            }
        };
    }
    function toggleDropdown() {
        const profileDropdown = document.getElementById('profile-dropdown');
        if(profileDropdown.style.display === 'block') {
            profileDropdown.style.display = 'none';
        } else {
            profileDropdown.style.display = 'block';
        }
    }

    // Ẩn dropdown khi click ra ngoài
    window.addEventListener('click', function(event) {
        const profileDropdown = document.getElementById('profile-dropdown');
        const userIcon = document.querySelector('.fa-user');
        if (!userIcon.contains(event.target) && !profileDropdown.contains(event.target)) {
            profileDropdown.style.display = 'none';
        }
    });


    document.addEventListener("DOMContentLoaded", function () {

        // --- Lấy dữ liệu sản phẩm chi tiết từ server ---
        const sanPhamChiTietData = [
            <c:forEach var="spct" items="${danhSachSanPhamChiTiet}" varStatus="loop">
            {
                idKichCo: ${spct.kichCo.id_kich_co},
                idMauSac: ${spct.mauSac.id_mau_sac},
                idSPCT: ${spct.id_san_pham_ct}
            }<c:if test="${!loop.last}">,</c:if>
            </c:forEach>
        ];

        // --- Lấy các element ---
        const sizeButtons = document.querySelectorAll('.btn-kich-co');
        const mauContainers = document.querySelectorAll('.mau-sac-list');
        const mauButtons = document.querySelectorAll('.btn-mau');

        const buyNowBtn = document.querySelector('.buy-now-btn');
        const addCartBtn = document.querySelector('.add-cart-btn');

        const buyNowForm = document.querySelector('form[action="/trang-chu/thanh-toan-mua-ngay"]');
        const addCartForm = document.querySelector('form[action="/trang-chu/gio-hang/add"]');

        const inputBuyNow = buyNowForm.querySelector('input[name="idSanPhamChiTiet"]');
        const inputAddCart = addCartForm.querySelector('input[name="idSanPhamChiTiet"]');

        // --- State hiện tại ---
        let selectedSize = null;
        let selectedMau = null;

        // --- Hàm cập nhật nút ---
        function updateButtons() {
            const enabled = selectedSize && selectedMau;

            buyNowBtn.disabled = !enabled;
            addCartBtn.disabled = !enabled;

            buyNowBtn.style.opacity = enabled ? 1 : 0.5;
            addCartBtn.style.opacity = enabled ? 1 : 0.5;

            if(enabled) {
                const spct = sanPhamChiTietData.find(sp => sp.idKichCo === selectedSize && sp.idMauSac === selectedMau);
                if(spct) {
                    inputBuyNow.value = spct.idSPCT;
                    inputAddCart.value = spct.idSPCT;
                }
            } else {
                inputBuyNow.value = "";
                inputAddCart.value = "";
            }
        }

        // --- Chọn size ---
        sizeButtons.forEach(btn => {
            btn.addEventListener('click', function() {
                if(this.classList.contains('disabled')) return;

                selectedSize = parseInt(this.dataset.id);

                // Hiển thị màu tương ứng
                mauContainers.forEach(container => {
                    container.style.display = (container.dataset.sizeId == selectedSize) ? 'block' : 'none';
                });

                // Reset chọn màu
                selectedMau = null;
                mauButtons.forEach(m => m.classList.remove('selected'));

                // Highlight nút size
                sizeButtons.forEach(b => b.classList.remove('selected'));
                this.classList.add('selected');

                updateButtons();
            });
        });

        // --- Chọn màu ---
        mauButtons.forEach(btn => {
            btn.addEventListener('click', function() {
                selectedMau = parseInt(this.dataset.id);

                // Highlight nút màu
                mauButtons.forEach(m => m.classList.remove('selected'));
                this.classList.add('selected');

                updateButtons();
            });
        });

        // --- Ban đầu disable nút ---
        updateButtons();

        // --- Modal hướng dẫn size ---
        window.openSizeGuide = function() {
            document.getElementById("sizeModal").style.display = "flex";
        };
        window.closeSizeGuide = function() {
            document.getElementById("sizeModal").style.display = "none";
        };

        // --- Alert thêm giỏ hàng ---
        document.querySelectorAll('form[action="/trang-chu/gio-hang/add"]').forEach(form => {
            form.addEventListener('submit', () => {
                alert("Sản phẩm đã được thêm vào giỏ hàng thành công!");
            });
        });



    });

    const stars = document.querySelectorAll("#starRating span");
    const soSaoInput = document.getElementById("soSaoInput");

    stars.forEach(star => {
        star.addEventListener("click", function () {
            const rating = this.getAttribute("data-value");
            soSaoInput.value = rating; // gán vào input ẩn

            // Reset màu tất cả sao
            stars.forEach(s => s.style.color = "#ccc");

            // Tô màu sao theo số đã chọn
            for (let i = 0; i < rating; i++) {
                stars[i].style.color = "#f5c518";
            }
        });
    });


</script>

<script>
    document.addEventListener("DOMContentLoaded", function () {

        /* =======================
            DATA TỪ SERVER
        ======================= */
        const sanPhamChiTietData = [
            <c:forEach var="spct" items="${danhSachSanPhamChiTiet}" varStatus="loop">
            {
                idKichCo: ${spct.kichCo.id_kich_co},
                idMauSac: ${spct.mauSac.id_mau_sac},
                idSPCT: ${spct.id_san_pham_ct},
                soLuongTon: ${spct.so_luong_ton}
            }<c:if test="${!loop.last}">,</c:if>
            </c:forEach>
        ];

        /* =======================
            ELEMENT
        ======================= */
        const sizeButtons = document.querySelectorAll('.btn-kich-co');
        const mauContainers = document.querySelectorAll('.mau-sac-list');
        const mauButtons = document.querySelectorAll('.btn-mau');

        const buyNowBtn = document.querySelector('.buy-now-btn');
        const addCartBtn = document.querySelector('.add-cart-btn');

        const buyNowForm = document.querySelector('form[action="/trang-chu/thanh-toan-mua-ngay"]');
        const addCartForm = document.querySelector('form[action="/trang-chu/gio-hang/add"]');

        const inputBuyNow = buyNowForm.querySelector('input[name="idSanPhamChiTiet"]');
        const inputAddCart = addCartForm.querySelector('input[name="idSanPhamChiTiet"]');

        /* =======================
            STATE
        ======================= */
        let selectedSize = null;
        let selectedMau = null;

        /* =======================
            UTILS
        ======================= */
        function sizeHasStock(sizeId) {
            return sanPhamChiTietData.some(sp =>
                sp.idKichCo === sizeId && sp.soLuongTon > 0
            );
        }

        function mauHasStock(sizeId, mauId) {
            return sanPhamChiTietData.some(sp =>
                sp.idKichCo === sizeId &&
                sp.idMauSac === mauId &&
                sp.soLuongTon > 0
            );
        }

        /* =======================
            FILTER SIZE
        ======================= */
        function filterSizeButtons() {
            sizeButtons.forEach(btn => {
                const sizeId = parseInt(btn.dataset.id);

                if (!sizeHasStock(sizeId)) {
                    btn.style.display = "none";
                    btn.disabled = true;
                    btn.classList.add("out-of-stock");
                } else {
                    btn.style.display = "inline-block";
                    btn.disabled = false;
                    btn.classList.remove("out-of-stock");
                }
            });
        }

        /* =======================
            UPDATE MAU
        ======================= */
        function updateMauButtons() {
            if (!selectedSize) return;

            const currentContainer = document.querySelector(
                `.mau-sac-list[data-size-id="${selectedSize}"]`
            );

            if (!currentContainer) return;

            currentContainer.querySelectorAll('.btn-mau').forEach(btn => {
                const mauId = parseInt(btn.dataset.id);

                if (!mauHasStock(selectedSize, mauId)) {
                    btn.style.display = "none";
                    btn.disabled = true;
                    btn.classList.add("out-of-stock");

                    if (selectedMau === mauId) {
                        selectedMau = null;
                        btn.classList.remove("selected");
                    }
                } else {
                    btn.style.display = "inline-block";
                    btn.disabled = false;
                    btn.classList.remove("out-of-stock");
                }
            });
        }

        /* =======================
            UPDATE BUY BUTTON
        ======================= */
        function updateBuyButtons() {
            if (!selectedSize || !selectedMau) {
                buyNowBtn.disabled = true;
                addCartBtn.disabled = true;
                inputBuyNow.value = "";
                inputAddCart.value = "";
                return;
            }

            const spct = sanPhamChiTietData.find(sp =>
                sp.idKichCo === selectedSize &&
                sp.idMauSac === selectedMau &&
                sp.soLuongTon > 0
            );

            if (spct) {
                buyNowBtn.disabled = false;
                addCartBtn.disabled = false;
                inputBuyNow.value = spct.idSPCT;
                inputAddCart.value = spct.idSPCT;
            } else {
                buyNowBtn.disabled = true;
                addCartBtn.disabled = true;
                inputBuyNow.value = "";
                inputAddCart.value = "";
            }
        }

        /* =======================
            SIZE CLICK
        ======================= */
        sizeButtons.forEach(btn => {
            btn.addEventListener("click", function () {
                if (this.disabled) return;

                selectedSize = parseInt(this.dataset.id);
                selectedMau = null;

                sizeButtons.forEach(b => b.classList.remove("selected"));
                this.classList.add("selected");

                mauContainers.forEach(c => {
                    c.style.display =
                        parseInt(c.dataset.sizeId) === selectedSize ? "block" : "none";
                });

                mauButtons.forEach(m => {
                    m.classList.remove("selected");
                    m.style.display = "inline-block";
                });

                updateMauButtons();
                updateBuyButtons();
            });
        });

        /* =======================
            MAU CLICK
        ======================= */
        mauButtons.forEach(btn => {
            btn.addEventListener("click", function () {
                if (this.disabled || this.style.display === "none") return;

                selectedMau = parseInt(this.dataset.id);

                const container = this.closest('.mau-sac-list');
                container.querySelectorAll('.btn-mau').forEach(b => b.classList.remove("selected"));
                this.classList.add("selected");

                updateBuyButtons();
            });
        });

        /* =======================
            INIT
        ======================= */
        mauContainers.forEach(c => c.style.display = "none");
        filterSizeButtons();
        updateBuyButtons();

        /* =======================
            ALERT FORM
        ======================= */
        addCartForm.addEventListener("submit", e => {
            if (!inputAddCart.value) {
                e.preventDefault();
                alert("Vui lòng chọn kích cỡ và màu sắc!");
            }
        });

        buyNowForm.addEventListener("submit", e => {
            if (!inputBuyNow.value) {
                e.preventDefault();
                alert("Vui lòng chọn kích cỡ và màu sắc!");
            }
        });
    });

</script>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<c:if test="${not empty success}">
    <div id="toast" class="toast toast-success">
        <span class="toast-icon">✔</span>
        <span class="toast-text">${success}</span>
    </div>
</c:if>

<c:if test="${not empty error}">
    <div id="toast" class="toast toast-error">
        <span class="toast-icon">✖</span>
        <span class="toast-text">${error}</span>
    </div>
</c:if>

</body>
</html>
