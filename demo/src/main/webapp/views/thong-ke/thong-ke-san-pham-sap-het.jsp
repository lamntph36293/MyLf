<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OMEN - Sản phẩm sắp hết</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Thêm SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* Copy toàn bộ CSS từ file thong-ke.jsp */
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
            overflow: hidden;
        }

        .sidebar {
            width: 280px;
            background-color: white;
            color: black;
            display: flex;
            flex-direction: column;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            position: fixed;
            top: 0;
            bottom: 0;
            left: 0;
            z-index: 1000;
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
            margin-left: 280px;
            transition: margin-left 0.3s ease;
            flex: 1;
            padding: 20px;
            background-color: #f8f9fa;
            overflow-y: auto;
            height: 100vh;
        }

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
            color: #666;
        }

        .welcome strong {
            display: block;
            font-size: 16px;
            color: #333;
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
            color: #000;
        }

        .menu a:hover, .menu .active a {
            background-color: #e6f7ff;
            color: #004d99;
        }

        .menu a:hover i {
            color: #004d99;
        }

        .toggle-menu {
            background-color: transparent;
            border: none;
            color: #666;
            font-size: 20px;
            cursor: pointer;
            margin-left: auto;
        }

        .navbar {
            background-color: #fff;
            border-bottom: 1px solid #ddd;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .navbar span {
            font-size: 18px;
            font-weight: bold;
        }

        .content {
            background-color: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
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

        /* CSS mới cho trang sản phẩm sắp hết */
        .summary-box {
            border: none;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            text-align: center;
            background: linear-gradient(135deg, #ff6b6b, #ee5a52);
            color: white;
            box-shadow: 0 4px 15px rgba(238, 90, 82, 0.3);
        }

        .summary-box h4 {
            color: white;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .summary-box .count {
            font-size: 3rem;
            font-weight: bold;
            margin: 10px 0;
        }

        .summary-box p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 0;
        }

        .btn-doanh-thu {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
        }

        .btn-doanh-thu .btn {
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-doanh-thu .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .btn-doanh-thu .btn-primary {
            background-color: #ee5a52;
            border-color: #ee5a52;
        }

        .btn-doanh-thu .btn-primary:hover {
            background-color: #d84c44;
            border-color: #d84c44;
        }

        .btn-doanh-thu .btn-secondary {
            background-color: #6c757d;
            border-color: #6c757d;
        }

        .table-responsive {
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .table {
            margin-bottom: 0;
        }

        .table th {
            background-color: #f8f9fa;
            font-weight: 600;
            padding: 15px;
            border-bottom: 2px solid #dee2e6;
        }

        .table td {
            padding: 15px;
            vertical-align: middle;
        }

        .table-warning {
            background-color: #fff9e6 !important;
        }

        .table-danger {
            background-color: #ffe6e6 !important;
        }

        .stock-indicator {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            margin-left: 10px;
        }

        .stock-critical {
            background-color: #dc3545;
            color: white;
        }

        .stock-low {
            background-color: #ffc107;
            color: #212529;
        }

        .btn-add-stock {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .btn-add-stock:hover {
            background-color: #218838;
            color: white;
            text-decoration: none;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(40, 167, 69, 0.3);
        }

        .product-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #dee2e6;
            background-color: #f8f9fa;
            padding: 2px;
        }

        .pagination-container {
            display: flex;
            justify-content: center;
            margin-top: 30px;
        }

        .pagination {
            display: flex;
            gap: 5px;
        }

        .pagination a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            text-decoration: none;
            color: #495057;
            border: 1px solid #dee2e6;
            border-radius: 6px;
            background-color: #fff;
            transition: all 0.3s ease;
        }

        .pagination a:hover {
            background-color: #ee5a52;
            color: white;
            border-color: #ee5a52;
            transform: translateY(-2px);
        }

        .pagination .active {
            background-color: #ee5a52;
            color: white;
            border-color: #ee5a52;
        }

        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease;
            height: 100%;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card-body {
            padding: 1.5rem;
        }

        .card-title {
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }

        .card-text {
            font-size: 1.25rem;
            font-weight: 600;
        }

        .badge {
            padding: 6px 12px;
            font-weight: 500;
            border-radius: 6px;
        }

        .alert {
            border-radius: 8px;
            border: none;
            padding: 20px;
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
        }

        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.7; }
            100% { opacity: 1; }
        }

        .table-danger {
            animation: pulse 2s infinite;
        }

        /* CSS mới cho modal */
        .modal-content {
            border-radius: 12px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .modal-header {
            background: linear-gradient(135deg, #ee5a52, #ff6b6b);
            color: white;
            border-radius: 12px 12px 0 0;
            padding: 1.5rem;
        }

        .modal-header .btn-close {
            filter: brightness(0) invert(1);
            opacity: 0.8;
        }

        .modal-body {
            padding: 1.5rem;
        }

        .modal-footer {
            border-top: 1px solid #dee2e6;
            padding: 1rem 1.5rem;
        }

        .form-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 0.5rem;
        }

        .form-control:focus {
            border-color: #ee5a52;
            box-shadow: 0 0 0 0.25rem rgba(238, 90, 82, 0.25);
        }

        .fa-spinner {
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                position: relative;
                height: auto;
            }

            .main-content {
                margin-left: 0;
                height: auto;
            }

            .btn-doanh-thu {
                flex-wrap: wrap;
            }

            .summary-box .count {
                font-size: 2.5rem;
            }

            .table th, .table td {
                padding: 10px;
                font-size: 0.9rem;
            }

            table-dark {
                background-color: #f8f9fa !important;
                color: #6c757d;
            }

            .stock-out {
                background-color: #6c757d;
                color: white;
            }

            .stock-critical {
                background-color: #dc3545;
                color: white;
            }

            .stock-low {
                background-color: #ffc107;
                color: #212529;
            }

            /* cho sản phẩm sắp hết (1-2), không dùng cho hết hàng */
            .table-danger {
                animation: pulse 2s infinite;
            }
        }
    </style>
</head>
<body>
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
        <div class="menu-title">Main</div>
        <ul class="menu">
            <li><a href="/thong-ke/thong-ke"><i class="fa-solid fa-chart-line"></i> <span>Thống kê</span></a></li>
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
        <div class="menu-title">Thống kê</div>
        <ul class="menu">
            <li><a href="/thong-ke/thong-ke"><i class="fa-solid fa-chart-line"></i> <span>Doanh thu</span></a></li>
            <li class="active"><a href="/thong-ke/san-pham-sap-het"><i class="fa-solid fa-boxes-stacked"></i> <span>Sản phẩm sắp hết</span></a></li>
        </ul>
    </div>

    <div class="menu-section">
        <div class="menu-title">Account</div>
        <ul class="menu">
            <li><a href="/dang-nhap/logout"><i class="fas fa-sign-out-alt"></i> <span>Đăng Xuất</span></a></li>
        </ul>
    </div>
</div>

<!-- Modal cho cập nhật số lượng -->
<div class="modal fade" id="updateStockModal" tabindex="-1" aria-labelledby="updateStockModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="updateStockModalLabel">
                    <i class="fas fa-boxes me-2"></i> Bổ sung số lượng sản phẩm
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="updateStockForm">
                    <input type="hidden" id="productId" name="productId">
                    <input type="hidden" id="minQuantity" name="minQuantity">

                    <div class="mb-3">
                        <label for="productInfo" class="form-label">Sản phẩm</label>
                        <input type="text" class="form-control" id="productInfo" readonly style="background-color: #f8f9fa;">
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="currentQuantity" class="form-label">Số lượng hiện tại</label>
                            <input type="text" class="form-control" id="currentQuantity" readonly style="background-color: #f8f9fa;">
                        </div>
                        <div class="col-md-6">
                            <label for="newQuantity" class="form-label">Số lượng mới <span class="text-danger">*</span></label>
                            <input type="number"
                                   class="form-control"
                                   id="newQuantity"
                                   name="newQuantity"
                                   min="0"
                                   required
                                   placeholder="Nhập số lượng mới">
                            <div class="invalid-feedback" id="quantityError">
                                Số lượng mới phải lớn hơn hoặc bằng số lượng hiện tại!
                            </div>
                            <div class="form-text">
                                <i class="fas fa-info-circle text-info"></i>
                                Số lượng mới phải ≥ <span id="minQuantityDisplay" class="fw-bold">0</span>
                            </div>
                        </div>
                    </div>

                    <div class="alert alert-info">
                        <i class="fas fa-info-circle me-2"></i>
                        Chỉ được nhập số lượng lớn hơn hoặc bằng số lượng hiện tại
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i> Hủy
                </button>
                <button type="button" class="btn btn-primary" id="saveStockBtn" disabled>
                    <i class="fas fa-save me-2"></i> Lưu thay đổi
                </button>
            </div>
        </div>
    </div>
</div>

<div class="main-content" id="content">
    <div class="navbar">
        <span>Sản phẩm sắp hết hàng</span>
        <div>
            <a href="/thong-ke/thong-ke" class="btn btn-secondary">
                <i class="fas fa-arrow-left me-2"></i> Quay lại thống kê
            </a>
        </div>
    </div>

    <div class="content">
        <div class="summary-box">
            <h4><i class="fas fa-exclamation-triangle me-2"></i> Hàng trong kho sắp hết</h4>
            <div class="count">${totalProducts}</div>
        </div>

        <!-- Filter buttons -->
        <div class="btn-doanh-thu">
            <a href="/thong-ke/thong-ke" class="btn btn-secondary">
                <i class="fas fa-chart-line me-2"></i> Thống kê doanh thu
            </a>
            <a href="/thong-ke/san-pham-sap-het" class="btn btn-primary">
                <i class="fas fa-boxes-stacked me-2"></i> Sản phẩm sắp hết
            </a>
        </div>

        <!-- Products table -->
        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-light">
                <tr>
                    <th width="50">STT</th>
                    <th width="80">Ảnh</th>
                    <th>Mã SPCT</th>
                    <th>Tên sản phẩm</th>
                    <th>Màu sắc</th>
                    <th>Kích cỡ</th>
                    <th width="150">Số lượng tồn</th>
                    <th width="120">Trạng thái</th>
                    <th width="150">Thao tác</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${sanPhamSapHet.content}" var="spct" varStatus="loop">
                    <c:choose>
                        <c:when test="${spct.so_luong_ton == 0}">
                            <tr class="table-dark">
                        </c:when>
                        <c:when test="${spct.so_luong_ton < 20}">
                            <tr class="table-danger">
                        </c:when>
                        <c:otherwise>
                            <tr class="table-warning">
                        </c:otherwise>
                    </c:choose>
                    <td><strong>${loop.index + 1}</strong></td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty spct.anhChinh}">
                                <img src="${spct.anhChinh}" alt="Product" class="product-image">
                            </c:when>
                            <c:otherwise>
                                <img src="/uploads/sanpham/default.jpg" alt="No image" class="product-image">
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td><code>${spct.ma_spct}</code></td>
                    <td>${spct.sanPham.ten}</td>
                    <td>
            <span class="badge" style="background-color: #e9ecef; color: #495057;">
                    ${spct.mauSac.ten_mau_sac}
            </span>
                    </td>
                    <td>
            <span class="badge" style="background-color: #dee2e6; color: #495057;">
                    ${spct.kichCo.ten_kich_co}
            </span>
                    </td>
                    <td>
                        <div class="d-flex align-items-center">
                            <span class="fw-bold fs-5 me-2" id="quantity-${spct.id_san_pham_ct}">${spct.so_luong_ton}</span>
                            <span class="stock-indicator
    ${spct.so_luong_ton == 0 ? 'stock-out' :
     (spct.so_luong_ton < 20 ? 'stock-critical' : 'stock-low')}">
    <c:choose>
        <c:when test="${spct.so_luong_ton == 0}">
            <i class="fas fa-times-circle me-1"></i> Hết hàng
        </c:when>
        <c:when test="${spct.so_luong_ton < 20}">
            <i class="fas fa-exclamation-circle me-1"></i> Sắp hết
        </c:when>
        <c:otherwise>
            <i class="fas fa-exclamation-triangle me-1"></i> Còn ít
        </c:otherwise>
    </c:choose>
