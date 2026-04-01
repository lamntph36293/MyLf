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
            width: 120px; /* Thu nhỏ chiều rộng */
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
            background-color: #007bff;
            color: white;
            border: none;
        }

        .btn-info:hover {
            background-color: #0056b3;
        }

        .btn-primary {
            color: white;
            border: none;
        }

        .btn-refresh i, .btn-add i {
            margin-right: 5px;
        }

        .btn-info {
            align-items: center;
        }
        /* Các nút hành động */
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
    </style>
</head>
<body>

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
            <li class="active"><a href="/hoa-don/hoa-don"><i class="fas fa-file-invoice"></i> <span>Hóa Đơn</span></a></li>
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
<div class="toast-container" id="toastContainer"></div>
<div class="main-content"id="content">
    <div class="navbar">
        <span>Quản lý hoá đơn</span>
    </div>
    <div class="content">
        <h3 class="search-title">Tìm kiếm</h3>
        <form id="resetForm" action="/hoa-don/tim-kiem" method="get" class="row g-3 align-items-end mb-4 bg-white p-3 rounded shadow-sm">
            <input type="hidden" name="sort" value="${sort}">
            <div class="col-md-3">
                <label class="form-label">Mã hóa đơn</label>
                <input type="text" name="ma_hd" class="form-control" placeholder="Nhập mã hóa đơn" value="${ma_hd}" >
            </div>
            <div class="col-md-3">
                <label class="form-label">Khách hàng</label>
                <input type="text" name="tenKhach" class="form-control"
                       placeholder="Tên khách hàng" value="${tenKhach}">
            </div>
            <div class="col-md-3">
                <label class="form-label">Nhân viên</label>
                <input type="text" name="tenNhanVien" class="form-control"
                       placeholder="Tên nhân viên" value="${tenNhanVien}">
            </div>
            <div class="col-md-2">
                <label class="form-label">Loại hóa đơn</label>
                <select name="loaiHoaDon" class="form-select">
                    <option value="">Tất cả</option>
                    <option value="1" ${loaiHoaDon == 1 ? 'selected' : ''}>Tại quầy</option>
                    <option value="2" ${loaiHoaDon == 2 ? 'selected' : ''}>Trực tuyến</option>
                </select>
            </div>
            <div class="col-md-2">
                <button class="btn btn-info">
                    <i class="fa fa-search"></i> Tìm kiếm
                </button>
            </div>
        </form>
        <div class="text-end mb-3 d-flex justify-content-end gap-2">
            <select class="form-select w-auto"
                    onchange="changeSort(this.value)">
                <option value="newest" ${sort == 'newest' ? 'selected' : ''}>
                    Mới nhất
                </option>
                <option value="oldest" ${sort == 'oldest' ? 'selected' : ''}>
                    Cũ nhất
                </option>
            </select>
            <button type="button" class="btn btn-info btn-refresh" onclick="resetForm()">
                <i class="fa-solid fa-rotate-right"></i>Làm mới
            </button>
            <a href="/api/hoa-don/export?page=${currentPage}&size=${size}&sort=${sort}" class="btn btn-success">
                <i class="fas fa-file-excel"></i> Xuất Excel
            </a>
        </div>

        <table class="table mt-4" id="hoaDonTable">
            <thead>
            <tr>
                <th scope="col">Mã hóa đơn</th>
                <th scope="col">Tên khách hàng</th>
                <th scope="col">Nhân viên</th>
                <%--                <th scope="col">Tên người nhận</th>--%>
                <th scope="col">Loại hóa đơn</th>
                <%--                <th>Số điện thoại</th>--%>
                <%--                <th>Email</th>--%>
                <%--                <th>Thành phố</th>--%>
                <%--                <th>Địa chỉ</th>--%>
                <%--                <th>Đơn giá</th>--%>
                <%--                <th>Phí vận chuyển</th>--%>
                <th scope="col">Tổng tiền</th>
                <th scope="col">Ngày tạo</th>
                <th scope="col">Trạng thái</th>
                <th scope="col">Thao tác</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${hoaDon}" var="hd">
                <tr>
                    <td>${hd.ma_hd}</td>
                    <td>${hd.khachHang.tenKhachHang != null ? hd.khachHang.tenKhachHang : "Không có dữ liệu"}</td>
                    <td>${hd.nhanVien.ten_nv != null ? hd.nhanVien.ten_nv : "Không có dữ liệu"}</td>
                        <%--                    <td>${hd.ten_nguoi_nhan != null ? hd.ten_nguoi_nhan : "Không có dữ liệu"}</td>--%>
                    <td>${hd.id_loai_hoa_don == 1 ? "Tại quầy" : "Trực tuyến"}</td>
                        <%--                    <td>${hd.tong_tien}</td>--%>
                        <%--                    <td>${hd.sdt != "..." ? hd.sdt : "Chưa có dữ liệu"}</td>--%>
                        <%--                    <td>${hd.email != "..." ? hd.email : "Chưa có dữ liệu"}</td>--%>
                        <%--                    <td>${hd.thanh_pho != null ? hd.thanh_pho : "Chưa có dữ liệu"}</td>--%>
                        <%--                    <td>${hd.diachi != "..." ? hd.diachi : "Chưa có dữ liệu"}</td>--%>
                        <%--                    <td>${hd.phi_van_chuyen != null ? hd.phi_van_chuyen : "Chưa có dữ liệu"}</td>--%>
                        <%--                    <td><fmt:formatNumber value="${hd.tong_tien - hd.phi_van_chuyen}" type="number" groupingUsed="true" /> Đ</td>--%>
                        <%--                    <td><fmt:formatNumber value="${hd.phi_van_chuyen}" type="number" groupingUsed="true" /> Đ</td>--%>
                    <td><fmt:formatNumber value="${hd.tong_tien }" type="number" groupingUsed="true" /> Đ</td>
                        <%--                    <td>${hd.ngay_tao}</td>--%>
                    <td><fmt:formatDate value="${hd.ngay_tao}" pattern="dd-MM-yyyy"/></td>
                    <td>${hd.trangThaiDonHang.loaitt}</td>
                    <td>
                        <form action="/hoa-don/hoa-don-chi-tiet" method="get" data-bs-toggle="tooltip" title="Theo dõi đơn hàng">
                            <input type="hidden" name="idHoaDon" value="${hd.id_hoa_don}">
                            <button class="btn btn-primary" type="submit">
                                <i class="fa-solid fa-arrow-right"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        <div class="pagination-container mt-4">
            <nav aria-label="Page navigation">
                <ul class="pagination justify-content-center">
                    <c:if test="${currentPage > 1}">
                        <li class="page-item">
                            <a class="page-link"
                               href="?page=${currentPage - 1}&size=${size}&sort=${sort}&ma_hd=${ma_hd}&tenKhach=${tenKhach}&tenNhanVien=${tenNhanVien}&loaiHoaDon=${loaiHoaDon}">
                                Trước
                            </a>
                        </li>
                    </c:if>

                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link"
                               href="?page=${i}&size=${size}&sort=${sort}&ma_hd=${ma_hd}&tenKhach=${tenKhach}&tenNhanVien=${tenNhanVien}&loaiHoaDon=${loaiHoaDon}">${i}
                            </a>
                        </li>
                    </c:forEach>

                    <c:if test="${currentPage < totalPages}">
                        <li class="page-item">
                            <a class="page-link"
                               href="?page=${currentPage + 1}&size=${size}&sort=${sort}&ma_hd=${ma_hd}&tenKhach=${tenKhach}&tenNhanVien=${tenNhanVien}&loaiHoaDon=${loaiHoaDon}">
                                Tiếp
                            </a>
                        </li>
                    </c:if>
                </ul>
            </nav>
            <div class="pagination-settings">
                <select id="recordsPerPage" onchange="changePageSize(this.value)">
                    <option value="5"  ${size == 5  ? 'selected' : ''}>5 bản ghi / trang</option>
                    <option value="10" ${size == 10 ? 'selected' : ''}>10 bản ghi / trang</option>
                    <option value="20" ${size == 20 ? 'selected' : ''}>20 bản ghi / trang</option>
                    <option value="50" ${size == 50 ? 'selected' : ''}>50 bản ghi / trang</option>
                </select>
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
    function changeSort(value) {
        const url = new URL(window.location.href);
        url.searchParams.set("sort", value);
        url.searchParams.set("page", 1);
        window.location.href = url.toString();
    }
    document.addEventListener("DOMContentLoaded", function() {
        const form = document.querySelector('form[action="/hoa-don/tim-kiem"]');
        if (form) {
            form.addEventListener("submit", function() {
                document.getElementById("loadingOverlay").style.display = "block";
            });
        }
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
            hideAllSubmenus();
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
        document.querySelector('input[name="ma_hd"]').value = '';

        window.location.href = '/hoa-don/hoa-don';
    }

    document.addEventListener("DOMContentLoaded", function () {
        if (document.querySelector('.alert-danger')) {
            var addModal = new bootstrap.Modal(document.getElementById('addModal'));
            addModal.show();
        }
    });

    var updateButtons = document.querySelectorAll('[data-bs-toggle="modal"]');
    updateButtons.forEach(function (button) {
        button.addEventListener('click', function () {
            var id = button.getAttribute('data-id');
            var mahd = button.getAttribute('data-mahd');
            var tongTien = button.getAttribute('data-tongTien')
            var diaChi = button.getAttribute('data-diaChi')
            var email = button.getAttribute('data-email')
            var sdt = button.getAttribute('data-sdt')
            var trangThai = button.getAttribute('data-trangThai')

            document.getElementById('updateId').value = id;
            document.getElementById('mahd').value = mahd;
            document.getElementById('tongTien').value = tongTien;
            document.getElementById('diaChi').value = diaChi;
            document.getElementById('email').value = email;
            document.getElementById('sdt').value = sdt;
            document.getElementById('trangThai').value = trangThai;

            var form = document.getElementById('updateForm');
            form.action = '/hoa-don/update/' + id;
        });
    });
    function changePageSize(size) {
        const params = new URLSearchParams(window.location.search);
        params.set("size", size);
        params.set("page", 1);
        window.location.href = "/hoa-don/hoa-don?" + params.toString();
    }

</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
