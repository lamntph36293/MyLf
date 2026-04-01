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
            color: #000000;
            border-collapse: collapse;
            /*border-radius: 10px;*/
            width: 100%;
            /*box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);*/
            border: 8px black;
            overflow: hidden;
            min-width: 1000px;
        }

        table th, table tfoot td {
            border: 1px solid #000000;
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
        <%--        <img src="${pageContext.request.contextPath}/images/hehe.jpg" alt="AvtCuaBan">--%>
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
            <li class="active"><a href="/thong-ke/san-pham-sap-het"><i class="fa-solid fa-boxes-stacked"></i> <span>Sản phẩm sắp hết</span></a></li>
        </ul>
    </div>
    <!-- Menu chính -->
    <div class="menu-section">
        <div class="menu-title">Main</div>
        <ul class="menu">
<%--            <li><a href="/trang-chu/trang-chu"><i class="fas fa-home"></i> <span>Trang Chủ</span></a></li>--%>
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

<div class="main-content"id="content">
    <div class="navbar">
        <span>Quản lý hoá đơn</span>
    </div>
    <div class="content">
        <div class="order-tracking-container">
            <ul class="progressbar">
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 1
            && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-hourglass-start"></i>
                    <p>Chờ xác nhận</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 2
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-check-circle"></i>
                    <p>Đã xác nhận</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 3
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-truck"></i>
                    <p>Đang giao hàng</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 4
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-box-open"></i>
                    <p>Đã giao hàng</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 5
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-check-double"></i>
                    <p>Thành công</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 6 ? 'active cancelled' : ''}">
                    <i class="fa fa-times-circle"></i>
                    <p>Hủy đơn hàng</p>
                </li>
            </ul>
        </div>

        <style>
            .order-tracking-container {
                width: 100%;
                margin: 30px auto;
            }
            .progressbar {
                counter-reset: step;
                display: flex;
                justify-content: space-between;
                padding: 0;
                margin: 0;
                list-style: none;
            }
            .progressbar li {
                text-align: center;
                position: relative;
                flex: 1;
                color: #999;
            }
            .progressbar li:before {
                content: counter(step);
                counter-increment: step;
                width: 35px;
                height: 35px;
                line-height: 35px;
                border: 2px solid #ddd;
                display: block;
                text-align: center;
                margin: 0 auto 10px auto;
                border-radius: 50%;
                background-color: #fff;
                font-weight: bold;
            }
            .progressbar li.active:before {
                border-color: #28a745;
                background: #28a745;
                color: #fff;
            }
            .progressbar li:after {
                content: '';
                position: absolute;
                width: 100%;
                height: 2px;
                background-color: #ddd;
                top: 17px;
                left: -50%;
                z-index: -1;
            }
            .progressbar li:first-child:after {
                content: none;
            }
            .progressbar li.active {
                color: #28a745;
            }
            .progressbar li.active + li:after {
                background-color: #28a745;
            }
            .progressbar li i {
                font-size: 20px;
                display: block;
                margin-bottom: 5px;
            }
            .progressbar li.cancelled,
            .progressbar li.cancelled:before {
                border-color: #dc3545 !important;
                background: #dc3545 !important;
                color: #fff !important;
            }
            .table-bill-info{
                max-width: 1000px;
                height: auto;
                margin: 24px 10px 15px 0px;
                background-color: white;
                border: 1px solid black;
            }
            .table-bill-info p{
                font-weight: bold;
            }
        </style>

        <br>

        <div style="display: flex; justify-content: space-between; align-items: center">
            <div style="float: left; margin-left: 20px">
                <h4>Thông tin khách hàng</h4>
            </div>
            <div style="float: right; margin-left: 20px; display: flex">
                <button type="button" class="btn btn-success" data-bs-toggle="modal"data-bs-target="#ghiChuModal">
                    Ghi chú
                </button>

                <div class="modal fade" id="ghiChuModal" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog">
                        <div class="modal-content">
                            <form id="formGhiChu" action="/hoa-don/update-ghi-chu" method="post">
                                <div class="modal-header">
                                    <h5 class="modal-title">Ghi chú</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    <input type="hidden" name="idHoaDon" value="${hoaDon.id_hoa_don}">

                                    <textarea class="form-control" name="ghiChu" rows="5">${hoaDon.ghi_chu}</textarea>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                                    <button type="button" class="btn btn-primary" onclick="submitGhiChu()">Cập nhật</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

            <%--            <form action="/hoa-don/giam-trang-thai" method="post">--%>
                <%--                <input type="hidden" value="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang}" name="idTrangThai">--%>
                <%--                <input type="hidden" value="${hoaDon.id_hoa_don}" name="idHoaDon">--%>
                <%--                <button class="btn btn-primary"--%>
                <%--                ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 6 ? 'disabled' : ''} ||--%>
                <%--                ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 5 ? 'disabled' : ''}>Trạng thái trước đó</button>--%>
                <%--            </form>--%>
                <input type="text" value="${hoaDon.trangThaiDonHang.loaitt}" class="form-control d-inline-block" style="width: auto; display: inline-block; vertical-align: middle; height: 36px; margin-left: 10px" readonly>
                <form action="/hoa-don/tang-trang-thai" method="post" onsubmit="return confirmNextStatus(event)">
                    <input type="hidden" value="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang}" name="idTrangThai">
                    <input type="hidden" value="${hoaDon.id_hoa_don}" name="idHoaDon">
                    <button class="btn btn-warning" style="margin-left: 10px"
                    ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 6 ? 'disabled' : ''} &&
                    ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 5 ? 'disabled' : ''}>Trạng thái tiếp theo</button>
                </form>
                <form action="/hoa-don/huy-trang-thai" method="post" onsubmit="return confirmCancel(event)">
                    <input type="hidden" value="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang}" name="idTrangThai">
                    <input type="hidden" value="${hoaDon.id_hoa_don}" name="idHoaDon">
                    <button class="btn btn-danger" style="margin-left: 10px"
                    ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 6 ? 'disabled' : ''} &&
                    ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 3 ? 'disabled' : ''}>
                        Hủy hóa đơn
                    </button>
                </form>
            </div>
        </div>
        <%--        <form action="/hoa-don/chuyen-trang-thai" method="post">--%>
        <%--            <div style="float: right">--%>
        <%--                <label for="trangThai"><h4>Sửa trạng thái giao hàng:</h4></label>--%>
        <%--                <select id="trangThai" name="trangThai">--%>
        <%--                    <option value="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang}" hidden selected>--%>
        <%--                        --%>
        <%--                    </option>--%>
        <%--                    <c:forEach items="${trangThaiDonHang}" var="ttdh">--%>
        <%--                        <option value="${ttdh.id_trang_thai_don_hang}">${ttdh.loaitt}</option>--%>
        <%--                    </c:forEach>--%>
        <%--                </select>--%>

        <%--                <!-- Input hiển thị ID hóa đơn -->--%>
        <%--                <input type="text" value="${hoaDon.id_hoa_don}" name="idHoaDon">--%>

        <%--                <button type="submit">Lưu</button>--%>
        <%--            </div>--%>
        <%--        </form>--%>
        <br>

        <script>
            function confirmUpdate() {
                // Hiển thị alert khi người dùng nhấn "Lưu"
                alert("Trạng thái đã được cập nhật thành công!");
                return true; // Cho phép gửi form
            }
        </script>

        <div style="display: flex">
            <div class="table-bill-info">
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Tên khách hàng: </p>
                    ${hoaDon.khachHang.tenKhachHang}
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Số điện thoại: </p>
                    ${empty hoaDon.sdt ? "Thanh toán tại quầy" : hoaDon.sdt}
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Email: </p>
                    ${empty hoaDon.email ? "Thanh toán tại quầy" : hoaDon.email}
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Địa chỉ: </p>
                    ${empty hoaDon.diachi ? "Thanh toán tại quầy" : hoaDon.diachi}
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Đơn giá: </p>
                    <fmt:formatNumber value="${hoaDon.tong_tien - hoaDon.phi_van_chuyen + hoaDon.voucher.gia_tri}" type="number" groupingUsed="true" /> Đ
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Mã giảm giá: </p>
                    <c:choose>
                        <c:when test="${hoaDon.voucher != null and hoaDon.voucher.gia_tri > 0}">
                            <fmt:formatNumber value="${hoaDon.voucher.gia_tri}" type="number" groupingUsed="true" /> Đ
                        </c:when>
                        <c:otherwise>
                            Không áp dụng
                        </c:otherwise>
                    </c:choose>
                </div>

                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Phí vận chuyển: </p>
                    <fmt:formatNumber value="${hoaDon.phi_van_chuyen}" type="number" groupingUsed="true" /> Đ
                </div>
                <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                    <p>Tổng tiền: </p>
                    <fmt:formatNumber value="${hoaDon.tong_tien}" type="number" groupingUsed="true" /> Đ
                </div>
            </div>
            <div style="width: 80%">
                <table class="table mt-4" id="customerTable">
                    <thead>
                    <tr>
                        <%--                <th scope="col">Id hóa đơn chi tiết</th>--%>
                        <th scope="col">Mã hóa đơn</th>
                        <th scope="col">Id hóa đơn</th>
                        <th scope="col">Tên sản phẩm</th>
                        <th scope="col">Kích cỡ</th>
                        <th scope="col">Màu sắc</th>
                        <th scope="col">Thương hiệu</th>
                        <th scope="col">Số lượng</th>
                        <th scope="col">Đơn giá</th>