</span>
                        </div>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${spct.so_luong_ton == 0}">
                    <span class="badge bg-dark">
                        <i class="fas fa-ban me-1"></i> Hết hàng
                    </span>
                            </c:when>
                            <c:when test="${spct.so_luong_ton > 0}">
                    <span class="badge bg-success">
                        <i class="fas fa-check me-1"></i> Còn hàng
                    </span>
                            </c:when>
                        </c:choose>
                    </td>
                    <td>
                        <button type="button"
                                class="btn-add-stock btn-add-stock-modal"
                                data-product-id="${spct.id_san_pham_ct}"
                                data-product-code="${spct.ma_spct}"
                                data-product-name="${spct.sanPham.ten}"
                                data-color="${spct.mauSac.ten_mau_sac}"
                                data-size="${spct.kichCo.ten_kich_co}"
                                data-current-quantity="${spct.so_luong_ton}"
                                title="Bổ sung hàng cho sản phẩm này">
                            <i class="fas fa-plus-circle"></i> Bổ sung
                        </button>
                    </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty sanPhamSapHet.content}">
                    <tr>
                        <td colspan="9">
                            <div class="alert alert-success text-center py-4">
                                <i class="fas fa-check-circle fa-2x mb-3"></i>
                                <h5 class="mb-2">Không có sản phẩm nào sắp hết hàng!</h5>
                            </div>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <c:if test="${sanPhamSapHet.totalPages > 1}">
            <div class="pagination-container">
                <div class="pagination">
                    <c:if test="${currentPage > 0}">
                        <a href="?page=${currentPage - 1}" title="Trang trước">
                            <i class="fas fa-chevron-left"></i>
                        </a>
                    </c:if>

                    <c:forEach begin="0" end="${sanPhamSapHet.totalPages - 1}" var="i">
                        <c:choose>
                            <c:when test="${i == currentPage}">
                                <a href="?page=${i}" class="active">${i + 1}</a>
                            </c:when>
                            <c:otherwise>
                                <a href="?page=${i}">${i + 1}</a>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>

                    <c:if test="${currentPage < sanPhamSapHet.totalPages - 1}">
                        <a href="?page=${currentPage + 1}" title="Trang sau">
                            <i class="fas fa-chevron-right"></i>
                        </a>
                    </c:if>
                </div>
            </div>
        </c:if>

        <!-- Quick stats -->
        <div class="row mt-4">
            <div class="col-md-3 mb-3">
                <div class="card text-white bg-dark h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-times-circle me-2"></i> Hết hàng
                        </h5>
                        <p class="card-text">
                            <span class="display-6 fw-bold">${outOfStock}</span><br>
                            <small>sản phẩm (0 sản phẩm)</small>
                        </p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="card text-white bg-danger h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-exclamation-circle me-2"></i> Sắp hết
                        </h5>
                        <p class="card-text">
                            <span class="display-6 fw-bold">${criticalStock}</span><br>
                            <small>sản phẩm (1-19 sản phẩm)</small>
                        </p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="card text-white bg-warning h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-exclamation-triangle me-2"></i> Còn ít
                        </h5>
                        <p class="card-text">
                            <span class="display-6 fw-bold">${lowStock}</span><br>
                            <small>sản phẩm (20-29 sản phẩm)</small>
                        </p>
                    </div>
                </div>
            </div>
            <div class="col-md-3 mb-3">
                <div class="card text-white bg-info h-100">
                    <div class="card-body">
                        <h5 class="card-title">
                            <i class="fas fa-history me-2"></i> Cập nhật
                        </h5>
                        <p class="card-text">
                            <small class="opacity-75">Thời gian</small><br>
                            <span class="fs-5">
                        <i class="fas fa-clock me-1"></i>
                        <fmt:formatDate value="<%= new java.util.Date() %>" pattern="HH:mm" />
                    </span><br>
                            <small>
                                <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd/MM/yyyy" />
                            </small>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Sidebar toggle
        const sidebar = document.getElementById('sidebar');
        const content = document.getElementById('content');
        const toggleButton = document.querySelector('.toggle-menu');

        if (toggleButton) {
            toggleButton.addEventListener('click', () => {
                sidebar.classList.toggle('collapsed');
                content.classList.toggle('expanded');
            });
        }

        // Menu dropdown
        const submenuItems = document.querySelectorAll('.has-submenu > a');
        submenuItems.forEach(item => {
            item.addEventListener('click', function(e) {
                e.preventDefault();
                const submenu = this.nextElementSibling;
                const isOpen = submenu.style.display === 'block';

                document.querySelectorAll('.submenu').forEach(sm => {
                    sm.style.display = 'none';
                    sm.parentElement.classList.remove('open');
                });

                if (!isOpen) {
                    submenu.style.display = 'block';
                    this.parentElement.classList.add('open');
                }
            });
        });

        // Modal functionality
        const updateStockModal = new bootstrap.Modal(document.getElementById('updateStockModal'));

