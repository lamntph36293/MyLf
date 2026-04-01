<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body, html {
            margin: 0;
            padding: 0;
            width: 100%;
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }

        .container {
            max-width: 100%;
            padding: 0;
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        .sidebar {
            width: 280px;
            background-color: #fff;
            color: black;
            display: flex;
            flex-direction: column;
            /*justify-content: space-between;*/
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            position: fixed; /*cố định sidebar*/
            top: 0;
            bottom: 0;
            left: 0;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            padding: 15px 20px;
        }

        .sidebar-header img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            margin-right: 10px;
        }
        .sidebar.collapsed {
            width: 120px;
            transition: width 0.3s ease;
        }

        .sidebar.collapsed .welcome,
        .sidebar.collapsed strong {
            display: none;
        }
        .sidebar.collapsed .menu a .menu-title {
            display: none;
        }
        .sidebar.collapsed img {
            margin: auto;
        }
        .sidebar.collapsed .menu-title {
            display: none;
        }

        .sidebar.collapsed .menu a span {
            display: none;
        }
        .sidebar.collapsed .menu a {
            justify-content: center;
            padding: 12px 0;
        }

        .sidebar.collapsed .menu a i {
            font-size: 24px;
            margin-right: 0;
        }
        .menu .has-submenu a i.toggle-icon {
            margin-left: 10px;
            font-size: 14px;
        }
        .menu .submenu a {
            padding: 10px 20px;
            margin-bottom: 5px;
            border-radius: 4px;
        }

        .menu .submenu a:hover {
            background-color: #f0f8ff;
            color: #004d99;
        }
        /* Khi menu thu gọn */
        .sidebar.collapsed .menu .has-submenu:hover .submenu {
            display: block;
            position: absolute;
            left: 120px;
            top: 50%;
            transform: translateY(-50%);
            background-color: #fff;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 10px;
            z-index: 1000;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .sidebar.collapsed .menu .submenu a {
            padding: 8px 15px;
            font-size: 14px;
        }

        .main-content {
            transition: margin-left 0.3s ease;
        }

        /* Khi menu thu gọn, giảm khoảng cách */
        .sidebar.collapsed + .main-content {
            margin-left: 120px;
        }

        .sidebar.collapsed .submenu a {
            justify-content: center;
        }

        .sidebar.collapsed .submenu a span {
            display: none;
        }

        .menu .submenu {
            margin-left: 10px;
        }

        .menu .has-submenu.open .submenu {
            max-height: 500px;
        }

        .sidebar .menu a {
            display: flex;
            align-items: center;
            justify-content: start;
        }
        .sidebar .menu a i {
            margin-right: 10px;
        }
        .sidebar .menu section {
            display: none;
        }

        .sidebar .menu section span {
            display: none;
        }
        .main-content.expanded {
            margin-left: 120px;
            transition: margin-left 0.3s ease;
        }
        .welcome {
            text-align: left;
            font-size: 14px;
            margin-top: 10px;
        }

        .welcome p {
            margin-bottom: 5px;
            margin: 0;
            color: #666; /* Màu chữ "Chào mừng bạn" */
        }

        .welcome strong {
            display: block;
            font-size: 16px;
            color: #333; /* Màu chữ tên người dùng */
        }

        .menu-section {
            margin-top: 3px;
        }

        .menu-title {
            padding: 10px 20px;
            font-size: 16px;
            font-weight: bold;
            text-transform: uppercase;
            color: #666;
        }

        .menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .menu li {
            margin-bottom: 5px;
        }

        .menu a {
            text-decoration: none;
            color: #000;
            display: flex;
            align-items: center;
            padding: 12px 20px;
            transition: background-color 0.3s, color 0.3s;
        }

        .menu a i {
            margin-right: 10px;
            color: #000; /* Màu icon */
        }

        .menu a:hover, .menu .active a {
            background-color: #e6f7ff;
            color: #004d99;
        }

        .menu a:hover i {
            color: #004d99;
        }
        .menu-section:last-child {
            margin-top: -14px;
        }

        .toggle-menu {
            background-color: transparent;
            border: none;
            color: #666;
            font-size: 20px;
            cursor: pointer;
            margin-left: auto;
        }

        /* Nội dung chính */
        .main-content {
            margin-left: 280px;
            flex: 1;
            padding: 20px;
            background-color: #f8f9fa;
            overflow-y: auto;
            height: 100vh;
        }

        .navbar {
            background-color: #fff;
            border-bottom: 1px solid #ddd;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar span {
            font-size: 18px;
            font-weight: bold;
        }

        .content {
            margin-top: 20px;
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .menu .submenu {
            display: none;
            padding-left: 20px;
            gap: 10px;
        }
        .menu .submenu li {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .has-submenu.open .submenu {
            display: block;
        }

        .menu .has-submenu a i.toggle-icon {
            font-size: 14px;
        }

        /*Nút tìm kiếm*/
        .search-title {
            font-size: 20px;
            font-weight: 500;
            color: #333;
            margin-bottom: 15px;
            text-align: left;
        }
        .btn-refresh i, .btn-add i {
            margin-right: 5px;
        }

        .btn-info {
            align-items: center;
        }
        .table-phiphai {
            overflow-x: auto;
            width: 100%;
            margin-bottom: 1rem;
        }

        table {
            background-color: #ffffff;
            color: #212529;
            border-collapse: collapse;
            width: 100%;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            overflow: hidden;
            min-width: 1000px;
        }

        table th, table tfoot td {
            border: 1px solid #dee2e6;
            padding: 12px;
            text-align: left;
            font-size: 14px;
        }

        table th {
            background-color: #f8f9fa;
            font-weight: bold;
            color: #495057;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        table tbody tr {
            border: none;
        }

        table tbody tr:nth-child(even) {
            background-color: #fdfdfe;
        }

        table tbody tr:hover {
            background-color: #e9f7ff;
            transition: background-color 0.3s ease;
        }

        table tbody td {
            padding: 12px;
        }

        table tbody td .btn {
            padding: 6px 10px;
            font-size: 14px;
            border-radius: 4px;
            margin-right: 4px;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        table tbody td .btn:hover {
            transform: scale(1.05);
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.15);
        }

        .product-img {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 4px;
        }

        /* Các nút hành động */
        .btn-warning {
            background-color: #ffc107;
            color: white;
            border: none;
        }

        .btn-warning:hover {
            background-color: #e0a800;
        }

        .btn-info {
            background-color: #007bff;
            color: white;
            border: none;
        }

        .btn-info:hover {
            background-color: #0056b3;
        }

        table tbody td .btn {
            padding: 6px 10px;
            font-size: 14px;
            border-radius: 4px;
            margin-right: 4px;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        table tbody td .btn:hover {
            transform: scale(1.05);
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
        }

        .btn-info {
            background-color: #17a2b8;
            color: white;
            border: none;
            transition: background-color 0.3s;
        }

        .btn-info:hover {
            background-color: #138496;
        }

        /* Phân trang */
        .pagination a {
            display: inline-block;
            margin: 0 5px;
            padding: 8px 12px;
            text-decoration: none;
            color: #007bff;
            border: 1px solid #ddd;
            border-radius: 4px;
            background-color: #f9f9f9;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .pagination a:hover {
            background-color: #007bff;
            color: #fff;
            border-color: #007bff;
        }

        .pagination a.active {
            background-color: #007bff;
            color: #fff;
            border-color: #007bff;
            cursor: default;
        }

        .pagination-container {
            display: flex;
            justify-content: center;
            margin-top: 20px;
        }

        .pagination {
            display: inline-flex;
            list-style-type: none;
            padding: 0;
        }
        .pagination-info {
            display: none;
            text-align: center;
            font-size: 14px;
            color: #007bff;
            margin-top: 10px;
        }

        .pagination-container:hover .pagination-info {
            display: block;
        }

        .pagination-info .pagination-tooltip {
            background-color: rgba(0, 0, 0, 0.75);
            color: #fff;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 14px;
        }
        .toast {
            position: fixed;
            top: 25px;
            right: 25px;
            width: 300px;
            padding: 16px 20px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.15);
            color: #fff;
            opacity: 0;
            transform: translateX(120%);
            transition: 0.4s ease;
            z-index: 999999;
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-family: "Segoe UI", sans-serif;
        }
        .toast.show {
            opacity: 1;
            transform: translateX(0);
        }
        .toast-title {
            font-weight: bold;
            font-size: 17px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .toast-msg {
            font-size: 14px;
            line-height: 1.4;
            opacity: 0.95;
        }

        .toast-error {
            background: #e63946;
        }

        .toast-success {
            background: green;
        }
        .mb-4.p-4.border.rounded.shadow-sm.bg-white {
            background-color: #fff;
            padding: 25px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            margin-bottom: 20px;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white h3 {
            font-size: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .row {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-end;
            gap: 15px;
            margin: 0;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .row > div {
            padding: 0;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-5 {
            flex: 0 0 auto;
            width: 40%;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-2 {
            flex: 0 0 auto;
            width: 18%;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-3.d-flex {
            flex: 0 0 auto;
            width: 26%;
            display: flex;
            gap: 8px;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-2.d-flex {
            flex: 0 0 auto;
            width: 18%;
            display: flex;
            gap: 8px;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .form-control,
        .mb-4.p-4.border.rounded.shadow-sm.bg-white .form-select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .form-control:focus,
        .mb-4.p-4.border.rounded.shadow-sm.bg-white .form-select:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.15);
            outline: none;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn {
            padding: 10px 16px;
            font-size: 14px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            white-space: nowrap;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-success {
            background-color: #28a745;
            color: white;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-success:hover {
            background-color: #218838;
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(40, 167, 69, 0.3);
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-secondary {
            background-color: #6c757d;
            color: white;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(108, 117, 125, 0.3);
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .flex-grow-1 {
            flex: 1;
        }
        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-primary {
            background-color: #0d6efd;
            color: #fff;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-primary:hover {
            background-color: #0b5ed7;
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(13, 110, 253, 0.3);
        }
        .mb-4.p-4.border.rounded.shadow-sm.bg-white .action-group {
            display: flex;
            align-items: center;
        }

        .mb-4.p-4.border.rounded.shadow-sm.bg-white .btn-add {
            margin-left: auto;   /* 👈 đẩy sát phải */
            white-space: nowrap;
        }

        @media (max-width: 768px) {
            .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-5,
            .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-2,
            .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-3,
            .mb-4.p-4.border.rounded.shadow-sm.bg-white .col-md-2.d-flex {
                width: 100% !important;
            }

            .mb-4.p-4.border.rounded.shadow-sm.bg-white .row {
                gap: 12px;
            }
        }
        .pagination-wrapper {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            gap: 6px;
            flex-wrap: wrap;
        }

        .page-btn {
            min-width: 38px;
            height: 38px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1px solid #dee2e6;
            background: #fff;
            color: #0d6efd;
            font-weight: 500;
            text-align: center;
            line-height: 36px;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .page-btn:hover {
            background: #0d6efd;
            color: #fff;
            border-color: #0d6efd;
        }

        .page-btn.active {
            background: #0d6efd;
            color: #fff;
            border-color: #0d6efd;
            pointer-events: none;
            font-weight: 600;
        }
    </style>
</head>
<body>
<div id="toast" class="toast">
    <div class="toast-title"></div>
    <div class="toast-msg"></div>
</div>
<div class="sidebar" id="sidebar">
    <div class="sidebar-header">
        <div class="welcome">
            <p>Chào mừng bạn</p>
            <strong>${sessionScope.userName}</strong>
        </div>
        <button class="toggle-menu">
            <i class="fas fa-bars"></i>
        </button>
    </div>
    <div class="menu-section">
        <div class="menu-title">Thống kê</div>
        <ul class="menu">
            <li><a href="/thong-ke/thong-ke"><i class="fa-solid fa-chart-line"></i> <span>Doanh thu</span></a></li>
            <li><a href="/thong-ke/san-pham-sap-het"><i class="fa-solid fa-boxes-stacked"></i> <span>Sản phẩm sắp hết</span></a></li>
        </ul>
    </div>
    <div class="menu-section">
        <div class="menu-title">Main</div>
        <ul class="menu">
            <li><a href="/ban-hang/ban-hang"><i class="fas fa-cash-register"></i> <span>Tại Quầy</span></a></li>
            <li><a href="/hoa-don/hoa-don"><i class="fas fa-file-invoice"></i> <span>Hóa Đơn</span></a></li>
            <li class="has-submenu">
                <a href="#">
                    <i class="fas fa-box"></i>
                    <span class="active">Quản lý Sản Phẩm</span>
                    <i class="fas fa-chevron-down toggle-icon"></i>
                </a>
                <ul class="submenu" style="display: none;">
                    <li><a href="/san-pham/index"><i class="fa-solid fa-shirt"></i><span>Sản phẩm</span></a></li>
                    <li><a href="/kich-co/index"><i class="fa-solid fa-ruler"></i><span>Kích cỡ</span></a></li>
                    <li><a href="/mau-sac/index"><i class="fa-solid fa-palette"></i><span>Màu sắc</span></a></li>
                    <li><a href="/thuong-hieu/index"><i class="fa-solid fa-tags"></i><span>Thương hiệu</span></a></li>
                </ul>
            </li>
            <li><a href="/voucher/voucher"><i class="fa-solid fa-ticket"></i><span>Voucher</span></a></li>
            <li><a href="/nhan-vien/index"><i class="fas fa-users"></i> <span>Nhân Viên</span></a></li>
            <li><a href="/khach-hang/index"><i class="fas fa-user"></i> <span>Khách Hàng</span></a></li>
        </ul>
    </div>
    <div class="menu-section">
        <div class="menu-title">Account</div>
        <ul class="menu">
            <li><a href="/dang-nhap/logout"><i class="fas fa-sign-out-alt"></i> <span>Đăng Xuất</span></a></li>
        </ul>
    </div>
</div>

<div class="main-content"id="content">
    <div class="navbar">
        <span>Sản phẩm</span>
    </div>
    <div class="content">
        <div class="mb-4 p-4 border rounded shadow-sm bg-white">
            <h3>Tìm kiếm sản phẩm</h3>
            <form action="/san-pham/tim-kiem" method="get" class="row g-2 align-items-center">
                <div class="col-md-5">
                    <label for="searchTen" class="form-label">Tên sản phẩm</label>
                    <input type="text" class="form-control"
                           id="searchTen"
                           name="searchTen"
                           placeholder="Nhập tên sản phẩm..."
                           value="${searchTen}">
                </div>

                <div class="col-md-2">
                    <label for="loai" class="form-label">Loại</label>
                    <select name="loai" id="loai" class="form-select">
                        <option value="">Loại</option>
                        <c:forEach items="${dsLoai}" var="l">
                            <option value="${l}" ${l == loai ? "selected" : ""}>
                                    ${l}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="col-md-3">
                    <label for="thuongHieu" class="form-label">Thương hiệu</label>
                    <select name="thuongHieu" id="thuongHieu" class="form-select">
                        <option value="">Thương hiệu</option>
                        <c:forEach items="${dsThuongHieu}" var="th">
                            <option value="${th}" ${th == thuongHieu ? "selected" : ""}>
                                    ${th}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <input type="hidden" name="page" value="0">
                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn btn-success flex-grow-1">
                        <i class="fa fa-search"></i> Tìm kiếm
                    </button>
                    <a href="/san-pham/index" class="btn btn-secondary flex-grow-1">
                        <i class="fa fa-rotate-right"></i> Làm mới
                    </a>
                    <a href="/san-pham/add" class="btn btn-primary btn-add">
                        <i class="fa fa-plus"></i> Thêm sản phẩm
                    </a>
                </div>
            </form>
        </div>

        <c:if test="${not empty page}">
            <table class="table mt-4" id="productTable">
                <thead>
                <tr>
                    <th>Mã sản phẩm</th>
                    <th>Ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Loại</th>
                        <%--                <th>Trạng thái</th>--%>
                    <th>Thương hiệu</th>
                    <th>Hành động</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${page.content}" var="sp">
                    <tr>
                            <%--                    <td>${sp.id}</td>--%>
                        <td>${sp.ma}</td>
                        <td>
                            <img src="${sp.anh}" alt="${sp.id}" height="120px" width="100px">
                        </td>
                        <td>${sp.ten}</td>
                        <td>${sp.loai}</td>
                        <td>${sp.thuongHieu.ten_thuong_hieu}</td>
                            <%--                    <td>--%>
                            <%--                        <c:choose>--%>
                            <%--                            <c:when test="${sp.trangThai}">--%>
                            <%--                                Hết hàng--%>
                            <%--                            </c:when>--%>
                            <%--                            <c:otherwise>--%>
                            <%--                                Còn hàng--%>
                            <%--                            </c:otherwise>--%>
                            <%--                        </c:choose>--%>
                            <%--                    </td>--%>
                        <td>
                                <%--                        <form action="/san-pham/xoa/${sp.id}" method="post" onsubmit="return confirmDelete();" class="d-inline">--%>
                                <%--                            <button type="submit" class="btn btn-danger btn-sm">--%>
                                <%--                                <i class="fas fa-trash-alt"></i> Xóa--%>
                                <%--                            </button>--%>
                                <%--                        </form>--%>

                            <form action="/san-pham/cap-nhat/${sp.id}" method="get" class="d-inline">
                                <button type="submit" class="btn btn-warning btn-sm">
                                    <i class="fas fa-edit"></i> Cập nhật
                                </button>
                            </form>

                            <form action="/san-pham/spct" method="get" class="d-inline">
                                <input type="hidden" value="${sp.id}" name="idSanPham">
                                <button type="submit" class="btn btn-success btn-sm">
                                    <i class="fa fa-exclamation"></i> Chi tiết
                                </button>
                            </form>
                            <button type="button" class="btn btn-info" onclick="showQr('${sp.ma}')">
                                <i class="fa fa-qrcode"></i> Tạo QR
                            </button>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <div class="modal fade" id="qrModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content" style="text-align:center; padding:20px;">
                        <div class="modal-header">
                            <h5 class="modal-title">Mã QR sản phẩm</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <img id="qrImage" src="" alt="QR Code" style="width:300px; height:300px;">
                        </div>
                        <div class="modal-footer">
                            <a id="downloadLink" download="qr-code.png" class="btn btn-success">
                                <i class="fa fa-download"></i> Lưu ảnh
                            </a>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="pagination-wrapper">
                <c:if test="${not empty page && page.totalElements > 0}">

                    <c:if test="${page.hasPrevious()}">
                        <a class="page-btn"
                           href="/san-pham/tim-kiem?searchTen=${searchTen}&loai=${loai}&thuongHieu=${thuongHieu}&page=${page.number - 1}">
                            &laquo;
                        </a>
                    </c:if>

                    <c:forEach begin="0" end="${page.totalPages - 1}" var="i">
                        <c:choose>
                            <c:when test="${i == page.number}">
                                <span class="page-btn active">${i + 1}</span>
                            </c:when>
                            <c:otherwise>
                                <a class="page-btn"
                                   href="/san-pham/tim-kiem?searchTen=${searchTen}&loai=${loai}&thuongHieu=${thuongHieu}&page=${i}">
                                        ${i + 1}
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>

                    <c:if test="${page.hasNext()}">
                        <a class="page-btn"
                           href="/san-pham/tim-kiem?searchTen=${searchTen}&loai=${loai}&thuongHieu=${thuongHieu}&page=${page.number + 1}">
                            &raquo;
                        </a>
                    </c:if>
                </c:if>
                <c:if test="${not empty page && page.totalElements == 0}">
                    <div class="alert alert-warning mt-3">
                        Không tìm thấy sản phẩm, vui lòng thử lại
                    </div>
                </c:if>
            </div>
        </c:if>
    </div>
</div>
<script>
    function showQr(ma) {
        fetch('/san-pham-qr?ma=' + ma)
            .then(res => res.text())
            .then(base64 => {
                const qrSrc = "data:image/png;base64," + base64;
                document.getElementById('qrImage').src = qrSrc;
                document.getElementById('downloadLink').href = qrSrc;

                const qrModal = new bootstrap.Modal(document.getElementById('qrModal'));
                qrModal.show();
            })
            .catch(err => alert("Lỗi tạo QR: " + err));
    }
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const allSubmenus = document.querySelectorAll('.submenu');
        const menuItems = document.querySelectorAll(".has-submenu > a");
        const sidebar = document.getElementById('sidebar');
        const toggleButton = document.querySelector('.toggle-menu');
        const content = document.querySelector('.main-content');

        function hideAllSubmenus(except = null) {
            allSubmenus.forEach(submenu => {
                if (submenu !== except) {
                    submenu.style.display = 'none';
                    submenu.parentElement.classList.remove("open");
                }
            });
        }

        menuItems.forEach(function (item) {
            item.addEventListener("click", function (e) {
                e.preventDefault();

                const submenu = item.nextElementSibling;

                hideAllSubmenus(submenu);

                if (submenu) {
                    submenu.style.display = submenu.style.display === "block" ? "none" : "block";
                    item.parentElement.classList.toggle("open");
                }
            });
        });

        // Sự kiện thu gọn/mở rộng sidebar
        toggleButton.addEventListener("click", () => {
            sidebar.classList.toggle('collapsed');
            content.classList.toggle('expanded');
            hideAllSubmenus(); // Ẩn tất cả submenu khi thu gọn sidebar
        });

        // Xử lý submenu khi sidebar thu gọn
        function handleSidebarHover(show = false) {
            if (sidebar.classList.contains('collapsed')) {
                const openSubmenu = sidebar.querySelector('.has-submenu.open .submenu');
                if (openSubmenu) {
                    openSubmenu.style.display = show ? 'block' : 'none';
                    if (!show) {
                        openSubmenu.parentElement.classList.remove("open");
                    }
                }
            }
        }

        sidebar.addEventListener("mouseenter", () => handleSidebarHover(true));
        sidebar.addEventListener("mouseleave", () => handleSidebarHover(false));

    });

    document.addEventListener("DOMContentLoaded", function () {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
    function showToast(message, type = "success") {
        const toast = document.getElementById("toast");

        toast.classList.remove("toast-success", "toast-error");

        if (type === "success") toast.classList.add("toast-success");
        else toast.classList.add("toast-error");

        toast.querySelector(".toast-title").innerText = type === "success" ? "Thành công" : "Lỗi";
        toast.querySelector(".toast-msg").innerText = message;

        toast.classList.add("show");

        setTimeout(() => {
            toast.classList.remove("show");
        }, 3000);
    }

</script>

<c:if test="${not empty successMsg}">
    <script>
        showToast("${successMsg}", "success");
    </script>
</c:if>

<c:if test="${not empty errorMsg}">
    <script>
        showToast("${errorMsg}", "error");
    </script>
</c:if>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
