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
    <style>
        .doanh-thu-box {
            border: 1px solid black;
            border-radius: 10px;
            width: 20%; /* 1/4 chiều rộng trang */
            margin-right: 5%;
            height: 150px;
            border: 1px solid #ccc;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 20px;
            font-weight: bold;
            text-align: center;
        }
        .form-doanh-thu{
        }

        .btn-doanh-thu {
            /*margin-left: 250px;*/
            display: flex;
            gap: 10px; /* Khoảng cách giữa các nút */
        }

        .btn-doanh-thu button {
            padding: 10px 20px; /* Khoảng cách bên trong nút */
            border: 1px solid #ccc; /* Đường viền cho nút */
            border-radius: 5px; /* Bo tròn góc của nút */
            background-color: #f1f1f1; /* Màu nền cho nút */
            cursor: pointer; /* Hiển thị con trỏ chuột khi di chuột qua nút */
            transition: background-color 0.3s ease; /* Hiệu ứng khi hover */
        }

        .btn-doanh-thu button:hover {
            background-color: #007bff; /* Màu nền khi hover */
            color: white; /* Màu chữ khi hover */
        }

        .btn-doanh-thu button:focus {
            outline: none; /* Loại bỏ viền khi nút được focus */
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
            /*display: flex;*/
            /*height: 100vh;*/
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
    </style>
</head>
<body>
<!-- Sidebar -->

<!-- Thanh bên trái -->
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

    <!-- Menu chính -->
    <div class="menu-section">
        <div class="menu-title">Thống kê</div>
        <ul class="menu">
            <li class="active"><a href="/thong-ke/thong-ke"><i class="fa-solid fa-chart-line"></i> <span>Doanh thu</span></a></li>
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
                    <span>Quản lý Sản Phẩm</span>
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

<%--<!-- Navbar -->--%>
<%--<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">--%>
<%--    <div class="container-fluid">--%>
<%--        <span class="sidebar-toggler text-white me-3" onclick="toggleSidebar()">&#9776;</span>--%>
<%--        <a class="navbar-brand" href="#">Lifestyle</a>--%>
<%--        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"--%>
<%--                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">--%>
<%--            <span class="navbar-toggler-icon"></span>--%>
<%--        </button>--%>
<%--        <div class="collapse navbar-collapse" id="navbarNav">--%>
<%--            <ul class="navbar-nav ms-auto">--%>
<%--                <li class="nav-item" style="margin-top: 10px ; margin-right: 20px; color: white">--%>
<%--                    <a class="nav-link" href="#">--%>
<%--                        <p>Xin chào, ${sessionScope.userEmail}</p></a>--%>
<%--                </li>--%>
<%--                &lt;%&ndash;                <li class="nav-item" style="margin-top: 10px">&ndash;%&gt;--%>
<%--                &lt;%&ndash;                    <a class="nav-link" href="#">Giỏ hàng</a>&ndash;%&gt;--%>
<%--                &lt;%&ndash;                </li>&ndash;%&gt;--%>
<%--            </ul>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</nav>--%>

<!-- Main Content -->
<div class="main-content"id="content">
    <div class="navbar">
        <span>Thống kê</span>
    </div>
    <div class="content">

<div style="display: flex;" class="form-doanh-thu">
    <div class="doanh-thu-box" style="background-color: limegreen">
        Doanh thu năm ${currentYear}
        <br>
        <fmt:formatNumber value="${tongTienTheoNam != null ? tongTienTheoNam : 0}" type="number" groupingUsed="true" /> Đ
    </div>

    <div class="doanh-thu-box" style="background-color: yellowgreen">
        Đơn hàng hoàn thành
        <br>
        ${donHangHoanThanh != null ? donHangHoanThanh : 0}
    </div>

    <div class="doanh-thu-box" style="background-color: #007bff">
        Đơn hàng đang giao
        <br>
        ${donHangDangGiao != null ? donHangDangGiao : 0}
    </div>

    <div class="doanh-thu-box" style="background-color: orangered">
        Đơn hàng bị hủy
        <br>
        ${donHangBiHuy != null ? donHangBiHuy : 0}
    </div>

</div>
<br>
<div class="btn-doanh-thu">
    <form action="/thong-ke/thong-ke">
        <button type="submit" class="btn btn-secondary" disabled>Năm hiện tại</button>
    </form>
    <form action="/thong-ke/thang-nay" method="get">
        <input type="hidden" id="currentMonth" name="month">
        <button type="submit">Tháng hiện tại</button>
    </form>

    <form action="/thong-ke/hom-nay">
        <button type="submit">Hôm nay</button>
    </form>

</div>
<br>
<br>
<br>
<br>
<br>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biểu đồ Cột - Chart.js</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: white;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }
        canvas {
            width: 100%;
            height: 400px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 style="text-align: center;">Biểu đồ thống kê doanh thu năm ${currentYear}</h2>
    <canvas id="barChart"></canvas>
</div>


<script th:inline="javascript">

    document.addEventListener("DOMContentLoaded", function() {
        // Lấy tháng hiện tại
        var currentMonth = new Date().getMonth() + 1;

        // Gán tháng hiện tại vào trường input ẩn
        document.getElementById("currentMonth").value = currentMonth;


        // Lấy ngày hôm nay
        var today = new Date();

    });
    // Nhãn tháng
    var labels = [
        'Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4',
        'Tháng 5', 'Tháng 6', 'Tháng 7', 'Tháng 8',
        'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12'
    ];

    // Truyền dữ liệu tổng tiền theo tháng từ backend vào JavaScript
    var data = ${tongTienTheoThang};

    // Kiểm tra dữ liệu được truyền
    console.log("Dữ liệu từ backend:", data);

    // Tạo biểu đồ
    var ctx = document.getElementById('barChart').getContext('2d');
    var myChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Tổng tiền theo tháng',
                data: data,
                backgroundColor: 'rgba(54, 162, 235, 0.2)',
                borderColor: 'rgba(54, 162, 235, 1)',
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            scales: {
                y: {
                    beginAtZero: true
                }
            }
        }
    });
