<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Quản lý khách hàng</title>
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
    </style>
</head>
<body>
<div class="toast-container" id="toastContainer"></div>
<div class="container">
    <!-- Thanh bên trái -->
    <div class="sidebar" id="sidebar">
        <!-- Header với logo và nút thu gọn -->
        <div class="sidebar-header">
            <%--            <img src="${pageContext.request.contextPath}/images/avt.jfif" alt="AvtCuaBan">--%>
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
                <%--                <li><a href="/trang-chu/trang-chu"><i class="fas fa-home"></i> <span>Trang Chủ</span></a></li>--%>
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
                <li><a href="/voucher/voucher"><i class="fa-solid fa-ticket"></i><span>Voucher</span></a></li>
                <li ><a href="/nhan-vien/index"><i class="fas fa-users"></i> <span>Nhân Viên</span></a></li>
                <li class="active"><a href="/khach-hang/index"><i class="fas fa-user"></i> <span>Khách Hàng</span></a></li>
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
            <span>Quản lý khách hàng</span>
        </div>
        <div class="content">
            <h3 class="search-title">Tìm kiếm</h3>
            <form action="/khach-hang/search" method="get"
                  class="row g-3 mb-4"
                  onsubmit="return validateSearchForm()">
                <div class="row g-2 mb-2">
                    <div class="col-md-3">
                        <input type="text" name="maKhachHang" class="form-control" placeholder="Mã KH" value="${maKhachHang}">
                    </div>

                    <div class="col-md-3">
                        <input type="text" name="tenKhachHang" class="form-control" placeholder="Tên KH" value="${tenKhachHang}">
                    </div>

                    <div class="col-md-3">
                        <input type="text" name="email" class="form-control" placeholder="Email" value="${email}">
                    </div>

                    <div class="col-md-3">
                        <input type="text" name="sdt" class="form-control" placeholder="Số điện thoại" value="${sdt}">
                    </div>
                </div>
                <div class="row g-2">
                    <div class="col-md-2">
                        <select name="gioiTinh" class="form-select">
                            <option value="">Chọn giới tính</option>
                            <option value="Nam" ${gioiTinh == 'Nam' ? 'selected' : ''}>Nam</option>
                            <option value="Nữ" ${gioiTinh == 'Nữ' ? 'selected' : ''}>Nữ</option>
                        </select>
                    </div>

                    <div class="col-md-2">
                        <select name="trangThai" class="form-select">
                            <option value="">Trạng thái</option>
                            <option value="1" ${trangThai == 1 ? 'selected' : ''}>Hoạt động</option>
                            <option value="0" ${trangThai == 0 ? 'selected' : ''}>Không hoạt động</option>
                        </select>
                    </div>
                    <div class="col-md-2 d-flex">
                        <button type="submit" class="btn btn-info">
                            <i class="fas fa-search"></i> Tìm kiếm
                        </button>
                    </div>
                </div>
            </form>

            <div class="text-end mb-3">
                <button type="button" class="btn btn-info btn-refresh" onclick="resetForm()">
                    <i class="fa-solid fa-rotate-right"></i>Làm mới
                </button>
                <button class="btn btn-info btn-add" data-bs-toggle="modal" data-bs-target="#addModal">
                    <i class="fa-solid fa-plus"></i> Thêm khách hàng
                </button>
                <a id="exportBtn" class="btn btn-success">
                    <i class="fas fa-file-excel"></i> Xuất Excel
                </a>
            </div>

            <!-- Customer Table -->
            <div class="table-phiphai">
                <table class="table table-hover" id="customerTable">
                    <thead style="background-color: #e3f2fd; color: #000; font-weight: bold;">
                    <tr>
                        <th scope="col">Mã khách hàng</th>
                        <th scope="col">Tên khách hàng</th>
                        <th scope="col">Ngày sinh</th>
                        <th scope="col">Giới tính</th>
                        <th scope="col">Số điện thoại</th>
                        <th scope="col">Địa chỉ</th>
                        <th scope="col">Email</th>
                        <th scope="col">Trạng thái</th>
                        <th scope="col">Hành động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:if test="${not empty message}">
                        <tr>
                            <td colspan="11" class="text-center text-danger">
                                    ${message}
                            </td>
                        </tr>
                    </c:if>
                    <c:forEach items="${data}" var="kh">
                        <tr>
                            <td>${kh.maKhachHang}</td>
                            <td>${kh.tenKhachHang}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty kh.ngaySinh}">
                                                 <span class="text-muted" data-bs-toggle="tooltip" title="Chưa cập nhật"> Không có dữ liệu </span>
                                            </c:when>
                                            <c:otherwise>
                                                <fmt:formatDate value="${kh.ngaySinh}" pattern="dd-MM-yyyy"/>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty kh.gioiTinh}">
                                                <span class="text-muted">Không có dữ liệu</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${kh.gioiTinh}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${empty kh.sdt}">
                                            <span class="text-muted">Không có dữ liệu</span>
                                        </c:when>
                                        <c:otherwise>
                                            ${kh.sdt}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty kh.diaChi}">
                                                <span class="text-muted">Không có dữ liệu</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${kh.diaChi}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty kh.email}">
                                                <span class="text-muted" data-bs-toggle="tooltip" title="Chưa cập nhật">Không có dữ liệu </span>
                                            </c:when>
                                            <c:otherwise>
                                                ${kh.email}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                            <td>${kh.trangThai == 1? "Hoạt động" : "Không hoạt động"}</td>
                            <td>
                                <button class="btn btn-warning btn-sm" title="Chỉnh sửa"
                                        data-bs-toggle="modal"
                                        data-bs-target="#updateModal"
                                        data-id="${kh.id}"
                                        data-ten="${kh.tenKhachHang}"
                                        data-gioitinh="${kh.gioiTinh}"
                                        data-ngaysinh="<fmt:formatDate value='${kh.ngaySinh}' pattern='dd-MM-yyyy'/>"
                                        data-sdt="${kh.sdt}"
                                        data-email="${kh.email}"
                                        data-diachi="${kh.diaChi}"
                                        data-trangthai="${kh.trangThai}">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <button class="btn btn-primary" data-bs-toggle1="tooltip" title="Xem chi tiết"
                                        data-bs-toggle="modal"
                                        data-bs-target="#detailModal"
                                        data-id="${kh.id}"
                                        data-maKhachHang="${kh.maKhachHang}"
                                        data-tenKhachHang="${kh.tenKhachHang}"
                                        data-gioiTinh="${kh.gioiTinh}"
                                        data-ngaySinh="${kh.ngaySinh}"
                                        data-sdt="${kh.sdt}"
                                        data-diaChi="${kh.diaChi}"
                                        data-email="${kh.email}"
                                        data-matKhau="${kh.matKhau}"
                                        data-trangThai="${kh.trangThai}">
                                    <i class="fas fa-info-circle"></i>
                                </button>
                                    <button class="btn btn-info"
                                        data-bs-toggle="modal"
                                        data-bs-target="#confirmStatusModal"
                                            data-id="${kh.id}"
                                            data-ten="${kh.tenKhachHang}"
                                            data-trangthai="${kh.trangThai}"
                                            data-page="${currentPage}"
                                            data-size="${size}"
                                            title="Thay đổi trạng thái">
                                        <i class="fa-solid fa-arrow-right-arrow-left"></i>
                                    </button>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="modal fade" id="confirmStatusModal" tabindex="-1">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content">
                        <div class="modal-header bg-warning text-dark">
                            <h5 class="modal-title">
                                <i class="fa-solid fa-circle-question me-2"></i>
                                Xác nhận thay đổi trạng thái
                            </h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>

                        <div class="modal-body">
                            <p>
                                Bạn có chắc chắn muốn thay đổi trạng thái của khách hàng
                                <strong id="nvTen"></strong> không?
                            </p>
                            <p>
                                Trạng thái mới:
                                <span class="badge" id="newStatusBadge"></span>
                            </p>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                                Hủy
                            </button>
                            <a id="confirmChangeStatusBtn" class="btn btn-warning">
                                <i class="fa-solid fa-check"></i> Xác nhận
                            </a>
                        </div>

                    </div>
                </div>
            </div>
            <div class="pagination-container mt-4">
                <nav aria-label="Page navigation">
                    <ul class="pagination">
                        <c:set var="queryParams"
                               value="&maKhachHang=${maKhachHang}&tenKhachHang=${tenKhachHang}&email=${email}&sdt=${sdt}&gioiTinh=${gioiTinh}&trangThai=${trangThai}" />
                        <c:if test="${currentPage > 1}">
                            <a href="?page=${currentPage - 1}&size=${size}${queryParams}">Trước</a>
                        </c:if>
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <a href="?page=${i}&size=${size}${queryParams}"
                               class="${i == currentPage ? 'active' : ''}">
                                    ${i}
                            </a>
                        </c:forEach>
                        <c:if test="${currentPage < totalPages}">
                            <a href="?page=${currentPage + 1}&size=${size}${queryParams}">Tiếp</a>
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
    </div>
    <style>
        .input-error {
            border: 1px solid red;
        }

        .error-text {
            color: red;
            font-size: 13px;
            margin-left: 5px;
        }
    </style>
    <div class="modal fade" id="addModal" tabindex="-1" aria-labelledby="addModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="addModalLabel">Thêm khách hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="/khach-hang/add" method="post" id="addForm">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="maKhachHang-add" class="form-label">Mã khách hàng</label>
                                <input type="text" class="form-control" id="maKhachHang-add" name="maKhachHang" value="${maKh}" readonly>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="tenKhachHang-add" class="form-label">Tên khách hàng</label>
                                <input type="text" class="form-control" id="tenKhachHang-add" name="tenKhachHang" >
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="gioiTinh-add" class="form-label">Giới tính</label>
                                <select class="form-select" id="gioiTinh-add" name="gioiTinh" >
                                    <option value="Nam">Nam</option>
                                    <option value="Nữ">Nữ</option>
                                </select>
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="ngaySinh-add" class="form-label">Ngày sinh</label>
                                <input type="text" class="form-control"
                                       id="ngaySinh-add"
                                       name="ngaySinhStr" placeholder="dd-MM-yyyy"
                                       >
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="sdt-add" class="form-label">Số điện thoại</label>
                                <input type="text" class="form-control" id="sdt-add" name="sdt" >
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="diaChi-add" class="form-label">Địa chỉ</label>
                                <input type="text" class="form-control" id="diaChi-add" name="diaChi" >
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="email-add" class="form-label">Email</label>
                                <input type="email" class="form-control" id="email-add" name="email" >
                                <small class="error-text"></small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="matKhau-add" class="form-label">Mật khẩu</label>
                                <input type="password" class="form-control" id="matKhau-add" name="matKhau" >
                                <small class="error-text"></small>
                            </div>
                        </div>

                        <c:if test="${not empty errorAdd}">
                            <div class="alert alert-danger mt-3">
                                    ${errorAdd}
                            </div>
                        </c:if>
                        <div class="d-flex justify-content-center">
                            <button type="submit" class="btn btn-info" id="addSubmit">Thêm</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="updateModal" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cập nhật khách hàng</h5>
                    <button class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <form action="/khach-hang/update" method="post" id="updateForm">
                    <div class="modal-body">
                        <input type="hidden" name="id" id="update-id">

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label>Tên khách hàng</label>
                                <input type="text" class="form-control" name="tenKhachHang" id="update-ten">
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>Giới tính</label>
                                <select class="form-select" name="gioiTinh" id="update-gioitinh">
                                    <option value="Nam">Nam</option>
                                    <option value="Nữ">Nữ</option>
                                </select>
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>Ngày sinh</label>
                                <input type="text" class="form-control" name="ngaySinhStr"
                                       id="update-ngaysinh" placeholder="dd-MM-yyyy">
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>SĐT</label>
                                <input type="text" class="form-control" name="sdt" id="update-sdt">
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>Email</label>
                                <input type="email" class="form-control" name="email" id="update-email">
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>Địa chỉ</label>
                                <input type="text" class="form-control" name="diaChi" id="update-diachi">
                                <small class="error-text"></small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label>Trạng thái</label>
                                <select class="form-select" name="trangThai" id="update-trangthai">
                                    <option value="1">Hoạt động</option>
                                    <option value="0">Không hoạt động</option>
                                </select>
                                <small class="error-text"></small>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer justify-content-center">
                        <button type="submit" class="btn btn-warning" id="updateSubmit">Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="detailModal" tabindex="-1" aria-labelledby="detailModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="detailModalLabel">Chi tiết khách hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="detailMaKhachHang" class="form-label">Mã khách hàng</label>
                            <input type="text" class="form-control" id="detailMaKhachHang" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailTenKhachHang" class="form-label">Tên khách hàng</label>
                            <input type="text" class="form-control" id="detailTenKhachHang" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailGioiTinh" class="form-label">Giới tính</label>
                            <input type="text" class="form-control" id="detailGioiTinh" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailNgaySinh" class="form-label">Ngày sinh</label>
                            <input type="text" class="form-control" id="detailNgaySinh" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailSDT" class="form-label">Số điện thoại</label>
                            <input type="text" class="form-control" id="detailSDT" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailDiaChi" class="form-label">Địa chỉ</label>
                            <input type="text" class="form-control" id="detailDiaChi" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="detailEmail" readonly>
                        </div>
                        <div class="col-md-6 mb-3" hidden>
                            <label for="detailMatKhau" class="form-label">Mật khẩu</label>
                            <input type="password" class="form-control" id="detailMatKhau" readonly>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="detailTrangThai" class="form-label">Trạng thái</label>
                            <input type="text" class="form-control" id="detailTrangThai" readonly>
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

