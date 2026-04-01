<%@page language="java" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mua Ngay - OMEN SHOP</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #e74c3c;
            --accent-color: #3498db;
            --text-color: #333;
            --light-gray: #f8f9fa;
            --border-color: #e0e0e0;
            --shadow: 0 4px 12px rgba(0,0,0,0.1);
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: var(--light-gray);
            color: var(--text-color);
            line-height: 1.6;
        }

        /* Header Styles */
        .discount-banner-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 35px;
            background: linear-gradient(135deg, #ffffff, #f8f9fa);
            overflow: hidden;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .discount-banner {
            width: 100%;
            position: absolute;
            white-space: nowrap;
            font-size: 14px;
            font-weight: 600;
            color: black;
            padding: 8px 0;
            animation: slide 25s linear infinite;
            text-align: center;
        }

        @keyframes slide {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }

        /* Navbar Styles */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #000000;
            padding: 12px 5%;
            color: white;
            position: sticky;
            top: 35px;
            z-index: 999;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
        }

        .navbar-left {
            display: flex;
            align-items: center;
            gap: 40px;
        }

        .navbar-left img {
            height: 45px;
            transition: var(--transition);
        }

        .navbar-left img:hover {
            transform: scale(1.05);
        }

        .category-wrapper {
            position: relative;
        }

        .category-title {
            font-family: 'Arial Black', Arial, sans-serif;
            font-size: 24px;
            margin: 0;
            cursor: pointer;
            transition: var(--transition);
            padding: 8px 16px;
            border-radius: 6px;
        }

        .category-title:hover {
            background: rgba(255,255,255,0.1);
        }

        .dropdown-box {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            background: white;
            border: 1px solid var(--border-color);
            padding: 15px;
            width: 200px;
            border-radius: 8px;
            box-shadow: var(--shadow);
            z-index: 1000;
            animation: fadeIn 0.2s ease;
        }

        .category-wrapper:hover .dropdown-box {
            display: block;
        }

        .dropdown-box ul {
            list-style: none;
        }

        .dropdown-box li {
            padding: 10px;
            cursor: pointer;
            border-radius: 4px;
            font-size: 14px;
            transition: var(--transition);
            color: var(--text-color);
        }

        .dropdown-box li:hover {
            background: var(--light-gray);
            color: var(--secondary-color);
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
            border-radius: 5px;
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
            transition: background-color 0.3s, transform 0.2s;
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

        .navbar-right p {
            margin: 0;
            font-size: 14px;
        }

        .navbar-right a {
            color: white;
            font-size: 18px;
            padding: 8px;
            border-radius: 50%;
            transition: var(--transition);
        }

        .navbar-right a:hover {
            background: rgba(255,255,255,0.2);
            transform: scale(1.1);
        }

        .dropdown-menu {
            display: none;
            position: absolute;
            top: 100%;
            right: 0;
            background: white;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            padding: 10px;
            box-shadow: var(--shadow);
            z-index: 1000;
            min-width: 150px;
        }

        .dropdown-menu button {
            background: black;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            text-align: left;
            margin-bottom: 5px;
            transition: var(--transition);
        }

        .dropdown-menu button:hover {
            background: var(--secondary-color);
        }

        .mua-ngay-container {
            max-width: 1200px;
            margin: 100px auto 40px;
            padding: 0 20px;
        }

        .mua-ngay-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--primary-color);
            font-weight: 700;
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .mua-ngay-subtitle {
            text-align: center;
            font-size: 1.1rem;
            margin-bottom: 40px;
            color: #666;
        }

        .main-content-wrapper {
            display: flex;
            gap: 30px;
            margin-top: 30px;
        }

        .left-filter-panel {
            flex: 0 0 280px;
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: var(--shadow);
            height: fit-content;
            position: sticky;
            top: 150px;
            max-height: calc(100vh - 200px);
            overflow-y: auto;
            scrollbar-width: thin;
            scrollbar-color: var(--primary-color) var(--light-gray);
            display: flex;
            flex-direction: column;
        }

        .left-filter-panel::-webkit-scrollbar {
            width: 6px;
        }

        .left-filter-panel::-webkit-scrollbar-track {
            background: var(--light-gray);
            border-radius: 3px;
        }

        .left-filter-panel::-webkit-scrollbar-thumb {
            background: var(--primary-color);
            border-radius: 3px;
        }

        .filter-category {
            margin-bottom: 30px;
            position: relative;
        }

        .filter-category:last-child {
            margin-bottom: 25px;
        }

        .filter-category h4 {
            font-size: 1.1rem;
            margin-bottom: 15px;
            color: var(--primary-color);
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: space-between;
            cursor: pointer;
            padding: 8px 0;
            transition: var(--transition);
        }

        .filter-category h4:hover {
            color: var(--secondary-color);
        }

        .filter-category h4 .toggle-icon {
            font-size: 0.9rem;
            transition: var(--transition);
        }

        .filter-category h4.active .toggle-icon {
            transform: rotate(180deg);
        }

        .filter-list {
            list-style: none;
            max-height: 300px;
            overflow-y: auto;
            padding-right: 5px;
            scrollbar-width: thin;
            scrollbar-color: var(--border-color) transparent;
        }

        .filter-list::-webkit-scrollbar {
            width: 4px;
        }

        .filter-list::-webkit-scrollbar-track {
            background: transparent;
        }

        .filter-list::-webkit-scrollbar-thumb {
            background: var(--border-color);
            border-radius: 2px;
        }

        .filter-item {
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            cursor: pointer;
            padding: 10px 12px;
            border-radius: 8px;
            transition: var(--transition);
            border: 1px solid transparent;
        }

        .filter-item:hover {
            background: var(--light-gray);
            border-color: var(--border-color);
        }

        .filter-item.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .filter-item label {
            cursor: pointer;
            flex-grow: 1;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter-item .checkmark {
            width: 16px;
            height: 16px;
            border: 2px solid var(--border-color);
            border-radius: 3px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }

        .filter-item.active .checkmark {
            background: white;
            border-color: white;
        }

        .filter-item.active .checkmark:after {
            content: '✓';
            color: var(--primary-color);
            font-size: 10px;
            font-weight: bold;
        }


        .pagination a,
        .pagination span {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 36px;
            height: 36px;
            padding: 0 12px;
            border-radius: 6px;
            font-size: 0.95rem;
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
        }

        .pagination a {
            color: var(--text-color);
            background: white;
            border: 1px solid var(--border-color);
        }

        .pagination a:hover {
            background: var(--light-gray);
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .pagination .active {
            background: var(--primary-color);
            color: white;
            border: 1px solid var(--primary-color);
        }

        .pagination .disabled {
            color: #ccc;
            cursor: not-allowed;
            border: 1px solid var(--border-color);
        }


        .right-products-grid {
            flex: 1;
            min-width: 0;
        }
        .product-pagination {
            margin-top: 40px;
            padding: 20px;
            background: white;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }


        .pagination-info strong {
            color: var(--primary-color);
        }

        .pagination-controls {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .page-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 40px;
            height: 40px;
            padding: 0 15px;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
            color: var(--text-color);
            background: white;
            border: 1px solid var(--border-color);
        }

        .page-link:hover {
            background: var(--light-gray);
            border-color: var(--primary-color);
            color: var(--primary-color);
            transform: translateY(-2px);
        }

        .page-link.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .page-link.disabled {
            color: #ccc;
            cursor: not-allowed;
            border-color: var(--border-color);
            background: var(--light-gray);
        }

        .page-link.disabled:hover {
            background: var(--light-gray);
            border-color: var(--border-color);
            color: #ccc;
            transform: none;
        }

        .products-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
            background: white;
            padding: 15px 20px;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }


        .product-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-bottom: 50px;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: var(--transition);
            cursor: pointer;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }

        .product-card img {
            width: 100%;
            height: 300px;
            object-fit: cover;
            transition: var(--transition);
        }

        .product-card:hover img {
            transform: scale(1.05);
        }

        .product-card-content {
            padding: 20px;
        }

        .product-card h5 {
            font-size: 1.1rem;
            margin-bottom: 8px;
            color: var(--primary-color);
            font-weight: 600;
            line-height: 1.4;
            height: 3em;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-brand {
            color: var(--secondary-color);
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .product-category {
            color: #888;
            font-size: 0.85rem;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 500;
        }

        .view-detail-btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: var(--primary-color);
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
            font-size: 0.95rem;
        }

        .view-detail-btn:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
        }

        .no-products {
            text-align: center;
            padding: 60px 20px;
            color: #666;
            grid-column: 1 / -1;
            background: white;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }

        .no-products i {
            font-size: 3rem;
            margin-bottom: 20px;
            color: #ddd;
        }

        .no-products p {
            font-size: 1.1rem;
            margin-bottom: 20px;
        }

        .reset-filters-btn {
            padding: 10px 20px;
            background: var(--accent-color);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: var(--transition);
        }

        .reset-filters-btn:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }

        .back-to-home {
            text-align: center;
            margin: 50px 0 30px;
        }

        .back-to-home a {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 14px 28px;
            background: var(--accent-color);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            transition: var(--transition);
        }

        .back-to-home a:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: var(--shadow);
        }

        /* Footer Styles */
        .site-footer {
            background-color: black;
            color: white;
            padding: 50px 0 20px;
            margin-top: 50px;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
        }

        .footer-info img {
            height: 40px;
            margin-bottom: 15px;
        }

        .footer-info h4,
        .footer-links h5,
        .footer-support h5,
        .footer-social h5 {
            margin-bottom: 15px;
            font-weight: 600;
        }

        .footer-info p {
            font-size: 0.9rem;
            margin-bottom: 8px;
            color: #ccc;
        }

        .site-footer ul {
            list-style: none;
        }

        .site-footer ul li {
            margin-bottom: 8px;
        }

        .site-footer ul li a {
            color: #ccc;
            text-decoration: none;
            transition: var(--transition);
            font-size: 0.9rem;
        }

        .site-footer ul li a:hover {
            color: white;
            padding-left: 5px;
        }

        .footer-copy {
            text-align: center;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid #444;
            color: #999;
            font-size: 0.85rem;
        }


        @media (max-width: 992px) {
            .main-content-wrapper {
                flex-direction: column;
            }

            .left-filter-panel {
                position: static;
                flex: none;
                width: 100%;
                max-height: none;
                margin-bottom: 30px;
            }

            .filter-category h4 {
                cursor: default;
            }

            .product-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .products-header {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                padding: 15px 20px;
            }

            .navbar-left {
                gap: 20px;
            }

            .navbar-center {
                max-width: 100%;
            }

            .search-bar input {
                width: 100%;
            }

            .mua-ngay-container {
                margin-top: 120px;
                padding: 0 15px;
            }

            .mua-ngay-title {
                font-size: 2rem;
            }

            .product-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 20px;
            }
        }

        @media (max-width: 480px) {
            .product-grid {
                grid-template-columns: 1fr;
            }

            .mua-ngay-title {
                font-size: 1.8rem;
            }

            .navbar-left {
                flex-direction: column;
                gap: 10px;
            }

            .category-title {
                font-size: 20px;
            }

            .left-filter-panel {
                padding: 20px;
            }

            .product-card img {
                height: 250px;
            }
        }
    </style>