</script>
<!-- Thống kê sản phẩm trong năm -->
<div class="stats-container" style="margin-top: 30px;">
    <h3 class="mb-4"><i class="fas fa-chart-bar"></i> Thống kê sản phẩm trong năm ${currentYear}</h3>

    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card text-white bg-success mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="fas fa-shopping-cart"></i> Tổng đơn hàng</h5>
                    <p class="card-text display-6">${totalOrdersYear}</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-info mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="fas fa-box"></i> Tổng sản phẩm bán</h5>
                    <p class="card-text display-6">${totalProductsSoldYear}</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-warning mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="fas fa-crown"></i> Top sản phẩm</h5>
                    <p class="card-text display-6">${topSellingProductsYear.size()}</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Danh sách sản phẩm bán chạy trong năm -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">
                <i class="fas fa-fire"></i> Top Sản Phẩm Bán Chạy Năm ${currentYear}
            </h4>
        </div>
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty topSellingProductsYear}">
                    <div class="table-responsive">
                        <table class="table table-hover table-striped">
                            <thead class="table-light">
                            <tr>
                                <th>#</th>
                                <th>Sản phẩm</th>
                                <th>Phân loại</th>
                                <th>Tồn kho</th>
                                <th>Đã bán</th>
                                <th>Giá bán</th>
                                <th>Trạng thái</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="product" items="${topSellingProductsYear}" varStatus="loop">
                                <tr>
                                    <td>
                                        <div class="rank-badge ${loop.index == 0 ? 'rank-1' :
                                                loop.index == 1 ? 'rank-2' :
                                                loop.index == 2 ? 'rank-3' : 'rank-other'}">
                                                ${loop.index + 1}
                                        </div>
                                    </td>
                                    <td>
                                        <strong>${product.tenSanPham}</strong>
                                        <br>
                                        <small class="text-muted">ID: ${product.id}</small>
                                    </td>
                                    <td>
                                        <div>
                                            <span class="badge bg-light text-dark me-1">
                                                    ${product.mauSac}
                                            </span>
                                            <span class="badge bg-secondary">
                                                    ${product.kichCo}
                                            </span>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge ${product.soLuongTon <= 5 ? 'bg-danger' :
                                                product.soLuongTon <= 10 ? 'bg-warning' : 'bg-success'}">
                                                ${product.soLuongTon}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-shopping-bag me-2 text-primary"></i>
                                            <span class="fw-bold">${product.totalSold}</span>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="text-success fw-bold">
                                            <i class="fas fa-money-bill-wave me-2"></i>
                                                ${product.formattedRevenue}
                                        </div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${product.soLuongTon == 0}">
                                                <span class="badge bg-danger"><i class="fas fa-times-circle me-1"></i>Hết hàng</span>
                                            </c:when>
                                            <c:when test="${product.soLuongTon <= 5}">
                                                <span class="badge bg-warning"><i class="fas fa-exclamation-triangle me-1"></i>Sắp hết</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success"><i class="fas fa-check-circle me-1"></i>Còn hàng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                            <tfoot class="table-light">
                            <tr>
                                <td colspan="7" class="text-end">
                                    <small class="text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Hiển thị ${topSellingProductsYear.size()} sản phẩm bán chạy nhất trong năm
                                    </small>
                                </td>
                            </tr>
                            </tfoot>
                        </table>
                    </div>

                    <!-- Biểu đồ phân bố -->
                    <div class="row mt-4">
                        <div class="col-md-8">
                            <div class="card">
                                <div class="card-header bg-info text-white">
                                    <h5 class="mb-0"><i class="fas fa-chart-pie"></i> Phân bố sản phẩm bán chạy năm ${currentYear}</h5>
                                </div>
                                <div class="card-body">
                                    <canvas id="pieChartYear"></canvas>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-header bg-warning text-white">
                                    <h5 class="mb-0"><i class="fas fa-info-circle"></i> Thông tin thống kê</h5>
                                </div>
                                <div class="card-body">
                                    <h6>Tổng tiền các top sản phẩm:</h6>
                                    <c:set var="totalRevenueYear" value="0" />
                                    <c:forEach var="product" items="${topSellingProductsYear}">
                                        <c:set var="totalRevenueYear" value="${totalRevenueYear + product.totalRevenue}" />
                                    </c:forEach>
                                    <h3 class="text-success">
                                        <fmt:formatNumber value="${totalRevenueYear}" type="number" maxFractionDigits="0" /> Đ
                                    </h3>
                                    <hr>
                                    <h6>Sản phẩm bán chạy nhất năm:</h6>
                                    <c:if test="${not empty topSellingProductsYear}">
                                        <p class="fw-bold">${topSellingProductsYear[0].tenSanPham}</p>
                                        <p class="text-muted">Đã bán: ${topSellingProductsYear[0].totalSold} sản phẩm</p>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>

                </c:when>
                <c:otherwise>
                    <div class="text-center py-5">
                        <i class="fas fa-shopping-cart fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">Không có sản phẩm bán chạy trong năm</h4>
                        <p class="text-muted">Chưa có đơn hàng nào được hoàn thành trong năm ${currentYear}.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<script>
    // Biểu đồ tròn cho thống kê năm
    document.addEventListener("DOMContentLoaded", function() {
        const productDataYear = [];

        // Thu thập dữ liệu từ JSTL cho năm
        <c:forEach var="product" items="${topSellingProductsYear}" varStatus="loop">
        productDataYear.push({
            name: "${product.tenSanPham}",
            sold: ${product.totalSold},
            revenue: ${product.totalRevenue}
        });
        </c:forEach>

        if (productDataYear.length > 0) {
            const ctxPieYear = document.getElementById('pieChartYear').getContext('2d');

            // Tạo mảng màu sắc
            const backgroundColors = [
                '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0',
                '#9966FF', '#FF9F40', '#FF6384', '#C9CBCF',
                '#4BC0C0', '#FFCE56'
            ];

            // Tính tổng số sản phẩm đã bán
            let totalSoldYear = 0;
            for (let i = 0; i < productDataYear.length; i++) {
                totalSoldYear += productDataYear[i].sold;
            }

            // Chuẩn bị dữ liệu cho biểu đồ
            const labelsYear = [];
            const dataYear = [];

            for (let i = 0; i < productDataYear.length; i++) {
                const product = productDataYear[i];
                labelsYear.push(product.name.length > 15 ?
                    product.name.substring(0, 15) + '...' : product.name);
                dataYear.push(product.sold);
            }

            const pieChartYear = new Chart(ctxPieYear, {
                type: 'pie',
                data: {
                    labels: labelsYear,
                    datasets: [{
                        data: dataYear,
                        backgroundColor: backgroundColors.slice(0, productDataYear.length),
                        hoverBackgroundColor: backgroundColors.slice(0, productDataYear.length),
                        borderWidth: 2,
                        borderColor: '#fff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            position: 'right',
                            labels: {
                                padding: 20,
                                usePointStyle: true,
                                pointStyle: 'circle'
                            }
                        },
                        tooltip: {
                            callbacks: {
                                label: function(context) {
                                    const label = context.label || '';
                                    const value = context.raw || 0;
                                    const percentage = totalSoldYear > 0 ?
                                        Math.round((value / totalSoldYear) * 100) : 0;
                                    const product = productDataYear[context.dataIndex];
                                    const revenue = new Intl.NumberFormat('vi-VN').format(product.revenue);
                                    return label + ': ' + value + ' (' + percentage + '%) - ' + revenue + ' Đ';
                                }
                            }
                        }
                    }
                }
            });
        }
    });
</script>


</body>
</html>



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

    // Tooltip
    document.addEventListener("DOMContentLoaded", function () {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });

    function resetForm() {
        document.querySelector('input[name="maNV"]').value = '';

        window.location.href = '/nhan-vien/index';
    }
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
