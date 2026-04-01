<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ Hàng</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: black;
            padding: 10px 20px;
            color: white;
            position: relative;
        }

        .navbar-left {
            display: flex;
            align-items: center;
        }

        .navbar-left img {
            height: 50px;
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
            ransition: background-color 0.3s, transform 0.2s;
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

        .navbar-right a {
            color: white;
            font-size: 20px;
            position: relative;
        }
        .navbar-right a:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: scale(1.1);
        }
        .navbar-right a span {
            position: absolute;
            top: -10px;
            right: -10px;
            background-color: red;
            color: white;
            padding: 3px 6px;
            border-radius: 50%;
            font-size: 12px;
        }
        @keyframes slide {
            0% {
                transform: translateX(-100%);
            }
            100% {
                transform: translateX(100%);
            }
        }
        /* Discount banner */
        .discount-banner {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            background-color: white;
            color: black;
            font-size: 14px;
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
            overflow: hidden;
            z-index: 9999;
            animation: slide 19s linear infinite;
        }
        .navbar {
            margin-top: 40px;
        }
        .dropdown-menu {
            display: none;
            position: absolute;
            top: 50px;
            right: 20px;
            background-color: white;
            border: 1px solid #ccc;
            padding: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            z-index: 1000;
            border-radius: 5px;
        }

        .dropdown-menu a {
            display: block;
            color: black;
            text-decoration: none;
            padding: 8px 0;
        }

        .dropdown-menu a:hover {
            background-color: #f1f1f1;
        }

        .dropdown-menu button {
            background-color: black;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            text-align: left;
            margin-bottom: 10px;
        }

        .dropdown-menu button:last-child {
            margin-bottom: 0;
        }

        .dropdown-menu button:hover {
            background-color: red;
        }

        .cart-section {
            max-width: 900px;
            margin: 20px auto;
            padding: 0 20px;
            overflow: hidden;
        }

        .cart-section h2 {
            font-size: 24px;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .cart-container {
            padding: 20px;
            border: 1px solid #ddd;
            background-color: #f9f9f9;
            border-radius: 5px;
            margin-top: 10px;
        }

        .cart-title {
            font-weight: bold;
            font-size: 18px;
            margin-top: -10px;
            margin-bottom: 15px;
            text-align: left;
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        .cart-table th,
        .cart-table td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        .cart-table th {
            background-color: #f0f0f0;
            font-weight: bold;
        }

        .cart-table img {
            width: 80px;
            border-radius: 5px;
        }

        .product-details {
            text-align: left;
        }

        .product-info {
            text-align: left;
            display: flex;
            flex-direction: column;
            gap: 5px; /
        }

        .product-name,
        .product-price,
        .product-type {
            margin: 0;
        }

        .quantity-control {
            display: flex;
            align-items: center;
        }

        .quantity-control button {
            background-color: #f0f0f0;
            border: none;
            width: 30px;
            height: 30px;
            cursor: pointer;
        }

        .quantity-control input {
            width: 40px;
            text-align: center;
            border: 1px solid #ddd;
            margin: 0 5px;
        }

        .total-price,
        .discount-price {
            color: red;
            font-weight: bold;
        }

        .original-price {
            text-decoration: line-through;
            color: gray;
        }

        .action-button {
            background: none;
            border: none;
            cursor: pointer;
        }

        .action-button.view {
            color: #007bff;
        }

        .action-button.delete {
            color: #dc3545;
        }

        .cart-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 15px;
        }

        .back-button {
            background-color: #007bff;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        .back-button:hover {
            background-color: #0056b3;
        }

        .payment-summary {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .total-label {
            font-size: 18px;
            font-weight: bold;
        }

        .total-payment {
            color: red;
            font-size: 20px;
            font-weight: bold;
            margin-left: 5px;
        }

        .checkout-button {
            background-color: #f53d2d;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        .checkout-button:hover {
            background-color: #d13428;
        }

    </style>
</head>
<body>

<!-- Discount Banner -->
<%--<div class="discount-banner">--%>
<%--    VOUCHER 10K CHO ĐƠN 99K | VOUCHER 50K CHO ĐƠN 799K | FREESHIP MỌI ĐƠN TỪ 399K--%>
<%--</div>--%>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">
        <a href="trang-chu"><img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="Style life"></a>
<%--        <span style="color: white; font-size: 20px; margin-left: 10px;">OMEN SHOP</span>--%>
    </div>
    <div class="navbar-center">
        <form action="/trang-chu/tim">
            <div style="display: flex">
                <div class="search-bar">
                    <input type="text" placeholder="Bạn cần tìm gì?" name="Search">
                </div>
                <button class="search-button" type="submit">Tìm Kiếm</button>
            </div>
        </form>
    </div>

    <c:if test="${not empty message}">
        <script>
            alert("${message}");
            window.location.href = '/trang-chu/trang-chu'; // Đường dẫn đến trang chủ
        </script>
    </c:if>
    <c:if test="${not empty messaage}">
        <script>
            alert("${messaage}");
        </script>
    </c:if>
    <div class="navbar-right">
<%--        <a href="#" onclick="toggleDropdown()"><i class="fas fa-user"></i></a>--%>
<%--        <div id="profile-dropdown" class="dropdown-menu">--%>
<%--            <button onclick="window.location.href='/login'">Đăng Nhập</button>--%>
<%--            <button onclick="window.location.href='/register'">Đăng Ký</button>--%>
<%--        </div>--%>

        <a href="/trang-chu/thong-tin-khach-hang"><i class="fas fa-user"></i></a>
<%--        <a href="/home/cart"><i class="fas fa-shopping-cart"></i><span>0</span></a>--%>
    </div>

</div>

<!-- Giỏ hàng -->
<div class="cart-section">
    <h2><i class="fas fa-shopping-cart"></i> Giỏ hàng</h2>

    <!-- Kiểm tra nếu giỏ hàng rỗng -->
    <c:choose>
        <c:when test="${empty gioHangs}">
            <p class="empty-cart-message">Giỏ hàng của bạn đang trống. Hãy thêm sản phẩm vào giỏ hàng!</p>

            <button class="back-button" onclick="window.location.href='/trang-chu/trang-chu'">Quay lại</button>
        </c:when>
        <c:otherwise>
            <div class="cart-container">
                <table class="cart-table">
                    <thead>
                    <tr>
                        <th>Tên sản phẩm</th>
                        <th>Ảnh</th>
                        <th>Màu sắc</th>
                        <th>Kích cỡ</th>
                        <th>Thương hiệu</th>
                        <th>Số lượng</th>
                        <th>Giá</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${gioHangs}" var="gh">
                        <tr>
                            <td><img src="${gh.sanPhamChiTiet.sanPham.anh}" alt="${gh.sanPhamChiTiet.sanPham.id}" width="100px" height="100px"></td>
                            <td>${gh.sanPhamChiTiet.sanPham.ten}</td>
                            <td>${gh.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                            <td>${gh.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                            <td>${gh.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                            <td>${gh.so_luong}</td>
                            <td><fmt:formatNumber value="${gh.sanPhamChiTiet.gia_ban}" type="number" groupingUsed="true" /> Đ</td>
<%--                            <td>${gh.sanPhamChiTiet.gia_ban}</td>--%>
                            <td>
                                <form action="/trang-chu/bo-chon" method="POST">
                                    <input type="hidden" name="idGioHang" value="${gh.id_gio_hang}">
                                    <button>Bỏ chọn</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <div class="cart-footer">
                    <button class="back-button" onclick="window.location.href='/trang-chu/trang-chu'">Quay lại</button>
                    <div class="payment-summary">
                        <p class="total-label">Tổng thanh toán: <span class="total-payment">
                            <fmt:formatNumber value="${totalPayment}" type="number" groupingUsed="true" /> Đ
                        </span></p>
                        <form action="/trang-chu/thanh-toan-gio-hang" method="GET">
                            <c:forEach items="${gioHangs}" var="gh">
                                <input type="hidden" name="idGioHang" value="${gh.id_gio_hang}"/>
                            </c:forEach>
                            <button class="checkout-button" type="submit">Mua hàng</button>
                        </form>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>
<c:if test="${not empty message}">
    <div class="alert alert-success">
            ${message}
    </div>
</c:if>

<c:if test="${not empty error}">
    <div class="alert alert-danger">
            ${error}
    </div>
</c:if>
<script>

        document.getElementById('selectAll').addEventListener('change', function () {
        const checkboxes = document.querySelectorAll('.productCheckbox');
        checkboxes.forEach(checkbox => {
        checkbox.checked = this.checked;
    });
    });

// Hàm để chọn hoặc bỏ chọn tất cả checkbox dựa trên giá trị combobox
    function toggleSelectAll(selectElement) {
        // Lấy tất cả các checkbox
        var checkboxes = document.querySelectorAll('input[name="selectedProduct"]');

        if (selectElement.value === 'select-all') {
            checkboxes.forEach(function(checkbox) {
                checkbox.checked = true; // Chọn tất cả
            });
        } else if (selectElement.value === 'deselect-all') {
            checkboxes.forEach(function(checkbox) {
                checkbox.checked = false; // Bỏ chọn tất cả
            });
        }
    }
    function selectAllCheckboxes(source) {
        let checkboxes = document.querySelectorAll('.product-checkbox');
        checkboxes.forEach(checkbox => checkbox.checked = source.checked);
    }
</script>
</body>
</html>