<%--                        <th scope="col">Thành tiền</th>--%>
                        <%--                <th scope="col">Thao tác</th>--%>
                        <%--                <th scope="col">Trạng thái</th>--%>

                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${hoaDonChiTiet}" var="hdct">
                        <tr>
                                <%--                    <td>${hdct.id_hoa_don_ct}</td>--%>
                            <td>${hoaDon.ma_hd}</td>
                            <td>${hdct.id_hoa_don}</td>
                            <td>${hdct.sanPhamChiTiet.sanPham.ten}</td>
                            <td>${hdct.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                            <td>${hdct.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                            <td>${hdct.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                            <td>${hdct.soluong}</td>
                                <%--                    <td>${hdct.don_gia}</td>--%>
                            <td><fmt:formatNumber value="${hdct.don_gia}" type="number" groupingUsed="true" /> Đ</td>
                                <%--                    <td>${hdct.thanh_tien}</td>--%>
<%--                            <td><fmt:formatNumber value="${hdct.don_gia * hdct.soluong}" type="number" groupingUsed="true" /> Đ</td>--%>
                                <%--                    <td>${hdct.trang_thai}</td>--%>

                                <%--                    <td>--%>
                                <%--                        <form action="/hoa-don/hoa-don-chi-tiet" method="post">--%>
                                <%--                            <button type="submit" name="id_hoa_don" value="${hd.id_hoa_don}">--%>
                                <%--                                Chọn--%>
                                <%--                            </button>--%>
                                <%--                        </form>--%>
                                <%--                    </td>--%>

                                <%--                    <td>--%>
                                <%--                        <a href="update/${kh.id}">--%>
                                <%--                            <button class="btn btn-warning">--%>
                                <%--                                <i class="fas fa-edit"></i>--%>
                                <%--                            </button>--%>
                                <%--                        </a>--%>
                                <%--                        <a href="detail/${kh.id}">--%>
                                <%--                            <button class="btn btn-primary">--%>
                                <%--                                <i class="fas fa-info-circle"></i>--%>
                                <%--                            </button>--%>
                                <%--                        </a>--%>
                                <%--                            &lt;%&ndash;                        <a href="delete/${kh.id}">&ndash;%&gt;--%>
                                <%--                            &lt;%&ndash;                            <button class="btn btn-danger">&ndash;%&gt;--%>
                                <%--                            &lt;%&ndash;                                <i class="fas fa-trash-alt"></i>&ndash;%&gt;--%>
                                <%--                            &lt;%&ndash;                            </button>&ndash;%&gt;--%>
                                <%--                            &lt;%&ndash;                        </a>&ndash;%&gt;--%>

                                <%--                    </td>--%>

                                <%--                        <a href=khach-hang/detail/${kh.id}"><button class="btn btn-detail">Detail</button></a>--%>

                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        <form action="/hoa-don/hoa-don" method="get">
            <button type="submit" class="btn btn-primary">
                Quay lại hóa đơn
            </button>
        </form>
        <div class="pagination mt-4">
            <nav aria-label="Page navigation">
                <ul class="pagination justify-content-center">
                    <c:if test="${currentPage > 1}">
                        <li class="page-item">
                            <a class="page-link" href="?page=${currentPage - 1}&size=5" aria-label="Previous">
                                <span aria-hidden="true">&laquo;</span>
                            </a>
                        </li>
                    </c:if>
                    <c:forEach var="i" begin="1" end="${totalPages}">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link" href="?page=${i}&size=5">${i}</a>
                        </li>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <li class="page-item">
                            <a class="page-link" href="?page=${currentPage + 1}&size=5" aria-label="Next">
                                <span aria-hidden="true">&raquo;</span>
                            </a>
                        </li>
                    </c:if>
                </ul>
            </nav>
        </div>
    </div>
</div>
<!-- SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    function submitGhiChu() {
        Swal.fire({
            icon: 'success',
            title: 'Cập nhật thành công!',
            // text: 'Trang sẽ chuyển sau 5 giây...',
            showConfirmButton: false,
            timer: 3000
        });

        setTimeout(() => {
            document.getElementById("formGhiChu").submit();
        }, 3000);
    }

    function confirmNextStatus(event) {
        event.preventDefault();
        const form = event.target;
        const idHoaDon = form.querySelector('input[name="idHoaDon"]').value;
        const idTrangThai = form.querySelector('input[name="idTrangThai"]').value;

        // Chỉ kiểm tra khi ở trạng thái "Chờ xác nhận" (id = 1)
        if (idTrangThai == 1) {
            // Gọi API kiểm tra số lượng
            fetch('/hoa-don/kiem-tra-so-luong?idHoaDon=' + idHoaDon)
                .then(response => response.json())
                .then(data => {
                    if (data.hetHang) {
                        // Hiển thị thông báo sản phẩm hết hàng
                        let danhSachHTML = '<ul style="text-align: left; margin: 10px 0;">';
                        data.danhSach.forEach(sp => {
                            danhSachHTML += '<li style="margin: 5px 0;">' + sp + '</li>';
                        });
                        danhSachHTML += '</ul>';

                        Swal.fire({
                            title: '⚠️ Sản phẩm đã hết hàng!',
                            html: '<p>Các sản phẩm sau không đủ số lượng trong kho:</p>' + danhSachHTML +
                                '<p style="margin-top: 10px; color: #d33;">Vui lòng hủy đơn hàng hoặc liên hệ khách hàng.</p>',
                            icon: 'error',
                            showCancelButton: true,
                            confirmButtonColor: '#d33',
                            cancelButtonColor: '#6c757d',
                            cancelButtonText: '<i class="fas fa-arrow-left"></i> Quay lại',
                            confirmButtonText: '<i class="fas fa-times-circle"></i> Hủy đơn hàng',
                            customClass: {
                                confirmButton: 'btn-lg',
                                cancelButton: 'btn-lg'
                            }
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Chuyển sang form hủy đơn
                                huyDonHangTrucTiep(idHoaDon);
                            }
                        });
                    } else {
                        // Số lượng đủ, hiển thị xác nhận bình thường
                        Swal.fire({
                            title: 'Xác nhận chuyển trạng thái?',
                            text: "Bạn có chắc chắn muốn chuyển sang trạng thái tiếp theo không?",
                            icon: 'question',
                            showCancelButton: true,
                            confirmButtonColor: '#28a745',
                            cancelButtonColor: '#6c757d',
                            cancelButtonText: 'Quay lại',
                            confirmButtonText: 'Chuyển trạng thái',
                        }).then((result) => {
                            if (result.isConfirmed) {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Chuyển trạng thái thành công!',
                                    confirmButtonText: 'OK'
                                }).then(() => {
                                    form.submit();
                                });
                            }
                        });
                    }
                })
                .catch(error => {
                    console.error('Lỗi kiểm tra số lượng:', error);
                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi hệ thống',
                        text: 'Không thể kiểm tra số lượng sản phẩm. Vui lòng thử lại!',
                        confirmButtonText: 'OK'
                    });
                });
        } else {
            // Các trạng thái khác, xác nhận bình thường
            Swal.fire({
                title: 'Xác nhận chuyển trạng thái?',
                text: "Bạn có chắc chắn muốn chuyển sang trạng thái tiếp theo không?",
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#28a745',
                cancelButtonColor: '#6c757d',
                cancelButtonText: 'Quay lại',
                confirmButtonText: 'Chuyển trạng thái',
            }).then((result) => {
                if (result.isConfirmed) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Chuyển trạng thái thành công!',
                        confirmButtonText: 'OK'
                    }).then(() => {
                        form.submit();
                    });
                }
            });
        }

        return false;
    }

    function huyDonHangTrucTiep(idHoaDon) {
        Swal.fire({
            title: 'Hủy đơn hàng',
            input: 'textarea',
            inputValue: 'Sản phẩm hết hàng',
            inputPlaceholder: 'Nhập lý do hủy hóa đơn...',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            cancelButtonText: 'Quay lại',
            confirmButtonText: 'Đồng ý hủy',
            inputValidator: (value) => {
                if (!value) {
                    return 'Vui lòng nhập lý do trước khi hủy!';
                }
            }
        }).then((result) => {
            if (result.isConfirmed) {
                Swal.fire({
                    icon: 'success',
                    title: 'Đơn hàng đã bị hủy',
                    confirmButtonText: 'OK'
                }).then(() => {
                    // Tạo form tạm để submit
                    const form = document.createElement('form');
                    form.method = 'POST';
                    form.action = '/hoa-don/huy-trang-thai';

                    const inputIdHoaDon = document.createElement('input');
                    inputIdHoaDon.type = 'hidden';
                    inputIdHoaDon.name = 'idHoaDon';
                    inputIdHoaDon.value = idHoaDon;

                    const inputIdTrangThai = document.createElement('input');
                    inputIdTrangThai.type = 'hidden';
                    inputIdTrangThai.name = 'idTrangThai';
                    inputIdTrangThai.value = '1';

                    const inputLyDo = document.createElement('input');
                    inputLyDo.type = 'hidden';
                    inputLyDo.name = 'lyDoHuy';
                    inputLyDo.value = result.value;

                    form.appendChild(inputIdHoaDon);
                    form.appendChild(inputIdTrangThai);
                    form.appendChild(inputLyDo);

                    document.body.appendChild(form);
                    form.submit();
                });
            }
        });
    }

    function confirmCancel(event) {
        event.preventDefault();

        Swal.fire({
            title: 'Bạn muốn hủy đơn hàng?',
            input: 'textarea',
            inputPlaceholder: 'Nhập lý do hủy hóa đơn...',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            cancelButtonText: 'Quay lại',
            confirmButtonText: 'Đồng ý hủy',
            inputValidator: (value) => {
                if (!value) {
                    return 'Vui lòng nhập lý do trước khi hủy!';
                }
            }
        }).then((result) => {
            if (result.isConfirmed) {
                Swal.fire({
                    icon: 'success',
                    title: 'Đơn hàng đã bị hủy',
                    // text: 'Lý do: ' + result.value,
                    confirmButtonText: 'OK'
                }).then(() => {
                    const form = event.target;

                    // Tạo input hidden chứa lý do hủy
                    const hiddenInput = document.createElement("input");
                    hiddenInput.type = "hidden";
                    hiddenInput.name = "lyDoHuy";
                    hiddenInput.value = result.value;

                    form.appendChild(hiddenInput);
                    form.submit();
                });
            }
        });

        return false;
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
    function toggleSidebar() {
        document.getElementById('sidebar').classList.toggle('collapsed');
        document.getElementById('content').classList.toggle('collapsed');
        document.querySelector('.navbar').classList.toggle('collapsed');
    }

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
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
