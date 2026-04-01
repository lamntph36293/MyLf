<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OMEN</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <!-- CSS -->
    <link rel="stylesheet" href="https://unpkg.com/html5-qrcode/minified/html5-qrcode.min.css">

    <!-- JS -->

    <script src="https://unpkg.com/html5-qrcode" type="text/javascript"></script>


    <style>
        #errorMessage, #errorMessage2 {
            margin: 10px 0;
            padding: 10px;
            border-radius: 5px;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            line-height: 1.6;
        }

        #errorMessage:empty, #errorMessage2:empty {
            display: none;
        }
        .toggle-switch {
            position: relative;
            display: inline-block;
            width: 60px;
            height: 34px;
        }

        .toggle-switch input {
            display: none;
        }

        .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            transition: 0.4s;
            border-radius: 34px;
        }

        .slider:before {
            position: absolute;
            content: "";
            height: 26px;
            width: 26px;
            left: 4px;
            bottom: 4px;
            background-color: white;
            transition: 0.4s;
            border-radius: 50%;
        }

        input:checked + .slider {
            background-color: #2196F3;
        }

        input:checked + .slider:before {
            transform: translateX(26px);
        }

        .hidden {
            display: none;
        }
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
            background-color: white;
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
            background-color: white;
            color: #212529;
            border-collapse: collapse;
            width: 80%;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            overflow: hidden;
            min-width: 800px;
        }

        table th, table tfoot td {
            border: 1px solid #dee2e6;
            padding: 12px;
            text-align: left;
            font-size: 14px;
        }

        table th {
            background-color: white;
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

        /* Các nút hành động */
        .btn-warning {
            background-color: #ffc107; /* Màu vàng */
            color: white;
            border: none;
        }

        .btn-warning:hover {
            background-color: #e0a800;
        }

        .btn-info {
            background-color: #007bff; /* Màu xanh dương */
            color: white;
            border: none;
        }

        .btn-info:hover {
            background-color: #0056b3;
        }

        .btn-danger {
            background-color: #dc3545; /* Màu đỏ */
            color: white;
            border: none;
        }

        .btn-danger:hover {
            background-color: #bd2130;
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

        /* Nút thêm nhân viên */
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
        /* Thêm vào phần CSS hiện có */
        .modal-backdrop {
            z-index: 1040;
        }

        .modal {
            z-index: 1050;
        }

        /* Ngăn click ngoài đóng modal */
        .modal.fade.show {
            pointer-events: auto;
        }
        .modal-content .btn-outline-primary:hover {
            background-color: #0d6efd;
            color: white;
            transform: translateY(-2px);
            transition: all 0.3s ease;
        }

        .modal-content .btn-outline-warning:hover {
            background-color: #ffc107;
            color: black;
            transform: translateY(-2px);
            transition: all 0.3s ease;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .modal-content .bi-person-x-fill {
            animation: pulse 2s infinite;
        }

        .modal-content [style*="border: 2px dashed #dee2e6"] {
            border-color: #ced4da !important;
        }

    </style>
</head>
<body>
<!-- Sidebar -->
<!-- Thanh bên trái -->
<div class="sidebar" id="sidebar">
    <div class="sidebar-header">
        <%--        <img src="${pageContext.request.contextPath}/images/hehe.jpg" alt="AvtCuaBan">--%>
            <div class="welcome">
                <p>Chào mừng bạn</p>
                <strong>${sessionScope.userName}</strong>
            </div>
        <button class="toggle-menu">
            <i class="fas fa-bars"></i>
        </button>
    </div>

    <!-- Menu chính -->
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
            <%--            <li><a href="/trang-chu/trang-chu"><i class="fas fa-home"></i> <span>Trang Chủ</span></a></li>--%>
            <li class="active"><a href="/ban-hang/ban-hang"><i class="fas fa-cash-register"></i> <span>Tại Quầy</span></a></li>
            <%--            <li><a href="#"><i class="fas fa-undo"></i> <span>Trả Hàng</span></a></li>--%>
            <li><a href="/hoa-don/hoa-don"><i class="fas fa-file-invoice"></i> <span>Hóa Đơn</span></a></li>
            <li class="has-submenu">
                <a href="#">
                    <i class="fas fa-box"></i>
                    <span>Quản lý Sản Phẩm</span>
                    <i class="fas fa-chevron-down toggle-icon"></i>
                </a>
                <ul class="submenu" style="display: none;">
                    <li><a href="/san-pham/index"><i class="fa-solid fa-shirt"></i><span>Sản phẩm</span></a></li>
                    <li><a href="/kich-co/index"><i class="fa-solid fa-ruler"></i><span>Kích cỡ</span></a></li>
                    <li><a href="/mau-sac/index"><i class="fa-solid fa-palette"></i><span>Màu sắc</span></a></li>
                    <li><a href="/thuong-hieu/index"><i class="fa-solid fa-tags"></i><span>Thương hiệu</span></a></li>
                </ul>
            <li><a href="/voucher/voucher"><i class="fa-solid fa-ticket"></i><span>Voucher</span></a></li>
            <li><a href="/nhan-vien/index"><i class="fas fa-users"></i> <span>Nhân Viên</span></a></li>
            <li><a href="/khach-hang/index"><i class="fas fa-user"></i> <span>Khách Hàng</span></a></li>
            <%--            <li><a href="/voucher/index"><i class="fas fa-tags"></i> <span>Phiếu Giảm Giá</span></a></li>--%>
            <%--            <li><a href="#"><i class="fas fa-percent"></i> <span>Đợt Giảm Giá</span></a></li>--%>
        </ul>
    </div>
    <div class="menu-section">
        <div class="menu-title">Account</div>
        <ul class="menu">
            <li><a href="/dang-nhap/logout"><i class="fas fa-sign-out-alt"></i> <span>Đăng Xuất</span></a></li>
        </ul>
    </div>
</div>
<!-- Main Content -->
<div class="main-content"id="content">
    <div class="navbar">
        <span>Bán hàng tại quầy</span>
    </div>
    <div class="content">
        <h1 style="text-align: center; color: red">Hóa đơn chờ thanh toán</h1>
        <div style="display: flex">
            <div style="width: 100%; margin-right: 3%">
                <div style="display: flex; gap: 50px">
                    <div style="width: 80%;">
                        <div style="display: flex;">
                            <form action="/ban-hang/add" method="POST">
                                <button style="height: 60px; border-radius: 10px; margin-bottom: 20px" class="btn btn-primary" type="submit">Bán tại quầy</button>
                            </form>

                            <%--                    <c:if test="${not empty errorMessage}">--%>
                            <%--                        <div style="width: 300px; height: 60px; margin-left: 20px; place-items: center" class="alert alert-danger">${errorMessage}</div>--%>
                            <%--                    </c:if>--%>
                            <% if (request.getAttribute("successMessage") != null) { %>
                            <div class="alert alert-success" role="alert" style="width: 300px; height: 60px; padding-top: 18px; margin-left: 10px">
                                <%= request.getAttribute("successMessage") %>
                            </div>
                            <% } %>

                            <% if (request.getAttribute("errorMessage") != null) { %>
                            <div class="alert alert-danger" role="alert"  style="width: 300px; height: 60px; padding-top: 18px; margin-left: 10px" >
                                <%= request.getAttribute("errorMessage") %>
                            </div>
                            <% } %>

                        </div>
                        <table class="table" id="Cu">
                            <tr>
                                <td>Mã hóa đơn</td>
                                <td>Khách hàng</td>
                                <td>Nhân viên</td>
                                <td>Ngày tạo</td>
                                <td>Thao tác</td>
                            </tr>
                            <c:forEach items="${hoadon}" var="c">
                                <tr>
                                    <td>${c.ma_hd}</td>
                                    <td>${c.khachHang != null ? c.khachHang.tenKhachHang : "Chưa chọn khách hàng"}</td>
                                    <td>${c.nhanVien != null ? c.nhanVien.ten_nv : "Chưa chọn nhân viên"}</td>
                                        <%--                            <td>${c.ngay_tao}</td>--%>
                                        <%--                            <p>${#dates.format(ngayTao, 'dd/MM/yyyy HH:mm:ss')}</p>--%>
                                        <%--                            <td>${#dates.format(c.ngay_tao, 'dd/MM/yyyy HH:mm:ss')}</td>--%>
                                    <td><fmt:formatDate value="${c.ngay_tao}" pattern="dd-MM-yyyy" /></td>
                                    <td>
                                        <div style="display: flex">
                                            <form action="/ban-hang/hoa-don" method="GET">
                                                <input type="hidden" name="idHoaDon" value="${c.id_hoa_don}" /> <!-- Chuyển id_hoa_don vào form -->
                                                <button class="btn btn-warning" type="submit">Chọn</button>
                                            </form>
                                            <form action="/ban-hang/huy-hd" method="post">
                                                <input type="hidden" name="idHoaDon" value="${c.id_hoa_don}"/>
                                                <button class="btn btn-danger">Hủy</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                    </div>

                    <%--                    <h2>Quét QR bằng Camera</h2>--%>
                    <div id="qr-reader" style="margin-top: 30px; width:300px"></div>

                </div>
                <!-- Modal thêm sản phẩm-->
                <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                    <div class="modal-dialog d-flex justify-content-center align-items-center">
                        <div class="modal-content" style="width: 1200px; margin: auto;">
                            <div class="modal-header">
                                <h1 class="modal-title fs-5" id="exampleModalLabel">
                                    <c:choose>
                                        <c:when test="${not empty maSanPham}">Sản phẩm chi tiết: ${maSanPham}</c:when>
                                        <c:otherwise>Chọn sản phẩm</c:otherwise>
                                    </c:choose>
                                </h1>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <div>
                                    <form method="get" action="/ban-hang/hoa-don/tim-kiem-san-pham" class="mb-3">
                                        <input type="hidden" name="idHoaDon" value="${idHoaDon}">
                                        <input type="hidden" name="page" value="0">
                                        <c:if test="${empty maSanPham}">
                                            <div class="row g-3 mb-2">
                                                <div class="col-md-4">
                                                    <input type="text"
                                                           id="maSanPhamInput"
                                                           name="maSanPham"
                                                           placeholder="Nhập mã sản phẩm"
                                                           value="${maSanPham}"
                                                           class="form-control">
                                                </div>
                                                <div class="col-md-4">
                                                    <input type="text"
                                                           name="tenSanPham"
                                                           value="${tenSanPham}"
                                                           class="form-control"
                                                           placeholder="Tên sản phẩm">
                                                </div>
                                            </div>
                                            <div class="row g-3 align-items-end">
                                                <div class="col-md-3">
                                                    <label class="form-label small text-muted">Thương hiệu</label>
                                                    <select name="thuongHieuId" class="form-select">
                                                        <option value="">Tất cả</option>
                                                        <c:forEach items="${thuongHieus}" var="th">
                                                            <option value="${th.id_thuong_hieu}"
                                                                ${thuongHieuId == th.id_thuong_hieu ? 'selected' : ''}>
                                                                    ${th.ten_thuong_hieu}
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                                <div class="col-md-5">
                                                    <div class="d-flex justify-content-between small text-muted">
                                                        <span id="giaMinText">10.000 VND</span>
                                                        <span id="giaMaxText">5.000.000 VND</span>
                                                    </div>
                                                    <input type="range"
                                                           id="giaRange"
                                                           min="10000"
                                                           max="5000000"
                                                           step="50000"
                                                           value="${giaMax != null ? giaMax : 5000000}"
                                                           class="form-range">
                                                    <input type="hidden" name="giaMin" value="10000">
                                                    <input type="hidden" name="giaMax" id="giaMax"
                                                           value="${giaMax != null ? giaMax : 5000000}">
                                                </div>
                                                <div class="col-md-2 d-grid">
                                                    <button type="submit" class="btn btn-warning">
                                                        <i class="bi bi-search"></i> Tìm kiếm
                                                    </button>
                                                </div>
                                                <div class="col-md-2 d-grid">
                                                    <a href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&page=0"
                                                       class="btn btn-secondary">
                                                        <i class="bi bi-arrow-clockwise"></i> Làm mới
                                                    </a>
                                                </div>
                                            </div>
                                        </c:if>
                                        <c:if test="${not empty maSanPham}">
                                            <input type="hidden" name="maSanPham" value="${maSanPham}">
                                            <div class="row g-3 mb-2">
                                                <div class="col-md-4">
                                                    <label class="form-label small text-muted">Kích cỡ</label>
                                                    <select name="kichCoId" class="form-select">
                                                        <option value="">Tất cả</option>
                                                        <c:forEach items="${kichCos}" var="kc">
                                                            <option value="${kc.id_kich_co}"
                                                                ${kichCoId == kc.id_kich_co ? 'selected' : ''}>
                                                                    ${kc.ten_kich_co}
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label small text-muted">Màu sắc</label>
                                                    <select name="mauSacId" class="form-select">
                                                        <option value="">Tất cả</option>
                                                        <c:forEach items="${mauSacs}" var="ms">
                                                            <option value="${ms.id_mau_sac}"
                                                                ${mauSacId == ms.id_mau_sac ? 'selected' : ''}>
                                                                    ${ms.ten_mau_sac}
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="row g-3 align-items-end mt-1">
                                                <div class="col-md-2 d-grid">
                                                    <button type="submit" class="btn btn-warning">
                                                        <i class="bi bi-search"></i> Lọc
                                                    </button>
                                                </div>
                                                <div class="col-md-2 d-grid">
                                                    <a href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&page=0"
                                                       class="btn btn-secondary">
                                                        <i class="bi bi-arrow-clockwise"></i> Làm mới
                                                    </a>
                                                </div>
                                                <div class="col-md-2 d-grid">
                                                    <a href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&page=0"
                                                       class="btn btn-info">
                                                        <i class="bi bi-arrow-left"></i> Quay lại
                                                    </a>
                                                </div>
                                            </div>
                                        </c:if>
                                        <script>
                                            const range = document.getElementById("giaRange");
                                            const giaMaxInput = document.getElementById("giaMax");
                                            const giaMaxText = document.getElementById("giaMaxText");

                                            const rangeDetail = document.getElementById("giaRangeDetail");
                                            const giaMaxInputDetail = document.getElementById("giaMaxDetail");
                                            const giaMaxTextDetail = document.getElementById("giaMaxTextDetail");

                                            function formatVND(v) {
                                                return new Intl.NumberFormat('vi-VN').format(v) + " VND";
                                            }

                                            if (range) {
                                                giaMaxText.innerText = formatVND(range.value);
                                                range.oninput = () => {
                                                    giaMaxInput.value = range.value;
                                                    giaMaxText.innerText = formatVND(range.value);
                                                };
                                            }

                                            if (rangeDetail) {
                                                giaMaxTextDetail.innerText = formatVND(rangeDetail.value);
                                                rangeDetail.oninput = () => {
                                                    giaMaxInputDetail.value = rangeDetail.value;
                                                    giaMaxTextDetail.innerText = formatVND(rangeDetail.value);
                                                };
                                            }
                                        </script>
                                    </form>
                                </div>
                                <c:if test="${not empty errorMessagesSP}">
                                    <div class="alert alert-danger" role="alert" style="margin-bottom: 15px; padding: 10px 15px;">
                                            ${errorMessagesSP}
                                    </div>
                                </c:if>
                                <c:if test="${empty maSanPham and not empty sanpham}">
                                    <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                                        <table class="table table-bordered table-hover">
                                            <thead class="table-light" style="position: sticky; top: 0; z-index: 1;">
                                            <tr>
                                                <th>STT</th>
                                                <th>Ảnh</th>
                                                <th>Mã sản phẩm</th>
                                                <th>Tên sản phẩm</th>
                                                <th>Giá</th>
                                                <th>Thương hiệu</th>
                                                <th>Tổng tồn kho</th>
                                                <th>Xem chi tiết</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach items="${sanpham}" var="sp" varStatus="status">
                                                <tr>
                                                    <td>${(currentPage * pageSize) + status.index + 1}</td>
                                                    <td class="text-center">
                                                        <c:if test="${not empty sp.anh}">
                                                            <img src="${sp.anh}"
                                                                 alt="${sp.ten}"
                                                                 style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                                                        </c:if>

                                                        <c:if test="${empty sp.anh}">
                                                            <span class="text-muted">No image</span>
                                                        </c:if>
                                                    </td>
                                                    <td>${sp.ma}</td>
                                                    <td>${sp.ten}</td>
                                                    <td class="text-end">
                                                        <fmt:formatNumber value="${sp.gia_ban}" type="number" groupingUsed="true" /> Đ
                                                    </td>
                                                    <td>${sp.thuongHieu.ten_thuong_hieu}</td>
                                                    <td class="text-center">
                                                        <c:set var="tongTonKho" value="0" />
                                                        <c:forEach items="${sp.sanPhamChiTiets}" var="spct">
                                                            <c:set var="tongTonKho" value="${tongTonKho + spct.so_luong_ton}" />
                                                        </c:forEach>
                                                            ${tongTonKho}
                                                    </td>
                                                    <td class="text-center">
                                                        <a href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${sp.ma}&page=0"
                                                           class="btn btn-info btn-sm"
                                                           title="Xem các biến thể">
                                                            Chi tiết
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:if>

                                <c:if test="${not empty maSanPham and not empty sanphamct}">
                                    <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                                        <table class="table table-bordered table-hover">
                                            <thead class="table-light" style="position: sticky; top: 0; z-index: 1;">
                                            <tr>
                                                <th>STT</th>
                                                <th>Mã SPCT</th>
                                                <th>Kích cỡ</th>
                                                <th>Màu sắc</th>
                                                <th>Giá bán</th>
                                                <th>Số lượng tồn</th>
                                                <th>Chọn</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach items="${sanphamct}" var="spct" varStatus="status">
                                                <tr>
                                                    <td>${(currentPage * pageSize) + status.index + 1}</td>
                                                    <td>${spct.ma_spct}</td>
                                                    <td>${spct.kichCo.ten_kich_co}</td>
                                                    <td>${spct.mauSac.ten_mau_sac}</td>
                                                    <td class="text-end">
                                                        <fmt:formatNumber value="${spct.gia_ban}" type="number" groupingUsed="true" /> Đ
                                                    </td>
                                                    <td class="text-center">${spct.so_luong_ton}</td>
                                                    <td class="text-center">
                                                        <form method="post" action="/ban-hang/them-san-pham">
                                                            <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                                            <input type="hidden" name="idSanPhamCT" value="${spct.id_san_pham_ct}" />
                                                            <button
                                                                    type="submit"
                                                                    class="btn btn-primary btn-sm"
                                                                ${spct.so_luong_ton == 0 ? 'disabled' : ''}
                                                                    title="${spct.so_luong_ton == 0 ? 'Sản phẩm hết hàng' : 'Thêm vào hóa đơn'}">
                                                                Thêm
                                                            </button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:if>

                                <c:if test="${totalPages > 1}">
                                    <nav aria-label="Page navigation" class="mt-3">
                                        <ul class="pagination justify-content-center">
                                            <c:if test="${currentPage > 0}">
                                                <li class="page-item">
                                                    <a class="page-link"
                                                       href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&tenSanPham=${tenSanPham}&thuongHieuId=${thuongHieuId}&giaMin=${giaMin}&giaMax=${giaMax}&page=0&size=${pageSize}">
                                                        <i class="bi bi-chevron-double-left"></i>
                                                    </a>
                                                </li>
                                            </c:if>
                                            <c:if test="${currentPage > 0}">
                                                <li class="page-item">
                                                    <a class="page-link"
                                                       href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&tenSanPham=${tenSanPham}&thuongHieuId=${thuongHieuId}&giaMin=${giaMin}&giaMax=${giaMax}&page=${currentPage - 1}&size=${pageSize}">
                                                        <i class="bi bi-chevron-left"></i>
                                                    </a>
                                                </li>
                                            </c:if>
                                            <c:forEach var="i" begin="${Math.max(0, currentPage - 2)}" end="${Math.min(totalPages - 1, currentPage + 2)}">
                                                <li class="page-item ${i == currentPage ? 'active' : ''}">
                                                    <a class="page-link"
                                                       href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&tenSanPham=${tenSanPham}&thuongHieuId=${thuongHieuId}&giaMin=${giaMin}&giaMax=${giaMax}&page=${i}&size=${pageSize}">
                                                            ${i + 1}
                                                    </a>
                                                </li>
                                            </c:forEach>
                                            <c:if test="${currentPage < totalPages - 1}">
                                                <li class="page-item">
                                                    <a class="page-link"
                                                       href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&tenSanPham=${tenSanPham}&thuongHieuId=${thuongHieuId}&giaMin=${giaMin}&giaMax=${giaMax}&page=${currentPage + 1}&size=${pageSize}">
                                                        <i class="bi bi-chevron-right"></i>
                                                    </a>
                                                </li>
                                            </c:if>
                                            <c:if test="${currentPage < totalPages - 1}">
                                                <li class="page-item">
                                                    <a class="page-link"
                                                       href="/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=${idHoaDon}&maSanPham=${maSanPham}&tenSanPham=${tenSanPham}&thuongHieuId=${thuongHieuId}&giaMin=${giaMin}&giaMax=${giaMax}&page=${totalPages - 1}&size=${pageSize}">
                                                        <i class="bi bi-chevron-double-right"></i>
                                                    </a>
                                                </li>
                                            </c:if>
                                        </ul>
                                    </nav>
                                </c:if>

                                <c:if test="${empty sanpham and empty sanphamct}">
                                    <div class="alert alert-info text-center" role="alert">
                                        Không có sản phẩm nào để hiển thị.
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal fade" id="qrModal" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content" style="width: 850px;">
                            <div class="modal-header">
                                <h5 class="modal-title">Chọn sản phẩm từ mã: ${maSanPhamQR}</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body">
                                <c:if test="${not empty qrProducts}">
                                    <table class="table table-bordered">
                                        <thead>
                                        <tr>
                                            <th>STT</th>
                                            <th>Mã SPCT</th>
                                            <th>Tên SP</th>
                                            <th>Kích cỡ</th>
                                            <th>Màu sắc</th>
                                            <th>Giá</th>
                                            <th>Tồn kho</th>
                                            <th>Thao tác</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach items="${qrProducts}" var="spct" varStatus="status">
                                            <tr>
                                                <td>${status.index + 1}</td>
                                                <td>${spct.ma_spct}</td>
                                                <td>${spct.sanPham.ten}</td>
                                                <td>${spct.kichCo.ten_kich_co}</td>
                                                <td>${spct.mauSac.ten_mau_sac}</td>
                                                <td><fmt:formatNumber value="${spct.gia_ban}" groupingUsed="true" /> Đ</td>
                                                <td>${spct.so_luong_ton}</td>
                                                <td>
                                                    <form action="/ban-hang/them-san-pham" method="post">
                                                        <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                                        <input type="hidden" name="idSanPhamCT" value="${spct.id_san_pham_ct}" />
                                                        <button type="submit" class="btn btn-primary btn-sm"
                                                            ${spct.so_luong_ton == 0 ? 'disabled' : ''}>
                                                            Thêm
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </c:if>
                                <c:if test="${empty qrProducts}">
                                    <div class="alert alert-warning">
                                        Không tìm thấy sản phẩm với mã: ${maSanPhamQR}
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
                <script>
                    document.addEventListener("DOMContentLoaded", function() {
                        const showQRModal = "${showQRModal}";
                        if (showQRModal === "true") {
                            const qrModal = new bootstrap.Modal(document.getElementById('qrModal'));
                            qrModal.show();
                        }
                    });
                </script>
                <div style="margin: 3%" class="modal fade" id="ModalKhachHang" tabindex="-1" aria-labelledby="ModalKhachHangLabel" aria-hidden="true">
                    <div class="modal-dialog d-flex justify-content-center align-items-center">
                        <div class="modal-content" style="width: 1200px; margin: auto;">
                            <div class="modal-header">
                                <h1 class="modal-title fs-5" id="ModalKhachHangLabel">Chọn khách hàng</h1>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"
                                        onclick="handleModalClose()"></button>
                            </div>

                            <div class="modal-body">
                                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 20px;">
                                    <!-- Nút Khách lẻ -->
                                    <form method="post" action="/ban-hang/add-khach-hang-le" style="margin: 0;">
                                        <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-person-fill"></i> Khách lẻ
                                        </button>
                                    </form>
                                    <button type="button" class="btn btn-success"
                                            onclick="openThemNhanhModal()">
                                        <i class="bi bi-person-plus-fill"></i> Thêm nhanh
                                    </button>

                                    <%--                                    <!-- Hiển thị thông báo lỗi -->--%>
                                    <%--                                    <c:if test="${not empty errorMessages}">--%>
                                    <%--                                        <div class="alert alert-danger alert-dismissible fade show d-flex align-items-center"--%>
                                    <%--                                             role="alert" style="flex-grow: 1; margin: 0 10px; padding: 8px 15px;">--%>
                                    <%--                                            <i class="bi bi-exclamation-triangle-fill me-2"></i>--%>
                                    <%--                                            <div>${errorMessages}</div>--%>
                                    <%--                                        </div>--%>
                                    <%--                                    </c:if>--%>

                                    <!-- Nút Quay lại (chỉ hiển thị khi có tìm kiếm) -->
                                    <c:if test="${not empty sdt}">
                                        <a href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&page=0&size=5&modal=true"
                                           class="btn btn-outline-secondary"
                                           style="height: 38px; display: flex; align-items: center;">
                                            <i class="bi bi-arrow-left me-1"></i> Danh sách
                                        </a>
                                    </c:if>

                                    <!-- Form tìm kiếm -->
                                    <form style="margin-left: auto" method="get" action="/ban-hang/hoa-don/tim-kiem-khach-hang">
                                        <input type="hidden" name="idHoaDon" value="${idHoaDon}">
                                        <input type="hidden" name="page" value="0">
                                        <input type="hidden" name="size" value="5">
                                        <input type="hidden" name="modal" value="true">

                                        <div class="input-group" style="width: auto;">
                                            <input
                                                    type="text"
                                                    id="sdtInput"
                                                    name="sdt"
                                                    placeholder="Nhập số điện thoại"
                                                    oninput="toggleSearchButton()"
                                                    style="height: 38px; font-size: 1rem; border-radius: .375rem; margin-right: 10px; width: 250px;"
                                                    pattern="^\d{10,}$"
                                                    title="Số điện thoại phải có ít nhất 10 chữ số"
                                                    class="form-control"
                                                    value="${sdt}"
                                            >
                                            <button
                                                    type="submit"
                                                    id="searchButton"
                                                    class="btn btn-warning"
                                                    style="height: 38px; font-size: 1rem; border-radius: .375rem; display: flex; align-items: center;">
                                                <i class="bi bi-search me-1"></i> Tìm kiếm
                                            </button>
                                        </div>
                                    </form>
                                </div>

                                <c:if test="${not empty khachHangList}">
                                    <div style="max-height: 400px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 5px;">
                                        <table class="table table-hover mb-0">
                                            <thead class="table-light" style="position: sticky; top: 0; z-index: 1;">
                                            <tr>
                                                <th width="60">STT</th>
                                                <th>Tên khách hàng</th>
                                                <th>Số điện thoại</th>
                                                <th>Email</th>
                                                <th width="100">Chọn</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <c:forEach items="${khachHangList}" var="kh" varStatus="status">
                                                <tr>
                                                    <td class="text-center">${(currentPage * pageSize) + status.index + 1}</td>
                                                    <td>${kh.tenKhachHang}</td>
                                                    <td>${kh.sdt}</td>
                                                    <td>${kh.email}</td>
                                                    <td class="text-center">
                                                        <form method="post" action="/ban-hang/add-khach-hang" style="margin: 0;">
                                                            <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                                            <input type="hidden" name="idKhachHang" value="${kh.id}" />
                                                            <button type="submit" class="btn btn-primary btn-sm">
                                                                <i class="bi bi-check-lg"></i> Chọn
                                                            </button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>

                                    <!-- Phân trang -->
                                    <c:if test="${totalPages > 1}">
                                        <nav aria-label="Page navigation" class="mt-3">
                                            <ul class="pagination justify-content-center">
                                                <!-- Nút trang đầu -->
                                                <c:if test="${currentPage > 0}">
                                                    <li class="page-item">
                                                        <a class="page-link"
                                                           href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&sdt=${sdt}&page=0&size=5&modal=true"
                                                           title="Trang đầu">
                                                            <i class="bi bi-chevron-double-left"></i>
                                                        </a>
                                                    </li>
                                                </c:if>

                                                <!-- Lui về trang trước -->
                                                <c:if test="${currentPage > 0}">
                                                    <li class="page-item">
                                                        <a class="page-link"
                                                           href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&sdt=${sdt}&page=${currentPage - 1}&size=5&modal=true"
                                                           title="Trang trước">
                                                            <i class="bi bi-chevron-left"></i>
                                                        </a>
                                                    </li>
                                                </c:if>

                                                <!-- Các số trang -->
                                                <c:forEach var="i" begin="${Math.max(0, currentPage - 2)}" end="${Math.min(totalPages - 1, currentPage + 2)}">
                                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                                        <a class="page-link"
                                                           href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&sdt=${sdt}&page=${i}&size=5&modal=true">
                                                                ${i + 1}
                                                        </a>
                                                    </li>
                                                </c:forEach>

                                                <!-- Tiến đến trang sau -->
                                                <c:if test="${currentPage < totalPages - 1}">
                                                    <li class="page-item">
                                                        <a class="page-link"
                                                           href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&sdt=${sdt}&page=${currentPage + 1}&size=5&modal=true"
                                                           title="Trang sau">
                                                            <i class="bi bi-chevron-right"></i>
                                                        </a>
                                                    </li>
                                                </c:if>

                                                <!-- Nút trang cuối -->
                                                <c:if test="${currentPage < totalPages - 1}">
                                                    <li class="page-item">
                                                        <a class="page-link"
                                                           href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&sdt=${sdt}&page=${totalPages - 1}&size=5&modal=true"
                                                           title="Trang cuối">
                                                            <i class="bi bi-chevron-double-right"></i>
                                                        </a>
                                                    </li>
                                                </c:if>
                                            </ul>
                                        </nav>
                                    </c:if>
                                </c:if>

                                <!-- Khi không có kết quả -->
                                <c:if test="${empty khachHangList}">
                                    <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 40px 20px; text-align: center; border: 2px dashed #dee2e6; border-radius: 10px; background-color: #f8f9fa; margin-top: 20px;">
                                        <!-- Icon -->
                                        <div style="width: 80px; height: 80px; background-color: #ffc107; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin-bottom: 20px;">
                                            <i class="bi bi-person-x-fill" style="font-size: 36px; color: white;"></i>
                                        </div>

                                        <!-- Tiêu đề -->
                                        <h5 style="color: #495057; margin-bottom: 10px; font-weight: 600;">
                                            Không tìm thấy khách hàng
                                        </h5>

                                        <!-- Mô tả -->
                                        <p style="color: #6c757d; margin-bottom: 25px; max-width: 500px;">
                                            Không tìm thấy khách hàng nào với số điện thoại
                                            <c:if test="${not empty sdt}">
                                                <span style="font-weight: 600; color: #495057;">"${sdt}"</span>
                                            </c:if>
                                        </p>

                                        <!-- Các gợi ý -->
                                        <div style="display: flex; gap: 15px; margin-top: 10px;">
                                            <a href="/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=${idHoaDon}&page=0&size=5&modal=true"
                                               class="btn btn-outline-primary"
                                               style="display: flex; align-items: center;">
                                                <i class="bi bi-list-ul me-2"></i> Xem tất cả khách hàng
                                            </a>

                                            <button onclick="document.getElementById('sdtInput').focus()"
                                                    class="btn btn-outline-warning"
                                                    style="display: flex; align-items: center;">
                                                <i class="bi bi-search me-2"></i> Tìm kiếm lại
                                            </button>
                                        </div>

                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Script mở modal tự động -->
                <script>
                    // Hàm để bật/tắt nút tìm kiếm
                    function toggleSearchButton() {
                        var sdtInput = document.getElementById("sdtInput");
                        var searchButton = document.getElementById("searchButton");

                        // Kiểm tra nếu ô nhập liệu có ít nhất 10 ký tự và khớp với pattern
                        if (sdtInput.value.length >= 10 && sdtInput.checkValidity()) {
                            searchButton.disabled = false;
                        } else {
                            searchButton.disabled = true;
                        }
                    }

                    // Tải lại trang kiểm tra trạng thái input
                    document.addEventListener("DOMContentLoaded", toggleSearchButton);
                </script>

                <%--            //mở modal--%>
                <script>
                    document.addEventListener("DOMContentLoaded", function () {
                        const showModal = "${showModal}";
                        if (showModal === "true") {
                            const modalKhachHang = new bootstrap.Modal(document.getElementById("ModalKhachHang"));
                            modalKhachHang.show();
                        }
                    });
                </script>


                <!-- Kiểm tra maHoaDon để hiển thị/ẩn các nút -->
                <c:if test="${not empty maHoaDon}">
                    <!-- Hiển thị các nút khi maHoaDon không null -->
                    <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal">
                        Chọn sản phẩm
                    </button>

                    <button type="button" class="btn btn-primary" onclick="openKhachHangModal()">
                        Chọn khách hàng
                    </button>
                </c:if>

                <p>
                <h3>
                    <Strong>
                        <label style="color: black">Mã hóa đơn: </label>
                        <label style="color: red">${maHoaDon}</label>
                        <!-- Kiểm tra nếu maHoaDon rỗng thì hiển thị thông báo "Chưa chọn hóa đơn" -->
                        <label style="color: red">
                            <c:if test="${empty maHoaDon}">
                                Chưa chọn hóa đơn
                            </c:if>
                        </label>

                        <!-- Nếu maHoaDon có giá trị (không rỗng), sẽ ẩn thông báo trên -->
                        <c:if test="${not empty maHoaDon}">
                            <!-- Mã hóa đơn đã tồn tại, không cần hiển thị thông báo "Chưa chọn hóa đơn" -->
                        </c:if>

                    </Strong>
                </h3>
                </p>

                <!-- Kiểm tra maHoaDon -->
                <c:if test="${not empty maHoaDon}">
                <table class="table" style="width: 95%">
                    <tr>
                        <td>Tên sản phẩm</td>
                        <td>Kích cỡ</td>
                        <td>Màu sắc</td>
                        <td>Thương hiệu</td>
                        <td>Số lượng</td>
                        <td>Đơn giá</td>
                        <td>Thành tiền</td>
                        <td>Thao tác</td>
                    </tr>
                    <c:forEach items="${hoadonct}" var="ct">
                        <tr>
                            <td>${ct.sanPhamChiTiet.sanPham.ten}</td>
                            <td>${ct.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                            <td>${ct.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                            <td>${ct.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                            <td style="text-align: center; display: flex; height: 50px; align-items: center; justify-content: center;">
                                <!-- giảm số lượng -->
                                <form action="/ban-hang/giam-so-luong" method="post"
                                      style="display: inline; margin: 0;">
                                    <input type="hidden" name="idSanPhamCT" value="${ct.sanPhamChiTiet.id_san_pham_ct}" />
                                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                    <button type="submit"
                                            style="width: 30px; height: 33px; border-radius: 5px 0 0 5px; border: 1px solid #ccc; background: #f8f9fa;"
                                        ${ct.soluong <= 1 ? 'disabled' : ''}
                                            title="Giảm số lượng">
                                        -
                                    </button>
                                </form>

                                <form action="/ban-hang/cap-nhat-so-luong" method="post"
                                      style="display: inline; margin: 0;"
                                      onsubmit="return validateSoLuong(this, ${ct.sanPhamChiTiet.id_san_pham_ct}, ${idHoaDon}, ${ct.sanPhamChiTiet.so_luong_ton + ct.soluong})">
                                    <input type="hidden" name="idSanPhamCT" value="${ct.sanPhamChiTiet.id_san_pham_ct}" />
                                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                    <input
                                            type="number"
                                            min="1"
                                            max="${ct.sanPhamChiTiet.so_luong_ton + ct.soluong}"
                                            style="width: 60px; height: 33px; text-align: center; border: 1px solid #ccc; border-left: none; border-right: none; padding: 0 5px;"
                                            value="${ct.soluong}"
                                            name="soLuongMoi"
                                            required
                                            onblur="if(this.value != ${ct.soluong}) this.form.submit()"
                                            onkeypress="return event.charCode >= 48 && event.charCode <= 57"
                                            title="">
                                </form>

                                <!-- tăng số lượng -->
                                <form action="/ban-hang/tang-so-luong" method="post"
                                      style="display: inline; margin: 0;">
                                    <input type="hidden" name="idSanPhamCT" value="${ct.sanPhamChiTiet.id_san_pham_ct}" />
                                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                                    <button type="submit"
                                            style="width: 30px; height: 33px; border-radius: 0 5px 5px 0; border: 1px solid #ccc; background: #f8f9fa;"
                                        ${ct.sanPhamChiTiet.so_luong_ton == 0 ? 'disabled' : ''}
                                            title="Tăng số lượng">
                                        +
                                    </button>
                                </form>
                            </td>

                            <td><fmt:formatNumber value="${ct.don_gia}" type="number" groupingUsed="true" /> Đ</td>
                            <td><fmt:formatNumber value="${ct.thanh_tien}" type="number" groupingUsed="true" /> Đ</td>
                            <td>
                                <form action="/ban-hang/xoa-cthd" method="POST"
                                      onsubmit="return confirm('Bạn có chắc muốn xóa sản phẩm này khỏi hóa đơn?')">
                                    <input type="hidden" name="idSanPhamCT" value="${ct.sanPhamChiTiet.id_san_pham_ct}" />
                                    <input type="hidden" name="idHoaDonChiTiet" value="${ct.id_hoa_don_ct}" />
                                    <input type="hidden" name="idHoaDon" value="${ct.id_hoa_don}" />
                                    <button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
            <div style="width: 20%; color: black; margin-top: 50px;">
                <div>
                    <label style="width: 300px"><h3><Strong>Giao hàng</Strong></h3></label>
                    <label class="toggle-switch" style="display: flex">
                        <input type="checkbox" id="toggleSwitch">
                        <span class="slider"></span>
                    </label>
                </div>
                <br>
                <form action="/ban-hang/xac-nhan-mua-hang" method="POST">
                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                    <!-- Trường hidden để lưu trạng thái vận chuyển -->
                    <input type="hidden" name="isShippingSelected" id="isShippingSelected" value="false">
                    <!-- Trường hidden để lưu phí vận chuyển -->
                    <input type="hidden" name="phiVanChuyen" id="phiVanChuyen" value="0">

                    <div id="optionalFields" class="hidden">
                        <p>
                            <label>Tên người nhận</label>
                            <input type="text" name="tenNguoiNhan" id="tenNguoiNhan" value="${khachHangg.tenKhachHang}"><br>
                        </p>
                        <p>
                            <label for="thanhPho">Tỉnh/Thành phố:</label>
                            <select name="thanhPho" id="thanhPho" style="width: 77%; padding: 5px 0 5px 0">
                                <option value="" disabled>Chọn tỉnh/thành phố</option>
                                <option value="Hà Nội" selected>Hà Nội</option>
                                <option value="Hồ Chí Minh">Hồ Chí Minh</option>
                                <option value="Hải Phòng">Hải Phòng</option>
                                <option value="Đà Nẵng">Đà Nẵng</option>
                                <option value="Cần Thơ">Cần Thơ</option>
                                <option value="An Giang">An Giang</option>
                                <option value="Bà Rịa - Vũng Tàu">Bà Rịa - Vũng Tàu</option>
                                <option value="Bình Dương">Bình Dương</option>
                                <option value="Bình Định">Bình Định</option>
                                <option value="Bình Phước">Bình Phước</option>
                                <option value="Cà Mau">Cà Mau</option>
                                <option value="Đắk Lắk">Đắk Lắk</option>
                                <option value="Đắk Nông">Đắk Nông</option>
                                <option value="Điện Biên">Điện Biên</option>
                                <option value="Đồng Nai">Đồng Nai</option>
                                <option value="Đồng Tháp">Đồng Tháp</option>
                                <option value="Gia Lai">Gia Lai</option>
                                <option value="Hà Giang">Hà Giang</option>
                                <option value="Hà Nam">Hà Nam</option>
                                <option value="Hà Tĩnh">Hà Tĩnh</option>
                                <option value="Hòa Bình">Hòa Bình</option>
                                <option value="Hưng Yên">Hưng Yên</option>
                                <option value="Khánh Hòa">Khánh Hòa</option>
                                <option value="Kiên Giang">Kiên Giang</option>
                                <option value="Kon Tum">Kon Tum</option>
                                <option value="Lạng Sơn">Lạng Sơn</option>
                                <option value="Lào Cai">Lào Cai</option>
                                <option value="Long An">Long An</option>
                                <option value="Nam Định">Nam Định</option>
                                <option value="Nghệ An">Nghệ An</option>
                                <option value="Ninh Bình">Ninh Bình</option>
                                <option value="Ninh Thuận">Ninh Thuận</option>
                                <option value="Phú Thọ">Phú Thọ</option>
                                <option value="Phú Yên">Phú Yên</option>
                                <option value="Quảng Bình">Quảng Bình</option>
                                <option value="Quảng Nam">Quảng Nam</option>
                                <option value="Quảng Ngãi">Quảng Ngãi</option>
                                <option value="Quảng Ninh">Quảng Ninh</option>
                                <option value="Sóc Trăng">Sóc Trăng</option>
                                <option value="Sơn La">Sơn La</option>
                                <option value="Tây Ninh">Tây Ninh</option>
                                <option value="Thái Bình">Thái Bình</option>
                                <option value="Thái Nguyên">Thái Nguyên</option>
                                <option value="Thanh Hóa">Thanh Hóa</option>
                                <option value="Thừa Thiên - Huế">Thừa Thiên - Huế</option>
                                <option value="Tiền Giang">Tiền Giang</option>
                                <option value="Trà Vinh">Trà Vinh</option>
                                <option value="Tuyên Quang">Tuyên Quang</option>
                                <option value="Vĩnh Long">Vĩnh Long</option>
                                <option value="Vĩnh Phúc">Vĩnh Phúc</option>
                                <option value="Yên Bái">Yên Bái</option>
                                <option value="Bến Tre">Bến Tre</option>
                                <option value="Bắc Giang">Bắc Giang</option>
                                <option value="Bắc Kạn">Bắc Kạn</option>
                                <option value="Bạc Liêu">Bạc Liêu</option>
                                <option value="Bình Thuận">Bình Thuận</option>
                                <option value="Hải Dương">Hải Dương</option>
                                <option value="Hậu Giang">Hậu Giang</option>
                                <option value="Lâm Đồng">Lâm Đồng</option>
                            </select>
                            <br>

                            <span id="shipMessage" style="color: green; font-weight: bold;"></span>
                        </p>
                        <p>
                            <label>Số điện thoại:</label>
                            <input type="text" name="sdt" id="sdt" oninput="validatePhone()" value="${khachHangg.sdt}">
                            <br>
                            <Strong>
                                <span id="error-message" style="color: red; display: none;">Số điện thoại không đúng</span>
                            </Strong>
                        </p>
                        <p>
                            <label>Email:</label><br>
                            <input type="email" name="email" value="${khachHangg.email}">
                        </p>
                        <p>
                            <label>Địa chỉ cụ thể:</label>
                            <input type="text" name="diaChi">
                        </p>
                    </div>
                    <p>
                    <h5>
                        <strong>
                            <label>Tổng tiền:</label>
                            <label id="tongTienLabel" style="color: red;">
                                <fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true" /> Đ
                            </label> <!-- Hiển thị tổng tiền -->
                            <input type="hidden" name="tongTien" id="tongTien" value="${tongTien}">
                        </strong>
                    </h5>
                    </p>
                    <p>
                        <label>Voucher</label><br>
                        <select name="voucher" id="voucher" onchange="applyVoucher()" style="width: 200px; height: 30px" required>
                            <option value="" disabled selected hidden>-- Chọn voucher --</option>
                            <option value="0">Không dùng voucher</option>
                            <c:forEach items="${todayVoucher}" var="vcs">
                                <option value="${vcs.id_voucher}" data-dieukien="${vcs.dieu_kien_ap_dung}"
                                        data-giamgia="${vcs.gia_tri}">
                                        ${vcs.ten}
                                    (<fmt:formatNumber value="${vcs.gia_tri}" type="number"/>đ
                                    cho đơn ≥
                                    <fmt:formatNumber value="${vcs.dieu_kien_ap_dung}" type="number"/>đ )
                                </option>
                            </c:forEach>
                        </select>
                        <script>
                            function applyVoucher(){
                                let select = document.getElementById("voucher");
                                let opt = select.options[select.selectedIndex];

                                let tienGiam = Number(opt.getAttribute("data-giamgia")) || 0;
                                let dieuKien = Number(opt.getAttribute("data-dieukien")) || 0;
                                let tongTien = Number(document.getElementById("tongTien").value);

                                if(tongTien < dieuKien && tienGiam > 0){
                                    alert("Đơn hàng chưa đủ điều kiện áp dụng voucher!");
                                    select.value = "0";
                                    tienGiam = 0;
                                }

                                document.getElementById("tienGiam").innerText =
                                    tienGiam.toLocaleString("vi-VN") + " đ";
                            }
                        </script>

                    </p>
                    <p><strong>Giảm giá:</strong> <span id="tienGiam" style="color:green">0 đ</span></p>

                    <p>
                        <label>Tiền khách đưa:</label>
                        <input type="number" id="tienKhachDua" oninput="calculateChange()" placeholder="Nhập số tiền khách đưa"
                               onkeydown="return allowOnlyNumber(event)"
                               onpaste="return false"
                               maxlength="10" required>
                    </p>
                    <p>
                        <label>Tiền thừa:</label>
                        <br>
                        <input type="text" id="tienThua" readonly>
                    </p>

                    <p>
                        <label>Ghi chú:</label><br>
                        <textarea id="ghiChu" name="ghiChu" rows="4" cols="22" placeholder="Nhập ghi chú..."></textarea>
                    </p>

                    <!-- Hiển thị thông báo lỗi nếu chưa chọn khách hàng -->
                    <div id="errorMessage" style="color: red; font-weight: bold;"></div>

                    <!-- Hiển thị thông báo lỗi nếu giá tiền <0 -->
                    <div id="errorMessage2" style="color: red; font-weight: bold;"></div>


                    <!-- Nút xác nhận mua hàng -->
                    <button id="submitButton" type="button" onclick="confirmPurchase()" style="display: none;">
                        Xác nhận mua hàng
                    </button>
                </form>
                <!-- Thêm form ẩn để submit -->
                <form id="hiddenForm" action="/ban-hang/xac-nhan-mua-hang" method="POST" style="display: none;">
                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />
                    <input type="hidden" name="tongTien" id="hiddenTongTien" />
                    <input type="hidden" name="phiVanChuyen" id="hiddenPhiVanChuyen" />
                    <input type="hidden" name="isShippingSelected" id="hiddenIsShippingSelected" />
                    <input type="hidden" name="diaChi" id="hiddenDiaChi" />
                    <input type="hidden" name="email" id="hiddenEmail" />
                    <input type="hidden" name="sdt" id="hiddenSdt" />
                    <input type="hidden" name="thanhPho" id="hiddenThanhPho" />
                    <input type="hidden" name="tenNguoiNhan" id="hiddenTenNguoiNhan" />
                    <input type="hidden" name="voucher" id="hiddenVoucher" />
                    <input type="hidden" name="ghiChu" id="hiddenGhiChu" />
                </form>

            </div>
        </div>
        </c:if>

        <c:if test="${empty maHoaDon}">
            <!-- Không hiển thị các nút khi maHoaDon là null -->
        </c:if>
    </div>
</div>
<div id="qrProductModal" style="display:none; position:fixed; top:20%; left:20%;
     width:60%; background:#fff; border:1px solid #000; padding:20px; z-index:1000;">
    <!-- JS sẽ fill content ở đây -->
    <button onclick="document.getElementById('qrProductModal').style.display='none'">Đóng</button>
</div>


<script>
    //check trống sđt
    function validatePhone() {
        var phone = document.getElementById("sdt").value;
        var errorMessage = document.getElementById("error-message");

        // Kiểm tra nếu số điện thoại không đủ 10 số hoặc không phải là số hợp lệ
        if (phone.length !== 10 || isNaN(phone)) {
            errorMessage.style.display = "inline";
        } else {
            errorMessage.style.display = "none";
        }
    }

    function allowOnlyNumber(e) {
        const allowedKeys = [
            "Backspace", "Delete", "Tab",
            "ArrowLeft", "ArrowRight", "Home", "End"
        ];

        // Cho phép phím điều hướng
        if (allowedKeys.includes(e.key)) {
            return true;
        }

        // CHỈ cho phép số 0–9
        if (e.key >= "0" && e.key <= "9") {
            return true;
        }

        // ❌ Chặn toàn bộ còn lại: chữ, dấu -, +, ., e, ký tự đặc biệt
        return false;
    }


    //check trống khách hàng
    document.addEventListener("DOMContentLoaded", function() {
        // Lấy thông tin tên khách hàng từ model (được truyền vào từ Controller)
        const tenKhachHang = "${tenKhachHang}";  // Dữ liệu từ model (JSP)
        const tongTien = parseFloat(document.getElementById('tongTien').value);

        // Lấy phần tử thông báo và nút xác nhận mua hàng
        var errorMessage = document.getElementById("errorMessage");
        var errorMessage2 = document.getElementById("errorMessage2");
        var submitButton = document.getElementById("submitButton");
        // Log tên khách hàng
        console.log("Tên khách hàng: ", tenKhachHang);

        // Kiểm tra nếu chưa có khách hàng
        if(tenKhachHang !== "Chưa chọn khách hàng" && tongTien > 0) {
            errorMessage.textContent = "";
            // Nếu tổng tiền hợp lệ (>= 0), ẩn thông báo và hiển thị nút xác nhận mua hàng
            errorMessage2.textContent = ""; // Xóa thông báo lỗi
            submitButton.style.display = "inline-block"; // Hiển thị nút xác nhận
        } else if(tenKhachHang !== "Chưa chọn khách hàng" && tongTien == 0){
            // Nếu đã có khách hàng, ẩn thông báo lỗi và hiển thị nút xác nhận
            errorMessage.textContent = "";
            // Hiển thị thông báo lỗi
            errorMessage2.textContent = "Tối thiểu 1 sản phẩm";
            console.log(errorMessage2)
        } else if (tenKhachHang === "Chưa chọn khách hàng" && tongTien > 0) {
            // Nếu chưa chọn khách hàng, hiển thị thông báo lỗi và ẩn nút xác nhận
            errorMessage.textContent = "Chưa chọn khách hàng, không thể thanh toán";

            // Hiển thị thông báo lỗi
            errorMessage2.textContent = "";
            errorMessage2.style.color = "red"; // Đặt màu chữ đỏ

            submitButton.style.display = "none";  // Ẩn nút xác nhận
        } else if (tenKhachHang === "Chưa chọn khách hàng" && tongTien == 0) {
            // Nếu chưa chọn khách hàng, hiển thị thông báo lỗi và ẩn nút xác nhận
            errorMessage.textContent = "Chưa chọn khách hàng, không thể thanh toán";

            // Hiển thị thông báo lỗi
            errorMessage2.textContent = "Tối thiểu 1 sản phẩm";
            errorMessage2.style.color = "red"; // Đặt màu chữ đỏ

            submitButton.style.display = "none";  // Ẩn nút xác nhận
        }

    });



    // phí vận chuyển
    const toggleSwitch = document.getElementById("toggleSwitch");
    const optionalFields = document.getElementById("optionalFields");
    const tongTienLabel = document.getElementById("tongTienLabel");
    const tongTienInput = document.getElementById("tongTien");
    const phiVanChuyenInput = document.getElementById("phiVanChuyen");
    const isShippingSelectedInput = document.getElementById("isShippingSelected");
    const thanhPhoInput = document.getElementById("thanhPho");
    const shipMessage = document.getElementById("shipMessage");

    let originalTongTien = parseInt(tongTienInput.value);
    let additionalCost = 30000; // Chi phí vận chuyển

    toggleSwitch.addEventListener("change", function () {
        if (toggleSwitch.checked) {
            optionalFields.classList.remove("hidden");
            isShippingSelectedInput.value = "true";
            updateShippingCost();

            // Đặt các trường nhập liệu là bắt buộc
            document.querySelector('select[name="thanhPho"]').setAttribute("required", "true");
            document.querySelector('input[name="diaChi"]').setAttribute("required", "true");
            document.querySelector('input[name="email"]').setAttribute("required", "true");
            document.querySelector('input[name="sdt"]').setAttribute("required", "true");
        } else {
            optionalFields.classList.add("hidden");
            isShippingSelectedInput.value = "false";
            phiVanChuyenInput.value = 0; // Không có phí vận chuyển
            tongTienLabel.textContent = originalTongTien.toLocaleString("vi-VN") + " Đ";
            tongTienInput.value = originalTongTien;
            shipMessage.textContent = "";

            // Nếu toggleSwitch không được chọn, bỏ thuộc tính required
            document.querySelector('select[name="thanhPho"]').removeAttribute("required");
            document.querySelector('input[name="diaChi"]').removeAttribute("required");
            document.querySelector('input[name="email"]').removeAttribute("required");
            document.querySelector('input[name="sdt"]').removeAttribute("required");
        }
    });

    thanhPhoInput.addEventListener("input", updateShippingCost);

    function updateShippingCost() {
        const city = thanhPhoInput.value.trim().toLowerCase();
        if (city === "hà nội") {
            phiVanChuyenInput.value = 0; // Miễn phí vận chuyển
            tongTienLabel.textContent = originalTongTien.toLocaleString("vi-VN") + " Đ";
            tongTienInput.value = originalTongTien;
            shipMessage.textContent = "Miễn phí vận chuyển";
            shipMessage.style.color = "green";
        } else {
            phiVanChuyenInput.value = additionalCost;
            let newTongTien = originalTongTien + additionalCost;
            tongTienLabel.textContent = newTongTien.toLocaleString("vi-VN") + " Đ";
            tongTienInput.value = newTongTien;
            shipMessage.textContent = "Phí vận chuyển: 30,000 Đ";
            shipMessage.style.color = "red";
        }
    }

    document.addEventListener("DOMContentLoaded", function () {
        const submitButton = document.getElementById("submitButton");
        const errorMessage2 = document.getElementById("errorMessage2");

        // Khi vừa load trang
        submitButton.style.display = "none";
        submitButton.disabled = true;
        errorMessage2.innerText = "⚠️ Chưa nhập tiền khách đưa";
    });

    function calculateChange() {
        const tongTien = parseFloat(document.getElementById("tongTien").value) || 0;
        const tienKhachDuaInput = document.getElementById("tienKhachDua");
        const submitButton = document.getElementById("submitButton");
        const errorMessage2 = document.getElementById("errorMessage2");

        // ❌ Chỉ cho nhập số (không chữ, không dấu âm)
        let value = tienKhachDuaInput.value.replace(/\D/g, '');

        // ❌ Giới hạn tối đa 10 số
        if (value.length > 10) {
            value = value.slice(0, 10);
        }

        tienKhachDuaInput.value = value;

        // ❌ Chưa nhập tiền
        if (value === '') {
            document.getElementById("tienThua").value = '';
            submitButton.style.display = "none";
            submitButton.disabled = true;
            errorMessage2.innerText = "⚠️ Chưa nhập tiền khách đưa";
            return;
        }

        const tienKhachDua = parseFloat(value);

        const tienThua = tienKhachDua - tongTien;

        // ❌ Tiền không đủ
        if (tienThua < 0) {
            document.getElementById("tienThua").value = "Chưa đủ tiền!";
            submitButton.style.display = "none";
            submitButton.disabled = true;
            errorMessage2.innerText = "⚠️ Tiền khách đưa chưa đủ";
            return;
        }

        // ✅ Hợp lệ
        document.getElementById("tienThua").value =
            tienThua.toLocaleString("vi-VN") + " Đ";

        submitButton.style.display = "inline-block";
        submitButton.disabled = false;
        errorMessage2.innerText = "";
    }

    calculateChange();


    // Search function for filtering customer table by "Mã khách hàng"
    function searchCustomer() {
        var input, filter, table, tr, td, i, txtValue;
        input = document.getElementById("searchInput");
        filter = input.value.toUpperCase();
        table = document.getElementById("customerTable");
        tr = table.getElementsByTagName("tr");

        for (i = 0; i < tr.length; i++) {
            td = tr[i].getElementsByTagName("td")[0]; // Column "Mã khách hàng"
            if (td) {
                txtValue = td.textContent || td.innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    tr[i].style.display = "";
                } else {
                    tr[i].style.display = "none";
                }
            }
        }
    }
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

    // Tooltip
    document.addEventListener("DOMContentLoaded", function () {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });


    window.addEventListener("DOMContentLoaded", function () {
        let originalTongTien = parseFloat(document.getElementById("tongTien").value) || 0;
        let tongTienInput = document.getElementById("tongTien");
        let tongTienLabel = document.getElementById("tongTienLabel");
        let voucherSelect = document.getElementById("voucher");
        let phiVanChuyenInput = document.getElementById("phiVanChuyen"); // phí vận chuyển


        // Khi chọn voucher
        voucherSelect.addEventListener("change", function () {
            let selectedOption = voucherSelect.options[voucherSelect.selectedIndex];
            let giamGia = parseFloat(selectedOption.getAttribute("data-giamgia")) || 0;

            // Lấy phí vận chuyển
            let phiVanChuyen = parseFloat(phiVanChuyenInput.value) || 0;

            // Tính lại tổng tiền (trừ giảm giá)
            let newTongTien = originalTongTien - giamGia + phiVanChuyen;
            if (newTongTien < 0) newTongTien = 0; // tránh âm tiền

            tongTienLabel.textContent = newTongTien.toLocaleString("vi-VN") + " Đ";
            tongTienInput.value = newTongTien;
        });
    });

    window.addEventListener("DOMContentLoaded", function () {
        let tongTien = parseFloat(document.getElementById("tongTien").value) || 0;
        let voucherSelect = document.getElementById("voucher");
        let options = voucherSelect.options;

        for (let i = 0; i < options.length; i++) {
            let dk = options[i].getAttribute("data-dieukien");

            if (dk) {
                if (tongTien >= parseFloat(dk)) {
                    options[i].disabled = false; // cho phép chọn
                    options[i].style.color = "black"; // voucher hợp lệ
                } else {
                    options[i].disabled = true;  // vẫn hiển thị nhưng không cho chọn
                    options[i].style.color = "gray"; //
                }
            }
        }
    });

</script>

<script>
    function getIdHoaDon() {
        const urlParams = new URLSearchParams(window.location.search);
        return urlParams.get("idHoaDon");
    }

    function closePopup() {
        document.getElementById("productPopup").style.display = "none";
    }

    function onScanSuccess(decodedText, decodedResult) {
        const maSanPham = decodedText;
        const idHoaDon = getIdHoaDon();

        if (!idHoaDon) {
            alert('Vui lòng chọn hóa đơn trước khi quét sản phẩm!');
            return;
        }

        //  Controller và hiển thị modal
        window.location.href = '/ban-hang/qr-san-pham?maSanPham=' +
            encodeURIComponent(maSanPham) +
            '&idHoaDon=' + idHoaDon;
    }

    //
    function showProductModal(products) {
        let modalContent = '';
        products.forEach(p => {
            modalContent += `<p>${p.tenSanPham} - ${p.gia}</p>`;
        });
        const modal = document.getElementById('qrProductModal');
        modal.innerHTML = modalContent;
        modal.style.display = 'block';
    }

    function onScanError(errorMessage) {
        // lỗi quét có thể bỏ qua
        // console.warn(errorMessage);
    }

    let html5QrcodeScanner = new Html5QrcodeScanner(
        "qr-reader",
        { fps: 10, qrbox: 250 },
        false
    );
    html5QrcodeScanner.render(onScanSuccess, onScanError);
</script>
<script>
    const scannedProducts = /*[[${qrProducts}]]*/ null;

    const shouldShowModal = /*[[${showProductModal}]]*/ false;

    //
    if (shouldShowModal && scannedProducts && scannedProducts.length > 0) {
        console.log("Tìm thấy sản phẩm được quét, hiển thị modal.");


        if (window.PaginationModal && window.PaginationModal.renderTable) {

            window.PaginationModal.renderTable(scannedProducts);

            const productModal = new bootstrap.Modal(document.getElementById('exampleModal'));
            productModal.show();

        } else {
            console.error("Lỗi: window.PaginationModal chưa sẵn sàng.");
        }
    }

    window.PaginationModal.init();
</script>
<script>
    // Validate số lượng trước khi submit
    function validateSoLuong(form, idSanPhamCT, idHoaDon, maxSoLuong) {
        const soLuongInput = form.querySelector('input[name="soLuongMoi"]');
        const soLuong = parseInt(soLuongInput.value);


        if (isNaN(soLuong)) {
            alert('');
            soLuongInput.focus();
            soLuongInput.value = soLuongInput.defaultValue || 1;
            return false;
        }


        if (soLuong < 1) {
            alert('');
            soLuongInput.focus();
            soLuongInput.value = 1;
            return false;
        }

        if (soLuong > maxSoLuong) {
            alert('MAX: ' + maxSoLuong);
            soLuongInput.focus();
            soLuongInput.value = maxSoLuong;
            return false;
        }

        return true;
    }

    function setupQuantityInputs() {
        const inputs = document.querySelectorAll('input[name="soLuongMoi"]');

        inputs.forEach(input => {
            const form = input.closest('form');
            if (!form || !form.action.includes('cap-nhat-so-luong')) return;

            // Lưu giá trị ban đầu
            input.dataset.originalValue = input.value || '1';

            /* ======================
               SUBMIT FORM
            ====================== */
            form.addEventListener('submit', function (e) {
                let value = input.value.trim();
                let num = parseInt(value, 10);

                // Nếu rỗng / không hợp lệ → set = 1
                if (value === '' || isNaN(num) || num < 1) {
                    e.preventDefault();
                    input.value = 1;
                    input.dataset.originalValue = '1';
                    form.submit();
                    return;
                }

                // Nếu không đổi → không submit
                if (value === input.dataset.originalValue) {
                    e.preventDefault();
                    return;
                }
            });

            /* ======================
               KEYDOWN (CHẶN KÝ TỰ)
            ====================== */
            input.addEventListener('keydown', function (e) {
                const allowKeys = [
                    'Backspace', 'Delete', 'Tab', 'Enter',
                    'ArrowLeft', 'ArrowRight', 'Home', 'End'
                ];

                const isNumber = e.key >= '0' && e.key <= '9';
                const isAllow = allowKeys.includes(e.key);
                const isCtrl = (e.ctrlKey || e.metaKey) && ['a', 'c', 'v'].includes(e.key.toLowerCase());

                // Chặn số 0 ở đầu
                if (e.key === '0' && this.selectionStart === 0 && this.value.length === 0) {
                    e.preventDefault();
                    return;
                }

                if (!isNumber && !isAllow && !isCtrl) {
                    e.preventDefault();
                }
            });

            /* ======================
               INPUT (REAL-TIME)
            ====================== */
            input.addEventListener('input', function () {
                const max = parseInt(this.max, 10) || Infinity;

                // Chỉ giữ số
                let value = this.value.replace(/\D/g, '').replace(/^0+/, '');

                // Cho phép trống tạm
                if (value === '') {
                    this.value = '';
                    return;
                }

                let num = parseInt(value, 10);

                if (num > max) {
                    this.value = max;
                    showWarning(this, `Số lượng tối đa: ${max}`);
                } else {
                    this.value = num;
                }
            });

            /* ======================
               PASTE
            ====================== */
            input.addEventListener('paste', function (e) {
                e.preventDefault();
                const text = (e.clipboardData || window.clipboardData).getData('text');
                let value = text.replace(/\D/g, '').replace(/^0+/, '');

                if (value === '') return;

                const max = parseInt(this.max, 10) || Infinity;
                let num = parseInt(value, 10);

                this.value = num > max ? max : num;
            });

            /* ======================
               ENTER
            ====================== */
            input.addEventListener('keypress', function (e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    this.blur();
                }
            });

            /* ======================
               BLUR (QUAN TRỌNG)
            ====================== */
            input.addEventListener('blur', function () {
                let value = this.value.trim();
                let num = parseInt(value, 10);
                const max = parseInt(this.max, 10) || Infinity;

                // Nếu rỗng / không hợp lệ → set = 1
                if (value === '' || isNaN(num) || num < 1) {
                    this.value = 1;
                    this.dataset.originalValue = '1';
                    this.form.submit();
                    return;
                }

                if (num > max) {
                    this.value = max;
                    showWarning(this, `Đã điều chỉnh về tối đa: ${max}`);
                }

                // Chỉ submit nếu thay đổi
                if (this.value !== this.dataset.originalValue) {
                    this.dataset.originalValue = this.value;
                    this.form.submit();
                }
            });

            /* ======================
               CHẶN SCROLL
            ====================== */
            input.addEventListener('wheel', e => e.preventDefault());
        });
    }
    function setupQuantityButtons() {
        // Xử lý nút giảm
        document.querySelectorAll('form[action="/ban-hang/giam-so-luong"]').forEach(form => {
            form.addEventListener('submit', function(e) {
                e.preventDefault();

                const formData = new FormData(this);
                const input = this.parentElement.querySelector('input[name="soLuongMoi"]');
                const currentValue = parseInt(input.value);

                if (currentValue <= 1) {
                    return; // Không làm gì nếu đã là 1
                }

                // Cập nhật UI ngay lập tức
                input.value = currentValue - 1;
                input.setAttribute('data-original-value', currentValue - 1);

                // Gửi request
                fetch(this.action, {
                    method: 'POST',
                    body: formData
                }).then(response => {
                    if (response.ok) {
                        location.reload();
                    } else {
                        // Khôi phục giá trị nếu lỗi
                        input.value = currentValue;
                        input.setAttribute('data-original-value', currentValue);
                        alert('Có lỗi xảy ra, vui lòng thử lại!');
                    }
                }).catch(error => {
                    input.value = currentValue;
                    input.setAttribute('data-original-value', currentValue);
                    alert('Có lỗi xảy ra, vui lòng thử lại!');
                });
            });
        });

        // Xử lý nút tăng
        document.querySelectorAll('form[action="/ban-hang/tang-so-luong"]').forEach(form => {
            form.addEventListener('submit', function(e) {
                e.preventDefault();

                const formData = new FormData(this);
                const input = this.parentElement.querySelector('input[name="soLuongMoi"]');
                const currentValue = parseInt(input.value);
                const maxValue = parseInt(input.max);

                if (currentValue >= maxValue) {
                    showWarning(input, `Số lượng tối đa: ${maxValue}`);
                    return; // Không làm gì nếu đã đạt max
                }

                // Cập nhật UI ngay lập tức
                input.value = currentValue + 1;
                input.setAttribute('data-original-value', currentValue + 1);

                // Gửi request
                fetch(this.action, {
                    method: 'POST',
                    body: formData
                }).then(response => {
                    if (response.ok) {
                        location.reload();
                    } else {
                        // Khôi phục giá trị nếu lỗi
                        input.value = currentValue;
                        input.setAttribute('data-original-value', currentValue);
                        alert('Có lỗi xảy ra, vui lòng thử lại!');
                    }
                }).catch(error => {
                    input.value = currentValue;
                    input.setAttribute('data-original-value', currentValue);
                    alert('Có lỗi xảy ra, vui lòng thử lại!');
                });
            });
        });
    }

    function showWarning(inputElement, message) {
        // Xóa cảnh báo cũ nếu có
        const existingWarning = inputElement.parentElement.querySelector('.quantity-warning');
        if (existingWarning) {
            existingWarning.remove();
        }

        // Tạo cảnh báo mới
        const warning = document.createElement('div');
        warning.className = 'quantity-warning';
        warning.textContent = message;
        warning.style.cssText = `
        position: absolute;
        background: #ff6b6b;
        color: white;
        padding: 5px 10px;
        border-radius: 4px;
        font-size: 12px;
        white-space: nowrap;
        z-index: 1000;
        top: -30px;
        left: 50%;
        transform: translateX(-50%);
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    `;

        inputElement.parentElement.style.position = 'relative';
        inputElement.parentElement.appendChild(warning);

        // Tự động xóa sau 2 giây
        setTimeout(() => {
            warning.remove();
        }, 2000);
    }


    //format số tiền
    function formatCurrency(value) {
        return new Intl.NumberFormat('vi-VN').format(value);
    }

    document.addEventListener('DOMContentLoaded', function() {
        setupQuantityInputs();
    });
</script>

<script>
    // bật,tắt tìm kiếm
    function toggleSearchButtonSP() {
        var tenSanPhamInput = document.getElementById("tenSanPhamInput");
        var searchButtonSP = document.getElementById("searchButtonSP");

        if (tenSanPhamInput.value.trim().length > 0) {
            searchButtonSP.disabled = false;
        } else {
            searchButtonSP.disabled = true;
        }
    }

    document.addEventListener("DOMContentLoaded", function() {
        toggleSearchButtonSP();

        const showModalSP = "${showModalSP}";
        if (showModalSP === "true") {
            const modalSanPham = new bootstrap.Modal(document.getElementById("exampleModal"));
            modalSanPham.show();
        }
    });
</script>
<script>
    // Tự động mở modal sp
    document.addEventListener("DOMContentLoaded", function() {
        const showModalSP = "${showModalSP}";
        if (showModalSP === "true") {
            const modalSanPham = new bootstrap.Modal(document.getElementById("exampleModal"));
            modalSanPham.show();
        }
    });
</script>
<script>
    // Xử lý click chọn sản phẩm
    document.querySelector('button[data-bs-target="#exampleModal"]').addEventListener('click', function(e) {
        const idHoaDon = "${idHoaDon}";
        if (idHoaDon) {
            e.preventDefault();
            window.location.href = '/ban-hang/hoa-don/tim-kiem-san-pham?idHoaDon=' + idHoaDon + '&page=0';
        }
    });
</script>
<script>
    function toggleSearchButton() {
        var sdtInput = document.getElementById("sdtInput");
        var searchButton = document.getElementById("searchButton");

        if (sdtInput && sdtInput.value.trim().length > 0) {
            searchButton.disabled = false;
            searchButton.style.opacity = "1";
        } else if (searchButton) {
            searchButton.disabled = true;
            searchButton.style.opacity = "0.6";
        }
    }
    function focusSearchInput() {
        const sdtInput = document.getElementById("sdtInput");
        if (sdtInput) {
            sdtInput.focus();
            sdtInput.select();
        }
    }

    // Mở modal khách hàng
    function openKhachHangModal() {
        const idHoaDon = "${idHoaDon}";
        if (idHoaDon) {
            window.location.href = '/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=' + idHoaDon + '&page=0&size=5&modal=true';
        } else {
            alert('Vui lòng chọn hóa đơn trước!');
        }
    }

    // Xử lý khi đóng modal
    function handleModalClose() {
        const idHoaDon = "${idHoaDon}";
        if (idHoaDon) {
            window.location.href = '/ban-hang/hoa-don?idHoaDon=' + idHoaDon;
        } else {
            window.location.href = '/ban-hang/ban-hang';
        }
    }

    // Tải lại trang kiểm tra trạng thái input
    document.addEventListener("DOMContentLoaded", function() {
        toggleSearchButton();

        const showModal = "${showModal}";
        if (showModal === "true") {
            const modalElement = document.getElementById("ModalKhachHang");
            if (modalElement) {
                const modal = new bootstrap.Modal(modalElement);
                modal.show();

                setTimeout(focusSearchInput, 500);

                // Thêm sự kiện khi modal đóng
                modalElement.addEventListener('hidden.bs.modal', function () {
                    handleModalClose();
                });
            }
        }
    });
</script>

<!-- Bootstrap JS -->
<script src="<c:url value='/js/pagination-modal.js'/>"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<!-- Modal Thêm Nhanh Khách Hàng - -->
<div class="modal fade" id="themNhanhModal" tabindex="-1" aria-labelledby="themNhanhModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="themNhanhModalLabel">Thêm khách hàng nhanh</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <!-- CHỈ SỬA FORM Ở ĐÂY -->
                <form id="formThemNhanh" action="/ban-hang/them-khach-hang-nhanh" method="POST">
                    <input type="hidden" name="idHoaDon" value="${idHoaDon}" />

                    <div class="mb-3">
                        <label for="tenKhachHangNhanh" class="form-label">
                            <strong>Tên khách hàng</strong> <span class="text-danger">*</span>
                        </label>
                        <input type="text" class="form-control" id="tenKhachHangNhanh"
                               name="tenKhachHang" required maxlength="50"
                               placeholder="Nhập tên khách hàng"
                               value="${formDataThemNhanh != null ? formDataThemNhanh.tenKhachHang : ''}">
                        <div class="invalid-feedback">Vui lòng nhập tên khách hàng</div>
                    </div>

                    <div class="mb-4">
                        <label for="emailNhanh" class="form-label">
                            <strong>Email</strong> <span class="text-danger">*</span>
                        </label>
                        <input type="email" class="form-control"
                               id="emailNhanh" name="email"
                               placeholder="VD: example@gmail.com"
                               value="${formDataThemNhanh != null ? formDataThemNhanh.email : ''}">
                        <div class="invalid-feedback">Email không hợp lệ</div>

                        <div class="form-text">
                            <i class="bi bi-info-circle"></i> Mật khẩu mặc định: <strong>1</strong>
                        </div>
                    </div>

                    <!-- Hiển thị thông báo lỗi nếu có -->
                    <c:if test="${not empty errorMessageThemNhanh}">
                        <div class="alert alert-danger alert-dismissible fade show mb-3">
                            <i class="bi bi-exclamation-triangle me-2"></i>
                                ${errorMessageThemNhanh}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <div class="d-flex justify-content-end gap-2">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-person-plus me-1"></i> Thêm và chọn
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="toast-container position-fixed bottom-0 end-0 p-3" style="z-index: 9999;">
    <div id="successToast" class="toast align-items-center text-bg-success border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body">
                <i class="bi bi-check-circle me-2"></i>
                <span id="successMessage">${successToast}</span>
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>

    <!-- Toast lỗi -->
    <div id="errorToast" class="toast align-items-center text-bg-danger border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body">
                <i class="bi bi-exclamation-triangle me-2"></i>
                <span id="errorMessage"></span>
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>
<script>
    // modal thêm nhanh
    function openThemNhanhModal() {
        const form = document.getElementById('formThemNhanh');
        if (form) {
            form.reset();
            setTimeout(() => {
                const nameInput = document.getElementById('tenKhachHangNhanh');
                if (nameInput) nameInput.focus();
            }, 100);
        }
        const modal = new bootstrap.Modal(document.getElementById('themNhanhModal'));
        modal.show();
    }
    document.getElementById('sdtNhanh')?.addEventListener('input', function(e) {
        let value = e.target.value.replace(/\D/g, '');

        if (value.startsWith('84')) {
            value = '0' + value.substring(2);
        }

        if (value.length > 10) {
            value = value.substring(0, 10);
        }

        e.target.value = value;
    });

    // Validate form khi submit
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.getElementById('formThemNhanh');
        if (form) {
            form.addEventListener('submit', function(e) {
                // Reset trạng thái
                this.querySelectorAll('.is-invalid').forEach(el => {
                    el.classList.remove('is-invalid');
                });

                let isValid = true;

                // Validate tên
                const tenKH = document.getElementById('tenKhachHangNhanh').value.trim();
                if (!tenKH) {
                    document.getElementById('tenKhachHangNhanh').classList.add('is-invalid');
                    isValid = false;
                }

                // Validate email
                const email = document.getElementById('emailNhanh').value.trim();
                const emailRegex = /^[A-Za-z0-9+_.-]+@(.+)$/;

                if (!email) {
                    document.getElementById('emailNhanh').classList.add('is-invalid');
                    document.getElementById('emailNhanh').nextElementSibling.textContent =
                        'Vui lòng nhập email';
                    isValid = false;
                } else if (!emailRegex.test(email)) {
                    document.getElementById('emailNhanh').classList.add('is-invalid');
                    document.getElementById('emailNhanh').nextElementSibling.textContent =
                        'Email không hợp lệ';
                    isValid = false;
                }

                if (!isValid) {
                    e.preventDefault();
                    e.stopPropagation();
                }
            });
        }
    });

    //JS xac nhan
    function confirmPurchase() {
        // Lấy tên khách hàng
        const tenKhachHang = "${tenKhachHang}";
        const tongTien = document.getElementById('tongTien').value;
        const phiVanChuyen = document.getElementById('phiVanChuyen').value || 0;
        const tienKhachDua = document.getElementById('tienKhachDua').value;
        const tienThua = document.getElementById('tienThua').value;
        const isShipping = document.getElementById('toggleSwitch').checked;

        // Format số tiền
        const formattedTongTien = parseFloat(tongTien).toLocaleString('vi-VN') + ' Đ';
        const formattedTienKhachDua = parseFloat(tienKhachDua).toLocaleString('vi-VN') + ' Đ';

        // Tạo thông báo confirm
        let message = `XÁC NHẬN THANH TOÁN\n\n`;
        message += `Khách hàng: ${tenKhachHang}\n`;
        message += `Bạn có chắc chắn muốn thanh toán không?`;
        if (confirm(message)) {
            // Lấy form chính
            const mainForm = document.querySelector('form[action="/ban-hang/xac-nhan-mua-hang"]');

            // Chuẩn bị dữ liệu cho form ẩn
            document.getElementById('hiddenTongTien').value = tongTien;
            document.getElementById('hiddenPhiVanChuyen').value = phiVanChuyen;
            document.getElementById('hiddenIsShippingSelected').value = isShipping;

            // Nếu có giao hàng
            if (isShipping) {
                document.getElementById('hiddenDiaChi').value = mainForm.querySelector('input[name="diaChi"]')?.value || '';
                document.getElementById('hiddenEmail').value = mainForm.querySelector('input[name="email"]')?.value || '';
                document.getElementById('hiddenSdt').value = mainForm.querySelector('input[name="sdt"]')?.value || '';
                document.getElementById('hiddenThanhPho').value = mainForm.querySelector('select[name="thanhPho"]')?.value || '';
                document.getElementById('hiddenTenNguoiNhan').value = mainForm.querySelector('input[name="tenNguoiNhan"]')?.value || '';
            }

            document.getElementById('hiddenVoucher').value = mainForm.querySelector('select[name="voucher"]')?.value || 0;
            document.getElementById('hiddenGhiChu').value = mainForm.querySelector('textarea[name="ghiChu"]')?.value || '';

            // Submit form ẩn ( download PDF)
            document.getElementById('hiddenForm').submit();
        }
    }

</script>
<script>
    // ✅ HÀM KIỂM TRA ĐIỀU KIỆN HIỂN THỊ NÚT THANH TOÁN
    function checkPaymentConditions() {
        const tenKhachHang = "${tenKhachHang}";
        const tongTien = parseFloat(document.getElementById('tongTien')?.value || 0);
        const tienKhachDua = parseFloat(document.getElementById('tienKhachDua')?.value || 0);
        const isShipping = document.getElementById('toggleSwitch')?.checked || false;

        const submitButton = document.getElementById("submitButton");
        const errorMessage = document.getElementById("errorMessage");
        const errorMessage2 = document.getElementById("errorMessage2");

        let errors = [];

        // Kiểm tra 2: Phải có ít nhất 1 sản phẩm (tổng tiền > 0)
        if (tongTien <= 0) {
            errors.push("Vui lòng thêm ít nhất 1 sản phẩm");
        }

        // Kiểm tra 3: Phải nhập tiền khách đưa
        if (tienKhachDua <= 0) {
            errors.push("Vui lòng nhập tiền khách đưa");
        }

        // Kiểm tra 4: Tiền khách đưa phải đủ
        if (tienKhachDua > 0 && tienKhachDua < tongTien) {
            errors.push("Tiền khách đưa chưa đủ");
        }

        // Kiểm tra 5: Nếu chọn giao hàng, phải nhập đầy đủ thông tin
        if (isShipping) {
            const tenNguoiNhan = document.getElementById('tenNguoiNhan')?.value?.trim() || '';
            const sdt = document.getElementById('sdt')?.value?.trim() || '';
            const email = document.querySelector('input[name="email"]')?.value?.trim() || '';
            const thanhPho = document.getElementById('thanhPho')?.value || '';
            const diaChi = document.querySelector('input[name="diaChi"]')?.value?.trim() || '';

            if (!tenNguoiNhan) errors.push("Vui lòng nhập tên người nhận");
            if (!sdt) errors.push("Vui lòng nhập số điện thoại");
            else if (!/^0\d{9}$/.test(sdt)) errors.push("Số điện thoại không hợp lệ");
            if (!email) errors.push("Vui lòng nhập email");
            else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) errors.push("Email không hợp lệ");
            if (!thanhPho) errors.push("Vui lòng chọn Tỉnh/Thành phố");
            if (!diaChi) errors.push("Vui lòng nhập địa chỉ cụ thể");
        }

        // Hiển thị lỗi hoặc cho phép thanh toán
        if (errors.length > 0) {
            errorMessage.innerHTML = errors.join("<br>");
            errorMessage2.textContent = "";
            submitButton.style.display = "none";
            submitButton.disabled = true;
            return false;
        } else {
            errorMessage.textContent = "";
            errorMessage2.textContent = "";
            submitButton.style.display = "inline-block";
            submitButton.disabled = false;
            return true;
        }
    }

    // ✅ HÀM XÁC NHẬN THANH TOÁN
    function confirmPurchase() {
        // Kiểm tra lại lần cuối trước khi confirm
        if (!checkPaymentConditions()) {
            alert('Vui lòng kiểm tra lại thông tin thanh toán!');
            return false;
        }

        const tenKhachHang = "${tenKhachHang}";
        const tongTien = document.getElementById('tongTien').value;
        const phiVanChuyen = document.getElementById('phiVanChuyen').value || 0;
        const tienKhachDua = document.getElementById('tienKhachDua').value;
        const isShipping = document.getElementById('toggleSwitch').checked;

        const formattedTongTien = parseFloat(tongTien).toLocaleString('vi-VN') + ' đ';
        const formattedTienKhachDua = parseFloat(tienKhachDua).toLocaleString('vi-VN') + ' đ';

        let message = `XÁC NHẬN THANH TOÁN\n\n`;
        message += `Khách hàng: ${tenKhachHang}\n`;
        message += `Tổng tiền: ${formattedTongTien}\n`;
        message += `Tiền khách đưa: ${formattedTienKhachDua}\n`;
        message += `\nBạn có chắc chắn muốn thanh toán không?`;

        if (confirm(message)) {
            const mainForm = document.querySelector('form[action="/ban-hang/xac-nhan-mua-hang"]');

            document.getElementById('hiddenTongTien').value = tongTien;
            document.getElementById('hiddenPhiVanChuyen').value = phiVanChuyen;
            document.getElementById('hiddenIsShippingSelected').value = isShipping;

            if (isShipping) {
                document.getElementById('hiddenDiaChi').value = mainForm.querySelector('input[name="diaChi"]')?.value || '';
                document.getElementById('hiddenEmail').value = mainForm.querySelector('input[name="email"]')?.value || '';
                document.getElementById('hiddenSdt').value = mainForm.querySelector('input[name="sdt"]')?.value || '';
                document.getElementById('hiddenThanhPho').value = mainForm.querySelector('select[name="thanhPho"]')?.value || '';
                document.getElementById('hiddenTenNguoiNhan').value = mainForm.querySelector('input[name="tenNguoiNhan"]')?.value || '';
            } else {
                // Nếu không giao hàng, set giá trị mặc định
                document.getElementById('hiddenDiaChi').value = '...';
                document.getElementById('hiddenEmail').value = '...';
                document.getElementById('hiddenSdt').value = '...';
                document.getElementById('hiddenThanhPho').value = '';
                document.getElementById('hiddenTenNguoiNhan').value = '';
            }

            document.getElementById('hiddenVoucher').value = mainForm.querySelector('select[name="voucher"]')?.value || 0;
            document.getElementById('hiddenGhiChu').value = mainForm.querySelector('textarea[name="ghiChu"]')?.value || '';

            document.getElementById('hiddenForm').submit();
        }
    }

    // ✅ GỌI HÀM KIỂM TRA KHI CÓ THAY ĐỔI
    document.addEventListener("DOMContentLoaded", function() {
        checkPaymentConditions();

        // Lắng nghe sự kiện thay đổi
        const tienKhachDuaInput = document.getElementById('tienKhachDua');
        if (tienKhachDuaInput) {
            tienKhachDuaInput.addEventListener('input', checkPaymentConditions);
        }

        const toggleSwitch = document.getElementById('toggleSwitch');
        if (toggleSwitch) {
            toggleSwitch.addEventListener('change', checkPaymentConditions);
        }

        // Lắng nghe tất cả input trong form giao hàng
        const shippingInputs = document.querySelectorAll('#optionalFields input, #optionalFields select');
        shippingInputs.forEach(input => {
            input.addEventListener('input', checkPaymentConditions);
            input.addEventListener('change', checkPaymentConditions);
        });
    });

    // ✅ CẬP NHẬT LẠI HÀM calculateChange
    function calculateChange() {
        const tongTien = parseFloat(document.getElementById("tongTien").value) || 0;
        const tienKhachDuaInput = document.getElementById("tienKhachDua");

        let value = tienKhachDuaInput.value.replace(/\D/g, '');

        if (value.length > 10) {
            value = value.slice(0, 10);
        }

        tienKhachDuaInput.value = value;

        if (value === '') {
            document.getElementById("tienThua").value = '';
            checkPaymentConditions(); // Gọi hàm kiểm tra
            return;
        }

        const tienKhachDua = parseFloat(value);
        const tienThua = tienKhachDua - tongTien;

        if (tienThua < 0) {
            document.getElementById("tienThua").value = "Chưa đủ tiền!";
        } else {
            document.getElementById("tienThua").value = tienThua.toLocaleString("vi-VN") + " đ";
        }

        checkPaymentConditions(); // Gọi hàm kiểm tra
    }
</script>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        // Kiểm tra nếu có tham số errorModal=themNhanh trong URL
        const urlParams = new URLSearchParams(window.location.search);
        const errorModal = urlParams.get('errorModal');

        // Nếu có thông báo lỗi từ flash attribute VÀ errorModal=themNhanh
        const hasError = "${not empty errorMessageThemNhanh}" === "true";

        if (hasError && errorModal === 'themNhanh') {
            // Đóng modal tìm kiếm khách hàng nếu đang mở
            const modalKhachHang = bootstrap.Modal.getInstance(document.getElementById('ModalKhachHang'));
            if (modalKhachHang) {
                modalKhachHang.hide();
            }

            // Mở modal thêm nhanh
            setTimeout(function() {
                const themNhanhModal = new bootstrap.Modal(document.getElementById('themNhanhModal'));
                themNhanhModal.show();

                // Điền lại dữ liệu vào form
                const formData = {
                    tenKhachHang: "${formDataThemNhanh != null ? formDataThemNhanh.tenKhachHang : ''}",
                    sdt: "${formDataThemNhanh != null ? formDataThemNhanh.sdt : ''}"
                };

                if (document.getElementById('tenKhachHangNhanh')) {
                    document.getElementById('tenKhachHangNhanh').value = formData.tenKhachHang;
                }
                if (document.getElementById('sdtNhanh')) {
                    document.getElementById('sdtNhanh').value = formData.sdt;
                }
            }, 300);
        }
    });
</script>
<c:if test="${not empty successMessage}">
    <script>
        alert("${successMessage}");

        window.open(
            "/ban-hang/download-hoa-don?idHoaDon=${hoaDonId}",
            "_blank"
        );
    </script>
</c:if>

</body>
</html>