</head>
<body>
<!-- Thanh chạy ngang với mã giảm giá -->
<div class="discount-banner-container">
    <div class="discount-banner">
        FREESHIP NỘI THÀNH HÀ NỘI • ĐỒNG GIÁ VẬN CHUYỂN 30.000VNĐ 34 TỈNH THÀNH • HOTLINE: 1900 8079
    </div>
</div>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">
        <a href="/trang-chu/trang-chu">
            <img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="OMEN SHOP">
        </a>

        <div class="category-wrapper">
            <h3 class="category-title">ÁO NAM</h3>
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
        <form id="searchForm" action="${pageContext.request.contextPath}/trang-chu/mua-ngay" method="get">
            <div style="display: flex">
                <div class="search-bar">
                    <input type="text"
                           id="searchInput"
                           name="search"
                           placeholder="Bạn cần tìm gì?"
                           value="${param.search}">
                    <%-- Giữ lại các tham số lọc --%>
                    <input type="hidden" name="loai" value="${param.loai}">
                    <input type="hidden" name="thuongHieu" value="${param.thuongHieu}">
                    <input type="hidden" name="page" value="1">
                </div>
                <button class="search-button" type="submit">Tìm Kiếm</button>
            </div>
        </form>
    </div>

    <div class="navbar-right">
        <p>Xin chào, ${customerName}</p>
        <a href="<c:choose>
                 <c:when test="${isLoggedIn}">
                     /trang-chu/thong-tin-khach-hang
                 </c:when>
                 <c:otherwise>
                     #
                 </c:otherwise>
             </c:choose>" onclick="<c:if test='${not isLoggedIn}'>toggleDropdown()</c:if>">
            <i class="fas fa-user"></i>
        </a>

        <c:choose>
            <c:when test="${not isLoggedIn}">
                <div id="profile-dropdown" class="dropdown-menu">
                    <button onclick="window.location.href='/dang-nhap/login'">
                        <i class=""></i> Đăng Nhập
                    </button>
                    <button onclick="window.location.href='/dang-nhap/logout'">
                        <i class=""></i> Đăng Xuất
                    </button>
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
                <a href="/trang-chu/gio-hang" title="Giỏ hàng">
                    <i class="fas fa-shopping-cart"></i>
                </a>
                <a href="/dang-nhap/logout" title="Đăng xuất" style="font-size: 14px; padding: 8px 12px; text-decoration: none;">
                    Đăng Xuất
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Main Content -->
<div class="mua-ngay-container">
    <h1 class="mua-ngay-title">CHỌN SẢN PHẨM ĐỂ MUA NGAY</h1>
    <p class="mua-ngay-subtitle">Khám phá bộ sưu tập thời trang nam mới nhất với chất lượng tốt nhất</p>

    <div class="main-content-wrapper">
        <div class="left-filter-panel">
            <!-- Danh mục -->
            <div class="filter-category">
                <h4 id="category-toggle" class="active">
                    Chọn loại áo
                    <span class="toggle-icon"><i class="fas fa-chevron-up"></i></span>
                </h4>
                <ul class="filter-list" id="category-list">
                    <li class="filter-item ${empty param.loai or param.loai eq 'all' ? 'active' : ''}"
                        data-filter="all"
                        onclick="filterProducts('all')">
                        <label>
                            <span class="checkmark"></span>
                            Tất cả
                        </label>
                    </li>
                    <c:forEach var="item" items="${loai}">
                        <li class="filter-item ${param.loai eq item ? 'active' : ''}"
                            data-filter="${item}"
                            onclick="filterProducts('${item}')">
                            <label>
                                <span class="checkmark"></span>
                                    ${item}
                            </label>
                        </li>
                    </c:forEach>
                </ul>
            </div>

            <!-- Thương hiệu -->
            <c:if test="${not empty thuongHieu}">
                <div class="filter-category">
                    <h4 id="brand-toggle" class="active">
                        Chọn thương hiệu
                        <span class="toggle-icon"><i class="fas fa-chevron-up"></i></span>
                    </h4>
                    <ul class="filter-list" id="brand-list">
                        <li class="filter-item brand-item ${empty param.thuongHieu or param.thuongHieu eq 'all' ? 'active' : ''}"
                            data-brand="all"
                            onclick="filterByBrand('all')">
                            <label>
                                <span class="checkmark"></span>
                                Tất cả thương hiệu
                            </label>
                        </li>
                        <c:forEach var="brand" items="${thuongHieu}">
                            <li class="filter-item brand-item ${param.thuongHieu eq brand.ten_thuong_hieu ? 'active' : ''}"
                                data-brand="${brand.ten_thuong_hieu}"
                                onclick="filterByBrand('${brand.ten_thuong_hieu}')">
                                <label>
                                    <span class="checkmark"></span>
                                        ${brand.ten_thuong_hieu}
                                </label>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </c:if>

            <c:if test="${not empty param.search or (not empty param.loai and param.loai ne 'all') or (not empty param.thuongHieu and param.thuongHieu ne 'all')}">
                <button class="reset-filters-btn" onclick="resetFilters()" style="margin-top: 20px; width: 100%;">
                    <i class="fas fa-redo-alt"></i> Xóa bộ lọc
                </button>
            </c:if>
        </div>

        <div class="right-products-grid">
            <div class="products-header">
            </div>
            <c:choose>
                <c:when test="${not empty sanPham}">
                    <div class="product-grid" id="product-grid">
                        <c:forEach var="sp" items="${sanPham}">
                            <div class="product-card">
                                <img src="${sp.anh}" alt="${sp.ten}"
                                     onerror="this.src='https://via.placeholder.com/300x400/2c3e50/ffffff?text=OMEN+SHOP'">
                                <div class="product-card-content">
                                    <h5>${sp.ten}</h5>
                                    <c:if test="${sp.thuongHieu != null and not empty sp.thuongHieu.ten_thuong_hieu}">
                                        <div class="product-brand">${sp.thuongHieu.ten_thuong_hieu}</div>
                                    </c:if>
                                    <c:if test="${sp.thuongHieu == null or empty sp.thuongHieu.ten_thuong_hieu}">
                                        <p class="product-category">${sp.loai}</p>
                                    </c:if>
                                    <button class="view-detail-btn"
                                            onclick="event.stopPropagation(); location.href='${pageContext.request.contextPath}/trang-chu/san-pham-chi-tiet?idSanPham=${sp.id}'">
                                        Xem chi tiết
                                    </button>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-products">
                        <i class="fas fa-box-open"></i>
                        <c:choose>
                            <c:when test="${not empty param.search}">
                                <p>Không tìm thấy sản phẩm nào với từ khóa "<strong>${param.search}</strong>"</p>
                            </c:when>
                            <c:when test="${not empty param.loai and param.loai ne 'all'}">
                                <p>Không có sản phẩm nào thuộc loại "<strong>${param.loai}</strong>"</p>
                            </c:when>
                            <c:when test="${not empty param.thuongHieu and param.thuongHieu ne 'all'}">
                                <p>Không có sản phẩm nào thuộc thương hiệu "<strong>${param.thuongHieu}</strong>"</p>
                            </c:when>
                            <c:otherwise>
                                <p>Hiện không có sản phẩm nào phù hợp</p>
                            </c:otherwise>
                        </c:choose>
                        <button class="reset-filters-btn" onclick="resetFilters()">
                            Hiển thị tất cả sản phẩm
                        </button>
                    </div>
                </c:otherwise>
            </c:choose>

            <%-- Phân trang --%>
            <c:if test="${totalPages > 1}">
                <div class="product-pagination">
                    <div class="pagination-controls">
                        <c:url var="baseUrl" value="/trang-chu/mua-ngay">
                            <c:if test="${not empty param.search}">
                                <c:param name="search" value="${param.search}"/>
                            </c:if>
                            <c:if test="${not empty param.loai and param.loai ne 'all'}">
                                <c:param name="loai" value="${param.loai}"/>
                            </c:if>
                            <c:if test="${not empty param.thuongHieu and param.thuongHieu ne 'all'}">
                                <c:param name="thuongHieu" value="${param.thuongHieu}"/>
                            </c:if>
                            <c:if test="${not empty param.pageSize}">
                                <c:param name="size" value="${param.pageSize}"/>
                            </c:if>
                        </c:url>

                        <c:choose>
                            <c:when test="${currentPage == 1}">
                                <span class="page-link disabled">« Trước</span>
                            </c:when>
                            <c:otherwise>
                                <a href="${baseUrl}?page=${currentPage - 1}" class="page-link">« Trước</a>
                            </c:otherwise>
                        </c:choose>

                            <%-- Các trang --%>
                        <c:forEach begin="1" end="${totalPages}" var="pageNum">
                            <c:choose>
                                <c:when test="${pageNum == currentPage}">
                                    <span class="page-link active">${pageNum}</span>
                                </c:when>
                                <c:otherwise>

                                    <a href="${baseUrl}?page=${pageNum}" class="page-link">${pageNum}</a>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>

                        <c:choose>
                            <c:when test="${currentPage == totalPages}">
                                <span class="page-link disabled">Tiếp »</span>
                            </c:when>
                            <c:otherwise>

                                <a href="${baseUrl}?page=${currentPage + 1}" class="page-link">Tiếp »</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

    <div class="back-to-home">
        <a href="/trang-chu/trang-chu">
            <i class="fas fa-arrow-left"></i> Quay lại trang chủ
        </a>
    </div>