// Biến lưu số lượng tối thiểu
        let minQuantity = 0;

// Handle click on "Bổ sung" buttons
        document.querySelectorAll('.btn-add-stock-modal').forEach(button => {
            button.addEventListener('click', function() {
                const productId = this.getAttribute('data-product-id');
                const productCode = this.getAttribute('data-product-code');
                const productName = this.getAttribute('data-product-name');
                const color = this.getAttribute('data-color');
                const size = this.getAttribute('data-size');
                const currentQuantity = parseInt(this.getAttribute('data-current-quantity'));

                // Lưu số lượng hiện tại làm tối thiểu
                minQuantity = currentQuantity;

                // Fill modal với dữ liệu
                document.getElementById('productId').value = productId;
                document.getElementById('minQuantity').value = currentQuantity;
                document.getElementById('productInfo').value =
                    productCode + ' - ' + productName + ' (' + color + ', ' + size + ')';
                document.getElementById('currentQuantity').value = currentQuantity;
                document.getElementById('newQuantity').value = currentQuantity;
                document.getElementById('minQuantityDisplay').textContent = currentQuantity;

                // Reset validation
                document.getElementById('newQuantity').classList.remove('is-invalid');
                document.getElementById('quantityError').style.display = 'none';
                document.getElementById('saveStockBtn').disabled = true;

                // Đặt min cho input
                document.getElementById('newQuantity').min = currentQuantity;

                // Focus vào input
                document.getElementById('newQuantity').focus();
                document.getElementById('newQuantity').select();

                // Show modal
                updateStockModal.show();
            });
        });

