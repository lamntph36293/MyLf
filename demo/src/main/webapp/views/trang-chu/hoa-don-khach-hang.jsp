<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách hóa đơn</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: white;
            color: black;
        }
        .custom-toast {
            min-width: 340px;
            border-radius: 12px;
            box-shadow: 0 10px 28px rgba(0,0,0,0.18);
            overflow: hidden;
            animation: slideIn 0.4s ease;
        }

        .toast-header {
            font-size: 15px;
            font-weight: 600;
            background: transparent;
            border-bottom: 1px solid rgba(0,0,0,0.05);
        }

        .toast-body {
            font-size: 14px;
            line-height: 1.6;
        }

        .toast-icon i {
            font-size: 18px;
        }

        .toast-error {
            background-color: #fff;
            border-left: 5px solid #dc3545;
        }

        .toast-error .toast-icon,
        .toast-error .toast-header {
            color: #dc3545;
        }

        .toast-warning {
            background-color: #fff;
            border-left: 5px solid #ffc107;
        }

        .toast-warning .toast-icon,
        .toast-warning .toast-header {
            color: #856404;
        }

        .toast-success {
            background-color: #fff;
            border-left: 5px solid #198754;
        }

        .toast-success .toast-icon,
        .toast-success .toast-header {
            color: #198754;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .filter-box {
            background: #f8f9fa;
            border-radius: 14px;
            padding: 18px 20px;
            border: 1px solid #e3e6ea;
        }

        .table thead th {
            background-color: #f1f3f5;
            font-weight: 600;
            text-align: center;
        }

        .table tbody td {
            text-align: center;
            vertical-align: middle;
        }
        .table th {
            background-color: #f1f3f5;
            font-size: 14px;
            text-align: center;
        }

        .table td {
            font-size: 14px;
            vertical-align: middle;
        }

        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }
        form .form-control,
        form .form-select {
            font-size: 14px;
            padding: 8px 10px;
        }

        /* Button */
        .btn {
            border-radius: 6px;
            font-size: 14px;
        }
        .btn-custom {
            background-color: #4caf50;
            color: white;
        }
        .btn-custom:hover {
            background-color: #45a049;
        }

        .card {
            border-radius: 15px;
            overflow: hidden;
        }

        .card-header {
            background-color: #17a2b8;
            color: white;
        }
        .pagination-container {
            display: grid;
            grid-template-columns: 1fr auto 1fr;
            align-items: center;
            margin-top: 20px;
        }
        .pagination-left {
            justify-self: start;
        }

        .pagination-center {
            justify-self: center;
        }

        .pagination-right {
            justify-self: end;
        }
        .pagination .page-item .page-link {
            color: black;
        }

        .pagination .page-item.active .page-link {
            background-color: #17a2b8;
            border-color: #17a2b8;
        }

        .pagination {
            display: inline-flex;
            list-style-type: none;
            padding: 0;
            margin: 0;
        }

        .pagination a {
            padding: 6px 12px;
            margin: 0 3px;
            border-radius: 6px;
            text-decoration: none;
            border: 1px solid #dee2e6;
            color: #000;
        }

        .pagination a.active {
            background-color: #0d6efd;
            color: #fff;
        }
        .pagination a:hover {
            background-color: #007bff;
            color: #fff;
            border-color: #007bff;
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

        .summary-card {
            background: #ffffff;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            text-align: center;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .summary-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        .summary-title {
            font-size: 14px;
            color: #6c757d;
            margin-bottom: 6px;
            font-weight: 500;
        }

        .summary-value {
            font-size: 22px;
            font-weight: 700;
        }
    </style>
</head>
<body>
<c:if test="${not empty toastMessage}">
    <div class="toast-container position-fixed top-0 end-0 p-3">
        <div class="toast show custom-toast auto-hide
            ${toastType == 'error' ? 'toast-error' :
              toastType == 'warning' ? 'toast-warning' : 'toast-success'}"
             role="alert">

            <div class="toast-header">
                <span class="toast-icon me-2">
                    <c:choose>
                        <c:when test="${toastType == 'error'}">
                            <i class="bi bi-x-circle-fill"></i>
                        </c:when>
                        <c:when test="${toastType == 'warning'}">
                            <i class="bi bi-exclamation-triangle-fill"></i>
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-check-circle-fill"></i>
                        </c:otherwise>
                    </c:choose>
                </span>

                <strong class="me-auto">${toastTitle}</strong>
                <button type="button" class="btn-close" data-bs-dismiss="toast"></button>
            </div>

            <div class="toast-body">
                    ${toastMessage}
            </div>
        </div>
    </div>
</c:if>

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header text-center">
            <h2>Hóa đơn của bạn</h2>
        </div>
        <div class="filter-box mb-4">
            <form method="get" action="/trang-chu/hoa-don-khach-hang"
                  class="row g-3 align-items-end">

                <div class="col-md-3">
                    <label class="form-label fw-semibold">Mã hóa đơn</label>
                    <input type="text" name="maHd" class="form-control"
                           value="${maHd}" placeholder="VD: HD001">
                </div>

                <div class="col-md-2">
                    <label class="form-label fw-semibold">Tiền từ</label>
                    <input type="number" name="minTien" class="form-control" placeholder="VD: 100000" min="0" max="100000000"
                           value="${minTien}">
                </div>

                <div class="col-md-2">
                    <label class="form-label fw-semibold">Tiền đến</label>
                    <input type="number" name="maxTien" class="form-control" placeholder="VD: 100000" min="0" max="100000000"
                           value="${maxTien}">
                </div>

                <div class="col-md-2">
                    <label class="form-label fw-semibold">Từ ngày</label>
                    <input type="date" name="fromDate" class="form-control"
                           value="${fromDate}">
                </div>

                <div class="col-md-2">
                    <label class="form-label fw-semibold">Đến ngày</label>
                    <input type="date" name="toDate" class="form-control"
                           value="${toDate}">
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Sắp xếp</label>
                    <select name="sort" class="form-select">
                        <option value="newest" ${sort == 'newest' ? 'selected' : ''}>
                            Mới nhất
                        </option>
                        <option value="oldest" ${sort == 'oldest' ? 'selected' : ''}>
                            Cũ nhất
                        </option>
                    </select>
                </div>
                <div class="col-md-2 d-flex gap-2">
                    <button class="btn btn-primary w-100">
                        <i class="bi bi-funnel"></i> Lọc
                    </button>
                    <a href="/trang-chu/hoa-don-khach-hang"
                       class="btn btn-outline-secondary w-100">
                        Làm mới
                    </a>
                </div>
            </form>
            <div class="row mb-4 mt-4">
                <div class="col-md-4">
                    <div class="summary-card"data-bs-toggle="tooltip"
                         title="Tổng số hóa đơn theo bộ lọc hiện tại">
                        <div class="summary-title">Tổng hóa đơn</div>

                        <div class="summary-value">${tongHoaDon}</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="summary-card border-primary"data-bs-toggle="tooltip"
                         title="Tổng tiền được tính từ các hóa đơn có trạng thái Thành công">
                        <div class="summary-title">Tổng tiền đã thanh toán</div>
                        <div class="summary-value text-primary">
                            <fmt:formatNumber value="${tongTienDaMua}" type="number" groupingUsed="true"/> ₫
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="summary-card">
                        <div class="summary-title">Tổng tiền theo bộ lọc</div>
                        <div class="summary-value text-success" data-bs-toggle="tooltip"
                             title="Tổng tiền của danh sách hóa đơn đang hiển thị">
                            <fmt:formatNumber value="${tongTien}" type="number" groupingUsed="true"/> ₫
                        </div>
                    </div>
                </div>
            </div>
            <table class="table table-hover mt-4" id="customerTable">
                <thead>
                <tr>
                    <th scope="col">Mã hóa đơn</th>
                    <th scope="col">Tên khách hàng</th>
                    <th scope="col">Tên người nhận</th>
                    <th scope="col">Loại hóa đơn</th>
                    <th scope="col">Tổng tiền</th>
                    <th scope="col">Ngày tạo</th>
                    <th scope="col">Trạng thái</th>
                    <th scope="col">Thao tác</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${hoaDons}" var="hd">
                    <tr>
                        <td>${hd.ma_hd}</td>
                        <td>${hd.khachHang.tenKhachHang}</td>
                        <td>${hd.ten_nguoi_nhan}</td>
                        <td>${hd.id_loai_hoa_don == 1 ? "Tại quầy" : "Trực tuyến"}</td>
<%--                        <td>${hd.tong_tien}</td>--%>
                        <td><fmt:formatNumber value="${hd.tong_tien}" type="number" groupingUsed="true" /> Đ</td>
                        <td>
                            <fmt:formatDate value="${hd.ngay_tao}" pattern="yyyy-MM-dd" />
                        </td>
                        <td><span class="badge
        <c:choose>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 1}">bg-warning text-dark</c:when>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 2}">bg-primary</c:when>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 3}">bg-info text-dark</c:when>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 4}">bg-secondary</c:when>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 5}">bg-success</c:when>
            <c:when test="${hd.trangThaiDonHang.id_trang_thai_don_hang == 6}">bg-danger</c:when>
        </c:choose>
    ">
                                ${hd.trangThaiDonHang.loaitt}
                        </span></td>
                        <td>
                            <form action="/trang-chu/hoa-don-chi-tiet-kh" method="get">
                                <input type="hidden" name="idHoaDon" value="${hd.id_hoa_don}">
                                <button class="btn btn-warning" type="submit">Chọn</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            <div class="pagination-container mt-4">
                <div class="pagination-left">
                    <a href="/trang-chu/thong-tin-khach-hang"
                       class="btn btn-outline-warning">
                        ← Quay lại
                    </a>
                </div>
                <div class="pagination-center">
                <nav aria-label="Page navigation">
                    <ul class="pagination justify-content-center">
                        <c:if test="${currentPage > 1}">
                            <a href="?page=${currentPage - 1}&size=${size}&maHd=${maHd}&minTien=${minTien}&maxTien=${maxTien}&fromDate=${fromDate}&toDate=${toDate}&sort=${sort}">Trước</a>
                        </c:if>
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <a href="?page=${i}&size=${size}&maHd=${maHd}&minTien=${minTien}&maxTien=${maxTien}&fromDate=${fromDate}&toDate=${toDate}&sort=${sort}" class="${i == currentPage ? 'active' : ''}">
                                    ${i}
                            </a>
                        </c:forEach>
                        <c:if test="${currentPage < totalPages}">
                            <a href="?page=${currentPage + 1}&size=${size}&maHd=${maHd}&minTien=${minTien}&maxTien=${maxTien}&fromDate=${fromDate}&toDate=${toDate}&sort=${sort}">Tiếp</a>
                        </c:if>
                    </ul>
                </nav>
                </div>
                <div class="pagination-right">
                    <select id="recordsPerPage" onchange="changePageSize(this.value)">
                        <option value="5" ${size == 5 ? 'selected' : ''}>5 bản ghi / trang</option>
                        <option value="10" ${size == 10 ?    'selected' : ''}>10 bản ghi / trang</option>
                        <option value="20" ${size == 20 ? 'selected' : ''}>20 bản ghi / trang</option>
                        <option value="50" ${size == 50 ? 'selected' : ''}>50 bản ghi / trang</option>
                    </select>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
    setTimeout(() => {
        const toast = document.querySelector('.toast.auto-hide');
        if (toast) {
            toast.classList.remove('show');
        }
    }, 4000);
    document.querySelectorAll('[data-bs-toggle="tooltip"]').forEach(el => {
        new bootstrap.Tooltip(el);
    });
    function changePageSize(size) {
        const url = new URL(window.location.href);
        url.searchParams.set("size", size);
        url.searchParams.set("page", 1);
        window.location.href = url.toString();
    }
</script>
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
</body>
</html>
