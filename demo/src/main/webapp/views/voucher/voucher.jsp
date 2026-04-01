<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Quản lý voucher</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body, html {
            margin: 0;
            padding: 0;
            width: 100%;
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 99999;
            max-width: 350px;
        }

        .custom-toast {
            min-width: 300px;
            border-left: 4px solid;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            backdrop-filter: blur(10px);
            border-radius: 8px;
            margin-bottom: 10px;
            z-index: 99999;
        }

        .custom-toast.success {
            border-left-color: #28a745;
        }

        .custom-toast.error {
            border-left-color: #dc3545;
        }

        .custom-toast.warning {
            border-left-color: #ffc107;
        }

        .custom-toast.info {
            border-left-color: #17a2b8;
        }

        .custom-toast .toast-header {
            background: rgba(255, 255, 255, 0.95);
            border-bottom: 1px solid rgba(0,0,0,0.125);
            border-radius: 8px 8px 0 0;
        }

        .custom-toast .toast-body {
            background: rgba(255, 255, 255, 0.95);
            font-weight: 500;
            border-radius: 0 0 8px 8px;
        }

        .custom-toast.show {
            animation: slideInRight 0.3s ease;
        }

        .custom-toast.hide {
            animation: slideOutRight 0.3s ease;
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
        .pagination-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 20px;
            position: relative;
        }

        .pagination-settings {
            position: absolute;
            right: 0;
            display: flex;
            align-items: center;
        }

        .pagination {
            display: inline-flex;
            list-style-type: none;
            padding: 0;
            margin: 0;
        }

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

        #recordsPerPage {
            padding: 5px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            background-color: #fff;
            cursor: pointer;
            appearance: none;
        }

        .pagination-container {
            position: relative;
        }

        .modal-content {
            border-radius: 10px;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
<div class="toast-container" id="toastContainer"></div>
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
            <li><a href="/ban-hang/ban-hang"><i class="fas fa-cash-register"></i> <span>Tại Quầy</span></a></li>
            <%--            <li><a href="#"><i class="fas fa-undo"></i> <span>Trả Hàng</span></a></li>--%>
            <li><a href="/hoa-don/hoa-don"><i class="fas fa-file-invoice"></i> <span>Hóa Đơn</span></a></li>
            <li class="has-submenu">
                <a href="#">
                    <i class="fas fa-box"></i>
                    <span>Quản lý Sản Phẩm</span>
                    <i class="fas fa-chevron-down toggle-icon"></i>
                </a>
                <ul class="submenu">
                    <li><a href="/san-pham/index"><i class="fa-solid fa-shirt"></i><span>Sản phẩm</span></a></li>
                    <li><a href="/kich-co/index"><i class="fa-solid fa-ruler"></i><span>Kích cỡ</span></a></li>
                    <li><a href="/mau-sac/index"><i class="fa-solid fa-palette"></i><span>Màu sắc</span></a></li>
                    <li><a href="/thuong-hieu/index"><i class="fa-solid fa-tags"></i><span>Thương hiệu</span></a></li>
                </ul>
            </li>
            <li class="active"><a href="/voucher/voucher"><i class="fa-solid fa-ticket"></i><span>Voucher</span></a></li>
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
        <span>Quản lý voucher</span>
    </div>
    <div class="content">
        <h3 class="search-title">Tìm kiếm</h3>
        <form action="/voucher/search" method="get" class="row g-3 align-items-end">
            <div class="col-md-3">
                <label class="form-label fw-bold">Mã / Tên voucher</label>
                <input type="text" name="query" class="form-control"
                       placeholder="Nhập mã hoặc tên" value="${query}">
            </div>
            <div class="col-md-2">
                <label class="form-label fw-bold">Giá trị ≥</label>
                <input type="number" name="gia_tri" class="form-control"
                       placeholder="VD: 50000" value="${gia_tri}" max="100000000" min="0">
            </div>
            <div class="col-md-2">
                <label class="form-label fw-bold">Đơn hàng ≥</label>
                <input type="number" name="dieu_kien_ap_dung" class="form-control"
                       placeholder="VD: 200000" value="${dieu_kien_ap_dung}" max="100000000" min="0">
            </div>
            <div class="col-md-2">
                <label class="form-label fw-bold">Từ ngày</label>
                <input type="date" name="startDate" class="form-control" value="${startDate}">
            </div>
            <div class="col-md-2">
                <label class="form-label fw-bold">Đến ngày</label>
                <input type="date" name="endDate" class="form-control" value="${endDate}">
            </div>
            <div class="col-md-2">
                <label class="form-label fw-bold">Trạng thái</label>
                <select name="trang_thai" class="form-select">
                    <option value="">Tất cả</option>
                    <option value="2" ${trang_thai == 2 ? 'selected' : ''}>Sắp bắt đầu</option>
                    <option value="1" ${trang_thai == 1 ? 'selected' : ''}>Đang hoạt động</option>
                    <option value="0" ${trang_thai == 0 ? 'selected' : ''}>Hết hạn</option>
                </select>
            </div>
            <div class="col-md-2 d-grid">
                <button type="submit" class="btn btn-info mt-4">Tìm kiếm</button>
            </div>
        </form>

        <div class="text-end mb-4 d-flex flex-wrap gap-2 justify-content-end">
            <button type="button" class="btn btn-info btn-refresh" onclick="resetForm()">
                <i class="fa-solid fa-rotate-right"></i> Làm mới
            </button>
            <button class="btn btn-info btn-add" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="fa-solid fa-plus"></i> Thêm voucher
            </button>
        </div>
        <table class="table table-hover">
            <thead style="background-color: #e3f2fd; color: #000; font-weight: bold;">
            <tr>
                <%--                <th scope="col">ID</th>--%>
                <th scope="col">Mã voucher</th>
                <th scope="col">Tên voucher</th>
                <th scope="col">Ngày bắt đầu</th>
                <th scope="col">Ngày kết thúc</th>
                <th scope="col">Giá trị</th>
                <th scope="col">Điều kiện áp dụng</th>
                <th scope="col">Số lượng</th>
                <th scope="col">Trạng thái</th>
                <th scope="col">Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <%--            <c:if test="${not empty message}">--%>
            <%--                <tr>--%>
            <%--                    <td colspan="11" class="text-center text-danger">--%>
            <%--                            ${message}--%>
            <%--                    </td>--%>
            <%--                </tr>--%>
            <%--            </c:if>--%>
            <c:forEach items="${vouchers}" var="vc">
                <tr>
                    <td class="highlightable">${vc.ma}</td>
                    <td class="highlightable">${vc.ten}</td>
                    <td class="highlightable">${vc.ngay_bat_dau}</td>
                    <td class="highlightable">${vc.ngay_ket_thuc}</td>
                    <td class="highlightable">${vc.gia_tri}</td>
                    <td class="highlightable">Giá trị đơn hàng &gt;= ${vc.dieu_kien_ap_dung}</td>
                    <td>${vc.so_luong}</td>
                    <td class="highlightable">
                        <c:choose>
                            <c:when test="${vc.trang_thai == 1}">
                                <span class="">Đang hoạt động</span>
                            </c:when>
                            <c:when test="${vc.trang_thai == 2}">
                                <span class="">Sắp bắt đầu</span>
                            </c:when>
                            <c:when test="${vc.trang_thai == 0 && vc.so_luong == 0}">
                                <span class="badge bg-secondary">Hết lượt</span>
                            </c:when>
                            <c:when test="${vc.trang_thai == 0}">
                                <span class="">Hết hạn</span>
                            </c:when>
                        </c:choose>
                    </td>
                    <td>
                        <a href="update/${vc.id_voucher}" data-bs-toggle="tooltip" title="Chỉnh sửa">
                            <button class="btn btn-warning">
                                <i class="fas fa-edit"></i>
                            </button>
                        </a>
                        <button class="btn btn-primary" data-bs-toggle1="tooltip" title="Xem chi tiết"
                                data-bs-toggle="modal"
                                data-bs-target="#detailModal"
                                data-id="${vc.id_voucher}"
                                data-ma="${vc.ma}"
                                data-ten="${vc.ten}"
                                data-ngay_bat_dau="${vc.ngay_bat_dau}"
                                data-ngay_ket_thuc="${vc.ngay_ket_thuc}"
                                data-gia_tri="${vc.gia_tri}"
                                data-dieu_kien_ap_dung="${vc.dieu_kien_ap_dung}"
                                data-trang_thai="${vc.trang_thai}"
                                data-so_luong="${vc.so_luong}">
                            <i class="fas fa-info-circle"></i>
                        </button>
                    </td>
                </tr>
            </c:forEach>
            </tbody>

        </table>
        <div class="pagination-container mt-4">
            <nav aria-label="Page navigation">
                <ul class="pagination justify-content-center">
                    <c:if test="${currentPage > 1}">
                        <a href="?page=${currentPage - 1}&size=${size}&trang_thai=${trang_thai}">Trước</a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <a href="?page=${i}&size=${size}&trang_thai=${trang_thai}" class="${i == currentPage ? 'active' : ''}">
                                ${i}
                        </a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?page=${currentPage + 1}&size=${size}&trang_thai=${trang_thai}">Tiếp</a>
                    </c:if>
                </ul>
            </nav>
            <div class="pagination-settings">
                <select id="recordsPerPage" onchange="changePageSize(this.value)">
                    <option value="5" ${size == 5 ? 'selected' : ''}>5 bản ghi / trang</option>
                    <option value="10" ${size == 10 ? 'selected' : ''}>10 bản ghi / trang</option>
                    <option value="20" ${size == 20 ? 'selected' : ''}>20 bản ghi / trang</option>
                    <option value="50" ${size == 50 ? 'selected' : ''}>50 bản ghi / trang</option>
                </select>
            </div>
        </div>
    </div>
    <div class="modal fade" id="addModal" tabindex="-1" aria-labelledby="addModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="addModalLabel">Thêm voucher</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="addVoucherForm" action="/voucher/add" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="maVC" class="form-label">Mã voucher</label>
                                <input type="text" class="form-control" id="maVC" name="ma" value="${vc}" readonly>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="ten" class="form-label">Tên voucher</label>
                                <input type="text" class="form-control" id="ten" name="ten" value="${oldVoucher.ten}">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="ngayBatDau" class="form-label">Ngày bắt đầu</label>
                                <input type="date"
                                       class="form-control"
                                       id="ngayBatDau"
                                       name="ngay_bat_dau"
                                       value="${oldVoucher.ngay_bat_dau}">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="ngayKetThuc" class="form-label">Ngày kết thúc</label>
                                <input type="date"
                                       class="form-control"
                                       id="ngayKetThuc"
                                       name="ngay_ket_thuc"
                                       value="${oldVoucher.ngay_ket_thuc}">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="giaTri" class="form-label">Giá trị (Đ)</label>
                                <input type="number" class="form-control" id="giaTri" name="gia_tri" min="1" value="${oldVoucher.gia_tri}">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="dieuKien" class="form-label">Điều kiện áp dụng</label>
                                <input type="text" class="form-control" id="dieuKien" name="dieu_kien_ap_dung" value="${oldVoucher.dieu_kien_ap_dung}">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="soLuong" class="form-label">Số lượng</label>
                                <input type="number" class="form-control" id="soLuong" name="so_luong" min="1" value="${oldVoucher.so_luong}">
                            </div>
                        </div>
                        <c:if test="${not empty errorAdd}">
                            <div class="alert alert-danger mt-3">
                                    ${errorAdd}
                            </div>
                        </c:if>
                        <div class="d-flex justify-content-center gap-2 mt-3">
                            <button type="button" class="btn btn-secondary" id="resetFormBtn">Làm mới</button>
                            <button type="submit" class="btn btn-info">Thêm</button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="detailModal" tabindex="-1" aria-labelledby="detailModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="detailModalLabel">Chi tiết voucher</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="detailmavc" class="form-label">Mã voucher</label>
                            <input type="text" class="form-control" id="detailmavc" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailTenvc" class="form-label">Tên voucher</label>
                            <input type="text" class="form-control" id="detailTenvc" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailNgayBatDau" class="form-label">Ngày bắt đầu</label>
                            <input type="text" class="form-control" id="detailNgayBatDau" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailNgayKetThuc" class="form-label">Ngày kết thúc</label>
                            <input type="text" class="form-control" id="detailNgayKetThuc" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailGiaTri" class="form-label">Giá trị</label>
                            <input type="text" class="form-control" id="detailGiaTri" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailDieuKien" class="form-label">Điều kiện áp dụng</label>
                            <input type="text" class="form-control" id="detailDieuKien" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailTrangThai" class="form-label">Trạng thái</label>
                            <input type="text" class="form-control" id="detailTrangThai" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailSoluong" class="form-label">Số lượng</label>
                            <input type="text" class="form-control" id="detailSoluong" readonly>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                </div>
            </div>
        </div>
    </div>
</div>

<div id="loadingOverlay"
     style="display:none; position:fixed; top:0; left:0; width:100%; height:100%;
            background:rgba(0,0,0,0.3); z-index:9999; text-align:center; padding-top:20%;">
    <div class="spinner-border text-info" style="width:4rem;height:4rem;"></div>
    <p class="text-white fw-bold mt-3">Đang tìm kiếm...</p>
</div>
<script>
    const ngayBatDau = document.getElementById('ngayBatDau');
    const ngayKetThuc = document.getElementById('ngayKetThuc');

    ngayBatDau.addEventListener('change', function () {
        // Set ngày nhỏ nhất cho ngày kết thúc
        ngayKetThuc.min = this.value;

        // Nếu ngày kết thúc nhỏ hơn ngày bắt đầu thì reset
        if (ngayKetThuc.value && ngayKetThuc.value < this.value) {
            ngayKetThuc.value = this.value;
        }
    });

    // Trường hợp edit dữ liệu cũ
    if (ngayBatDau.value) {
        ngayKetThuc.min = ngayBatDau.value;
    }
</script>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const form = document.querySelector('form[action="/voucher/search"]');
        if (form) {
            form.addEventListener("submit", function() {
                document.getElementById("loadingOverlay").style.display = "block";
            });
        }
    });
    function highlight(text, keyword) {
        if (!keyword || keyword.trim() === "") return text;

        const regex = new RegExp("(" + keyword + ")", "gi");
        return text.replace(regex, "<span class='bg-warning fw-bold'>$1</span>");
    }

    document.addEventListener("DOMContentLoaded", function() {
        const keyword = "${query}";
        if (!keyword) return;

        document.querySelectorAll(".highlightable").forEach(function(el) {
            el.innerHTML = highlight(el.innerText, keyword);
        });
    });