</div>

<!-- Footer -->
<footer class="site-footer">
    <div class="footer-container">
        <div class="footer-info">
            <img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="OMEN SHOP">
            <h4>CÔNG TY CỔ PHẦN THỜI TRANG KOWIL VIỆT NAM</h4>
            <p>Hotline: 1900 8079</p>
            <p>8:30 - 19:00 tất cả các ngày trong tuần</p>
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
            <h5>KẾT NỐI VỚI CHÚNG TÔI</h5>
            <ul>
                <li><a href="#"><i class="fab fa-facebook"></i> Facebook</a></li>
                <li><a href="#"><i class="fab fa-instagram"></i> Instagram</a></li>
                <li><a href="#"><i class="fab fa-youtube"></i> YouTube</a></li>
                <li><a href="#"><i class="fab fa-zalo"></i> Zalo</a></li>
            </ul>
        </div>
    </div>

    <div class="footer-copy">
        <p>© 2025 OMEN SHOP - Thương hiệu thời trang nam hàng đầu Việt Nam</p>
    </div>
</footer>

<script>
    function setupFilterToggle() {
        const categoryToggle = document.getElementById('category-toggle');
        const brandToggle = document.getElementById('brand-toggle');
        const categoryList = document.getElementById('category-list');
        const brandList = document.getElementById('brand-list');

        if (categoryToggle) {
            categoryToggle.addEventListener('click', function() {
                this.classList.toggle('active');
                categoryList.style.display = this.classList.contains('active') ? 'block' : 'none';
            });
        }

        if (brandToggle) {
            brandToggle.addEventListener('click', function() {
                this.classList.toggle('active');
                brandList.style.display = this.classList.contains('active') ? 'block' : 'none';
            });
        }
    }

    function filterProducts(category) {
        const baseUrl = "${pageContext.request.contextPath}/trang-chu/mua-ngay";
        let url = baseUrl + "?page=1";

        // Thêm tham số loại
        if (category !== 'all') {
            url += "&loai=" + encodeURIComponent(category);
        }

        // Giữ lại tham số thương hiệu nếu có
        const activeBrand = document.querySelector('.brand-item.active')?.getAttribute('data-brand');
        if (activeBrand && activeBrand !== 'all') {
            url += "&thuongHieu=" + encodeURIComponent(activeBrand);
        }

        // Giữ lại tham số tìm kiếm nếu có
        const searchInput = document.getElementById('searchInput');
        if (searchInput && searchInput.value.trim()) {
            url += "&search=" + encodeURIComponent(searchInput.value.trim());
        }

        window.location.href = url;
    }

    function filterByBrand(brand) {
        const baseUrl = "${pageContext.request.contextPath}/trang-chu/mua-ngay";
        let url = baseUrl + "?page=1";

        // Thêm tham số thương hiệu
        if (brand !== 'all') {
            url += "&thuongHieu=" + encodeURIComponent(brand);
        }

        // Giữ lại tham số loại nếu có
        const activeCategory = document.querySelector('.filter-item[data-filter].active')?.getAttribute('data-filter');
        if (activeCategory && activeCategory !== 'all') {
            url += "&loai=" + encodeURIComponent(activeCategory);
        }

        // Giữ lại tham số tìm kiếm nếu có
        const searchInput = document.getElementById('searchInput');
        if (searchInput && searchInput.value.trim()) {
            url += "&search=" + encodeURIComponent(searchInput.value.trim());
        }

        window.location.href = url;
    }

    function resetFilters() {
        window.location.href = "${pageContext.request.contextPath}/trang-chu/mua-ngay?page=1";
    }

    function toggleDropdown() {
        const dropdown = document.getElementById('profile-dropdown');
        dropdown.style.display = dropdown.style.display === 'block' ? 'none' : 'block';
    }

    // Đóng dropdown khi click ra ngoài
    window.onclick = function(event) {
        if (!event.target.matches('.fa-user')) {
            const dropdown = document.getElementById('profile-dropdown');
            if (dropdown && dropdown.style.display === 'block') {
                dropdown.style.display = 'none';
            }
        }
    }

    document.addEventListener('DOMContentLoaded', function() {
        // Xử lý lỗi ảnh
        const images = document.querySelectorAll('img');
        images.forEach(img => {
            img.addEventListener('error', function() {
                this.src = 'https://via.placeholder.com/300x400/2c3e50/ffffff?text=OMEN+SHOP';
            });
        });

        // Xử lý click vào product card
        const productCards = document.querySelectorAll('.product-card');
        productCards.forEach(card => {
            card.addEventListener('click', function(e) {
                if (!e.target.classList.contains('view-detail-btn') &&
                    !e.target.classList.contains('checkmark') &&
                    !e.target.closest('.checkmark')) {
                    const detailLink = this.querySelector('.view-detail-btn').getAttribute('onclick');
                    const url = detailLink.match(/'([^']+)'/)[1];
                    window.location.href = url;
                }
            });
        });

        // Thiết lập toggle filter
        setupFilterToggle();

        // Cập nhật chiều cao filter panel
        const filterPanel = document.querySelector('.left-filter-panel');
        if (filterPanel) {
            const updateFilterHeight = () => {
                const headerHeight = document.querySelector('.navbar').offsetHeight;
                const bannerHeight = document.querySelector('.discount-banner-container').offsetHeight;
                const viewportHeight = window.innerHeight;
                const topOffset = headerHeight + bannerHeight + 40;
                const maxHeight = viewportHeight - topOffset;

                filterPanel.style.maxHeight = maxHeight + 'px';
                filterPanel.style.top = (headerHeight + bannerHeight + 20) + 'px';
            };

            updateFilterHeight();
            window.addEventListener('resize', updateFilterHeight);
        }

        // Tự động focus vào ô tìm kiếm nếu có từ khóa
        const searchInput = document.getElementById('searchInput');
        if (searchInput && searchInput.value) {
            searchInput.focus();
            searchInput.setSelectionRange(searchInput.value.length, searchInput.value.length);
        }
    });
</script>
</body>
</html>