<script>
    const confirmModal = document.getElementById('confirmStatusModal');

    confirmModal.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;

        const id = button.getAttribute('data-id');
        const ten = button.getAttribute('data-ten');
        const trangThai = button.getAttribute('data-trangthai');
        const page = button.getAttribute('data-page');
        const size = button.getAttribute('data-size');

        const nvTen = document.getElementById('nvTen');
        const badge = document.getElementById('newStatusBadge');
        const confirmBtn = document.getElementById('confirmChangeStatusBtn');

        nvTen.textContent = ten;

        if (trangThai === "1") {
            badge.textContent = "Không hoạt động";
            badge.className = "badge bg-danger";
        } else {
            badge.textContent = "Hoạt động";
            badge.className = "badge bg-success";
        }

        confirmBtn.href = "changeStatus/" + id + "?page=" + page + "&size=" + size;
    });
    document.getElementById("exportBtn").addEventListener("click", function () {
        const url = new URL(window.location.href);

        const exportUrl = new URL("/api/khach-hang/export", window.location.origin);

        url.searchParams.forEach((value, key) => {
            exportUrl.searchParams.append(key, value);
        });

        window.location.href = exportUrl.toString();
    });
    function showToast(type, message) {
        console.log("showToast called with:", type, message);

        const toastContainer = document.getElementById('toastContainer');
        if (!toastContainer) {
            console.error("Toast container not found!");
            return;
        }
        console.log("Toast container found:", toastContainer);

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

        toggleButton.addEventListener("click", () => {
            sidebar.classList.toggle('collapsed');
            content.classList.toggle('expanded');
            hideAllSubmenus();
        });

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
        document.querySelector('input[name="sdt"]').value = '';
        document.querySelector('select[name="trangThai"]').value = '';

        window.location.href = '/khach-hang/index';
    }

    function changePageSize(size) {
        const url = new URL(window.location.href);
        url.searchParams.set('size', size);
        url.searchParams.set('page', 1);
        window.location.href = url.toString();
    }