</script>

<script>
    document.getElementById("resetFormBtn").addEventListener("click", function () {
        document.getElementById("addVoucherForm").reset();
    });
    function showToast(type, message) {
        console.log("showToast called with:", type, message);

        const toastContainer = document.getElementById('toastContainer');
        if (!toastContainer) {
            console.error("Toast container not found!");
            return;
        }

        const toastId = 'toast-' + Date.now();

        let iconClass, titleText;
        switch(type) {
            case 'success':
                iconClass = 'fa-check-circle text-success';
                titleText = 'Thành công';
                break;
            case 'error':
                iconClass = 'fa-exclamation-circle text-danger';
                titleText = 'Lỗi';
                break;
            case 'warning':
                iconClass = 'fa-exclamation-triangle text-warning';
                titleText = 'Cảnh báo';
                break;
            case 'info':
                iconClass = 'fa-info-circle text-info';
                titleText = 'Thông báo';
                break;
            default:
                iconClass = 'fa-info-circle text-info';
                titleText = 'Thông báo';
        }

        const toastHTML =
            '<div id="' + toastId + '" class="toast custom-toast ' + type + '" role="alert" data-bs-autohide="true" data-bs-delay="5000">' +
            '<div class="toast-header">' +
            '<i class="fas ' + iconClass + ' me-2"></i>' +
            '<strong class="me-auto">' + titleText + '</strong>' +
            '<small class="text-muted">vừa xong</small>' +
            '<button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>' +
            '</div>' +
            '<div class="toast-body">' +
            message +
            '</div>' +
            '</div>';

        toastContainer.insertAdjacentHTML('beforeend', toastHTML);

        const toastElement = document.getElementById(toastId);

        if (!toastElement) {
            console.error("Failed to create toast element!");
            return;
        }

        if (typeof bootstrap === 'undefined' || !bootstrap.Toast) {
            console.error("Bootstrap Toast không có sẵn");

            toastElement.classList.add('show');
            setTimeout(function() {
                toastElement.remove();
            }, 5000);
            return;
        }

        try {
            const toast = new bootstrap.Toast(toastElement);
            toast.show();

            toastElement.addEventListener('hidden.bs.toast', function() {
                console.log("Toast hidden, removing element");
                toastElement.remove();
            });
        } catch (error) {
            console.error("Có lỗi khi tạo Bootstrap Toast:", error);
            toastElement.classList.add('show');
            setTimeout(function() {
                toastElement.remove();
            }, 5000);
        }
    }
    document.addEventListener("DOMContentLoaded", function() {
        console.log("DOM loaded");

        <c:if test="${not empty successMessage}">
        console.log("Showing success toast: " + '<c:out value="${successMessage}" escapeXml="false"/>');
        setTimeout(function() {
            showToast('success', '<c:out value="${successMessage}" escapeXml="false"/>');
        }, 100);
        </c:if>

        <c:if test="${not empty errorMessage}">
        console.log("Showing error toast: " + '<c:out value="${errorMessage}" escapeXml="false"/>');
        setTimeout(function() {
            showToast('error', '<c:out value="${errorMessage}" escapeXml="false"/>');
        }, 100);
        </c:if>

        <c:if test="${not empty warningMessage}">
        console.log("Showing warning toast: " + '<c:out value="${warningMessage}" escapeXml="false"/>');
        setTimeout(function() {
            showToast('warning', '<c:out value="${warningMessage}" escapeXml="false"/>');
        }, 100);
        </c:if>

        <c:if test="${not empty infoMessage}">
        console.log("Showing info toast: " + '<c:out value="${infoMessage}" escapeXml="false"/>');
        setTimeout(function() {
            showToast('info', '<c:out value="${infoMessage}" escapeXml="false"/>');
        }, 100);
        </c:if>
    });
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
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle1="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });

    function resetForm() {
        document.querySelector('input[name="ma"]').value = '';

        window.location.href = '/voucher/voucher';
    }

    function changePageSize(size) {
        const url = new URL(window.location.href);
        url.searchParams.set('size', size);
        url.searchParams.set('page', 1);
        window.location.href = url.toString();
    }
    //modal add
    // document.addEventListener("DOMContentLoaded", function () {
    //     if (document.querySelector('.alert-danger')) {
    //         var addModal = new bootstrap.Modal(document.getElementById('addModal'));
    //         addModal.show();
    //     }
    // });
    document.addEventListener("DOMContentLoaded", function () {
        <c:if test="${openAddModal == true}">
        var addModal = new bootstrap.Modal(document.getElementById('addModal'));
        addModal.show();
        </c:if>
    });

    //modal update
    var updateButtons = document.querySelectorAll('[data-bs-toggle="modal"]');
    updateButtons.forEach(function (button) {
        button.addEventListener('click', function () {
            var id_nhan_vien = button.getAttribute('data-id_voucher');
            var ma = button.getAttribute('data-ma');
            var ten = button.getAttribute('data-ten');
            var ngay_bat_dau = button.getAttribute('data-ngay_bat_dau');
            var ngay_ket_thuc = button.getAttribute('data-ngay_ket_thuc');
            var gia_tri = button.getAttribute('data-gia_tri');
            var dieu_kien_ap_dung = button.getAttribute('data-dieu_kien_ap_dung');
            var trang_thai = button.getAttribute('data-trang_thai');
            var so_luong = button.getAttribute('data-so_luong');

            document.getElementById('updateId').value = id_voucher;
            document.getElementById('ma').value = ma;
            document.getElementById('ten').value = ten;
            document.getElementById('ngay_bat_dau').value = ngay_bat_dau;
            document.getElementById('ngay_ket_thuc').value = ngay_ket_thuc;
            document.getElementById('gia_tri').value = gia_tri;
            document.getElementById('dieu_kien_ap_dung').value = dieu_kien_ap_dung;
            document.getElementById('trang_thai').value = trang_thai;
            document.getElementById('so_luong').value = so_luong;

            var form = document.getElementById('updateForm');
            form.action = '/voucher/update/' + id_voucher;
        });
    });
    document.addEventListener("DOMContentLoaded", function () {
        const detailModal = document.getElementById('detailModal');
        detailModal.addEventListener('show.bs.modal', function (event) {
            const button = event.relatedTarget;

            const ma = button.getAttribute('data-ma');
            const ten = button.getAttribute('data-ten');
            const ngay_bat_dau = button.getAttribute('data-ngay_bat_dau');
            const ngay_ket_thuc = button.getAttribute('data-ngay_ket_thuc');
            const gia_tri = button.getAttribute('data-gia_tri');
            const dieu_kien_ap_dung = button.getAttribute('data-dieu_kien_ap_dung');
            const tt = button.getAttribute('data-trang_thai');
            let trang_thai;
            if (tt === '0' && so_luong === '0') {
                trang_thai = 'Hết lượt';
            } else {
                switch (tt) {
                    case '0':
                        trang_thai = 'Hết hạn';
                        break;
                    case '1':
                        trang_thai = 'Đang hoạt động';
                        break;
                    case '2':
                        trang_thai = 'Sắp bắt đầu';
                        break;
                    default:
                        trang_thai = 'Không xác định';
                }
            }

            const so_luong = button.getAttribute('data-so_luong');

            detailModal.querySelector('#detailmavc').value = ma;
            detailModal.querySelector('#detailTenvc').value = ten;
            detailModal.querySelector('#detailNgayBatDau').value = ngay_bat_dau;
            detailModal.querySelector('#detailNgayKetThuc').value = ngay_ket_thuc;
            detailModal.querySelector('#detailGiaTri').value = gia_tri;
            detailModal.querySelector('#detailDieuKien').value = dieu_kien_ap_dung;
            detailModal.querySelector('#detailSoluong').value = so_luong;
            detailModal.querySelector('#detailTrangThai').value = trang_thai;
        });
    });
    function changePageSize(size) {
        const url = new URL(window.location.href);
        url.searchParams.set('size', size);
        url.searchParams.set('page', 1);
        window.location.href = url.toString();
    }
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