// Validate số lượng khi người dùng nhập
        document.getElementById('newQuantity').addEventListener('input', function() {
            validateQuantityInput();
        });

// Validate số lượng khi người dùng thay đổi
        document.getElementById('newQuantity').addEventListener('change', function() {
            validateQuantityInput();
        });

// Hàm validate số lượng
        function validateQuantityInput() {
            const newQuantityInput = document.getElementById('newQuantity');
            const newQuantity = parseInt(newQuantityInput.value) || 0;
            const saveBtn = document.getElementById('saveStockBtn');

            // Reset trạng thái
            newQuantityInput.classList.remove('is-invalid');
            document.getElementById('quantityError').style.display = 'none';

            // Kiểm tra số lượng
            if (newQuantity < minQuantity) {
                newQuantityInput.classList.add('is-invalid');
                document.getElementById('quantityError').style.display = 'block';
                saveBtn.disabled = true;
            } else if (newQuantity === minQuantity) {
                // Nếu số lượng bằng số cũ, disable nút lưu
                saveBtn.disabled = true;
                newQuantityInput.classList.remove('is-invalid');
            } else {
                saveBtn.disabled = false;
                newQuantityInput.classList.remove('is-invalid');
            }
        }

//  save button click
        document.getElementById('saveStockBtn').addEventListener('click', function() {
            const productId = document.getElementById('productId').value;
            const newQuantity = parseInt(document.getElementById('newQuantity').value);
            const currentQuantity = parseInt(document.getElementById('currentQuantity').value);

            // Kiểm tra lần nữa trước khi gửi
            if (newQuantity < currentQuantity) {
                Swal.fire({
                    icon: 'warning',
                    title: 'Số lượng không hợp lệ',
                    text: 'Số lượng mới phải lớn hơn hoặc bằng số lượng hiện tại!',
                    confirmButtonColor: '#ee5a52'
                });
                return;
            }

            // Kiểm tra nếu số lượng không thay đổi
            if (newQuantity === currentQuantity) {
                Swal.fire({
                    icon: 'info',
                    title: 'Không có thay đổi',
                    text: 'Số lượng mới giống với số lượng hiện tại.',
                    confirmButtonColor: '#ee5a52'
                });
                return;
            }


            const saveBtn = this;
            const originalText = saveBtn.innerHTML;
            saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Đang lưu...';
            saveBtn.disabled = true;

            fetch('/thong-ke/update-stock', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'id=' + encodeURIComponent(productId) + '&quantity=' + encodeURIComponent(newQuantity)
            })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        // Upd số lượng trong table
                        const quantityElement = document.getElementById('quantity-' + productId);
                        if (quantityElement) {
                            quantityElement.textContent = newQuantity;

                            // nut upd data attribute for next time
                            const button = document.querySelector('[data-product-id="' + productId + '"]');
                            if (button) {
                                button.setAttribute('data-current-quantity', newQuantity);
                            }
                        }

                        // Dong modal
                        updateStockModal.hide();

                        // Tbao Thah Cong
                        Swal.fire({
                            icon: 'success',
                            title: 'Thành công!',
                            html: ``,
                            confirmButtonColor: '#28a745',
                            timer: 3000,
                            showConfirmButton: true
                        }).then(() => {
                            window.location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Lỗi',
                            text: data.message,
                            confirmButtonColor: '#ee5a52'
                        });
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi kết nối',
                        text: 'Có lỗi xảy ra khi kết nối đến server',
                        confirmButtonColor: '#ee5a52'
                    });
                })
                .finally(() => {
                    // Reset button
                    saveBtn.innerHTML = originalText;
                    saveBtn.disabled = false;
                });
        });

//  Cho phep EnTer
        document.getElementById('newQuantity').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                const saveBtn = document.getElementById('saveStockBtn');
                if (!saveBtn.disabled) {
                    saveBtn.click();
                }
            }
        });


        document.getElementById('newQuantity').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                document.getElementById('saveStockBtn').click();
            }
        });


        setTimeout(function() {
            window.location.reload();
        }, 300000);

        const criticalItems = document.querySelectorAll('.table-danger');
        const outOfStockItems = document.querySelectorAll('.table-dark');

        criticalItems.forEach(item => {
            item.style.animation = 'pulse 2s infinite';
        });

        outOfStockItems.forEach(item => {
            item.style.animation = 'none';
        });
    });
</script>
</body>
</html>