//modal update
    document.getElementById("updateModal").addEventListener("show.bs.modal", function (event) {
        const btn = event.relatedTarget;

        document.getElementById("update-id").value = btn.dataset.id;
        document.getElementById("update-ten").value = btn.dataset.ten;
        document.getElementById("update-gioitinh").value = btn.dataset.gioitinh;
        document.getElementById("update-ngaysinh").value = btn.dataset.ngaysinh;
        document.getElementById("update-sdt").value = btn.dataset.sdt;
        document.getElementById("update-email").value = btn.dataset.email;
        document.getElementById("update-diachi").value = btn.dataset.diachi;
        document.getElementById("update-trangthai").value = btn.dataset.trangthai;
    });
    //modal add
    document.addEventListener("DOMContentLoaded", function () {
        if (document.querySelector('.alert-danger')) {
            var addModal = new bootstrap.Modal(document.getElementById('addModal'));
            addModal.show();
        }
    });

    //modal detail
    document.addEventListener("DOMContentLoaded", function () {
        const detailButtons = document.querySelectorAll(".btn-primary[data-bs-target='#detailModal']");

        detailButtons.forEach(button => {
            button.addEventListener("click", function () {
                const maKhachHang = this.getAttribute("data-maKhachHang");
                const tenKhachHang = this.getAttribute("data-tenKhachHang");
                const gioiTinh = this.getAttribute("data-gioiTinh");
                const ngaySinh = this.getAttribute("data-ngaySinh");
                const sdt = this.getAttribute("data-sdt");
                const diaChi = this.getAttribute("data-diaChi");
                const email = this.getAttribute("data-email");
                const matKhau = this.getAttribute("data-matKhau");
                const trangThai = this.getAttribute("data-trangThai");

                document.getElementById("detailMaKhachHang").value = maKhachHang;
                document.getElementById("detailTenKhachHang").value = tenKhachHang;
                document.getElementById("detailGioiTinh").value = gioiTinh;
                document.getElementById("detailNgaySinh").value = ngaySinh;
                document.getElementById("detailSDT").value = sdt;
                document.getElementById("detailDiaChi").value = diaChi;
                document.getElementById("detailEmail").value = email;
                document.getElementById("detailMatKhau").value = matKhau;
                document.getElementById("detailTrangThai").value = trangThai;

                if(trangThai == 1){
                    document.getElementById("detailTrangThai").value = "Hoạt động";
                } else {
                    document.getElementById("detailTrangThai").value = "Không hoạt động";
                }
            });
        });
    });
    const updateModal = document.getElementById("updateModal");

    updateModal.addEventListener("shown.bs.modal", function () {
        document.querySelectorAll("#updateForm input, #updateForm select")
            .forEach(el => {
                el.classList.remove("input-error");
                const err = el.parentElement.querySelector(".error-text");
                if (err) err.style.display = "none";
            });
    });

    // vld
    document.addEventListener("DOMContentLoaded", function () {

        function initValidation(config) {
            const form = document.querySelector(config.formSelector);
            if (!form) return;

            const submitBtn = document.getElementById(config.submitBtnId);

            const existingSdt = config.existingSdt || [];
            const existingSdtKH = config.existingSdtKH || [];
            const existingEmails = config.existingEmails || [];
            const existingEmailsKH = config.existingEmailsKH || [];

            function showError(input, message) {
                input.classList.add("input-error");
                const errorEl = input.parentElement.querySelector(".error-text");
                if (!errorEl) return;
                errorEl.textContent = message;
                errorEl.style.display = "block";
            }

            function clearError(input) {
                input.classList.remove("input-error");
                const errorEl = input.parentElement.querySelector(".error-text");
                if (!errorEl) return;
                errorEl.textContent = "";
                errorEl.style.display = "none";
            }

            function validateDate(value) {
                const regex = /^(\d{2})-(\d{2})-(\d{4})$/;
                if (!regex.test(value)) return "Nhập ngày theo dd-MM-yyyy";

                const [dd, mm, yyyy] = value.split("-").map(Number);
                if (mm < 1 || mm > 12) return "Tháng không hợp lệ";

                const maxDays = new Date(yyyy, mm, 0).getDate();
                if (dd < 1 || dd > maxDays)
                    return `Tháng ${mm} chỉ có ${maxDays} ngày`;

                const inputDate = new Date(yyyy, mm - 1, dd);
                const today = new Date(); today.setHours(0,0,0,0);
                if (inputDate > today)
                    return "Ngày sinh không được lớn hơn hôm nay";

                return null;
            }

            function validateField(field) {
                const input = document.getElementById(field.id);
                if (!input) return true;

                const value = input.value.trim();
                clearError(input);

                if (!value) {
                    showError(input, `${field.name} Không được để trống`);
                    return false;
                }

                if (field.type === "date") {
                    const err = validateDate(value);
                    if (err) {
                        showError(input, err);
                        return false;
                    }
                }

                if (field.type === "phone") {
                    if (!/^\d+$/.test(value)) {
                        showError(input, "SĐT chỉ được chứa số");
                        return false;
                    }
                    if (value.length < 10 || value.length > 11) {
                        showError(input, "SĐT phải 10–11 chữ số");
                        return false;
                    }
                    if (
                        existingSdt.includes(value) ||
                        existingSdtKH.includes(value)
                    ) {
                        showError(input, "Số điện thoại đã tồn tại");
                        return false;
                    }
                }

                if (field.type === "email") {
                    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailRegex.test(value)) {
                        showError(input, "Email không hợp lệ");
                        return false;
                    }
                    if (
                        existingEmails.includes(value) ||
                        existingEmailsKH.includes(value)
                    ) {
                        showError(input, "Email đã tồn tại");
                        return false;
                    }
                }

                if (field.type === "password") {
                    if (value.length < 6) {
                        showError(input, "Mật khẩu tối thiểu 6 ký tự");
                        return false;
                    }
                }
                return true;
            }

            function validateForm() {
                let valid = true;
                config.fields.forEach(f => {
                    if (!validateField(f)) valid = false;
                });

                submitBtn.disabled = !valid;
                submitBtn.classList.toggle("btn-secondary", !valid);
                submitBtn.classList.toggle("btn-info", valid);

                return valid;
            }

            config.fields.forEach(f => {
                const input = document.getElementById(f.id);
                if (input) {
                    input.addEventListener("input", validateForm);
                    input.addEventListener("change", validateForm);
                }
            });

            form.addEventListener("submit", function (e) {
                if (!validateForm()) e.preventDefault();
            });

            // validateForm();
        }

        // ===== ADD =====
        initValidation({
            formSelector: 'form[action="/khach-hang/add"]',
            submitBtnId: "addSubmit",
            fields: [
                { id: "tenKhachHang-add", name: "Tên khách hàng" },
                { id: "gioiTinh-add", name: "Giới tính" },
                { id: "ngaySinh-add", name: "Ngày sinh", type: "date" },
                { id: "sdt-add", name: "Số điện thoại", type: "phone" },
                { id: "diaChi-add", name: "Địa chỉ" },
                { id: "email-add", name: "Email", type: "email" },
                { id: "matKhau-add", name: "Mật khẩu", type: "password" }
            ],
            existingSdt: [<c:forEach items="${sdtt}" var="s">'${s}',</c:forEach>],
            existingSdtKH: [<c:forEach items="${sdtKhach}" var="sk">'${sk}',</c:forEach>],
            existingEmails: [<c:forEach items="${emaill}" var="e">'${e}',</c:forEach>],
            existingEmailsKH: [<c:forEach items="${emaillKhach}" var="ek">'${ek}',</c:forEach>]
        });

        // ===== UPDATE =====
        initValidation({
            formSelector: 'form[action^="/khach-hang/update"]',
            submitBtnId: "updateSubmit",
            fields: [
                { id: "update-ten", name: "Tên khách hàng" },
                { id: "update-gioitinh", name: "Giới tính" },
                { id: "update-ngaysinh", name: "Ngày sinh", type: "date" },
                { id: "update-sdt", name: "Số điện thoại", type: "phone" },
                { id: "update-diachi", name: "Địa chỉ" },
                { id: "update-email", name: "Email", type: "email" }
            ]
        });

    });
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
