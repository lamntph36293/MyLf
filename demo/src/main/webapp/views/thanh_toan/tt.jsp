<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
            display: flex;
        }

        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: black;
            padding: 10px 20px;
            color: white;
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
            transition: background-color 0.3s, transform 0.2s;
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

        .main-container {
            margin-left: 10px;
            padding: 20px;
            display: flex;
            width: 100%;
            margin-top: 60px;
        }

        .sidebar {
            width: 250px;
            background: #f5f5f5;
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            position: fixed;
            left: 0;
            top: 80px;
            height: calc(100vh - 80px);
            box-shadow: 2px 0 5px rgba(0,0,0,0.1);
        }

        .sidebar button {
            display: block;
            width: 100%;
            padding: 15px;
            margin-bottom: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            background: #ddd;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .sidebar button.active {
            background: #007bff;
            color: #fff;
        }

        .sidebar button:hover:not(.active) {
            background: #ccc;
        }

        .checkout-container {
            flex: 1;
            margin-left: 270px; /* Space for sidebar */
            max-width: 900px;
            margin-right: 20px;
            padding: 20px;
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            min-height: calc(100vh - 120px);
        }

        .product-summary {
            margin-bottom: 20px;
        }

        .product-summary h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 15px;
        }

        .product-table {
            width: 100%;
            border-collapse: collapse;
        }

        .product-table th,
        .product-table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        .product-table th {
            background-color: #f0f0f0;
            font-weight: bold;
        }

        .product-table img {
            width: 80px;
            border-radius: 5px;
        }

        .address-section {
            margin-bottom: 20px;
        }

        .address-section h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 15px;
        }

        .address-section input, .voucher-section input, .note-section textarea {
            width: 100%;
            max-width: 100%;
            padding: 10px;
            margin: 5px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }
        .address-section .save-address-button {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }
        /* Payment Method Section */
        .payment-method-section select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        /* Voucher Section */
        .voucher-display {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .voucher-button {
            background-color: #007bff;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .voucher-button:hover {
            background-color: #0056b3;
        }

        .voucher-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            padding: 30px;
            border-radius: 8px;
            width: 400px;
            text-align: center;
        }

        .voucher-list {
            margin: 20px 0;
            text-align: left;
        }

        .voucher-item {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .voucher-image {
            width: 70px;
            height: 70px;
            margin-right: 15px;
        }

        .voucher-info {
            flex-grow: 1;
        }

        .modal-actions {
            display: flex;
            justify-content: space-between;
        }

        .modal-close,
        .modal-confirm {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .modal-close {
            background-color: #ddd;
        }

        .modal-confirm {
            background-color: #007bff;
            color: white;
        }

        .modal-confirm:hover {
            background-color: #0056b3;
        }

        .summary-section {
            margin-top: 20px;
            padding: 20px;
            border-top: 1px solid #ddd;
        }

        .summary-section h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 15px;
        }

        .summary-details {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 16px;
        }

        .summary-details .label {
            font-weight: bold;
            color: #333;
        }

        .total-payment {
            font-size: 20px;
            color: red;
            font-weight: bold;
        }
        .btn-ok {
            background-color: green;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            width: 100%;
            font-size: 18px;
            cursor: pointer;
        }

        .btn {
            background-color: #f53d2d;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            width: 100%;
            font-size: 18px;
            cursor: pointer;
        }
        .btn.show {
            display: block;
        }
        .btn:hover {
            background-color: #d13428;
        }
        .custom-select {
            margin: 5px 0px 5px 0px;
        }

        .custom-select label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .custom-select select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 12px;
            appearance: none;
            background-repeat: no-repeat;
            background-size: 15px;
        }
        .custom-select select:focus {
            border-color: #007bff;
            outline: none;
        }

        .form-container {
            display: none;
        }
        .form-container.active {
            display: block;
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="navbar-left">
        <a href="trang-chu"><img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt="Style life"></a>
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
            window.location.href = '/trang-chu/trang-chu';
        </script>
    </c:if>
    <c:if test="${not empty messaage}">
        <script>
            alert("${messaage}");
        </script>
    </c:if>
    <div class="navbar-right">
        <a href="/trang-chu/gio-hang"><i class="fas fa-shopping-cart"></i></a>
    </div>
</div>

<div class="main-container">
    <div class="sidebar">
        <button id="btnCOD" class="active">Thanh toán khi nhận hàng</button>
        <button id="btnVNPAY">Thanh toán VNPAY</button>
    </div>

    <div class="checkout-container">
        <div id="formCOD" class="form-container active">
            <form action="/trang-chu/add-mua-ngay" method="POST">
                <div class="product-summary">
                    <h2>Sản phẩm đã chọn</h2>
                    <table class="product-table">
                        <thead>
                        <tr>
                            <th>Ảnh sản phẩm</th>
                            <th>Tên sản phẩm</th>
                            <th>Size</th>
                            <th>Màu sắc</th>
                            <th>Thương hiệu</th>
                            <th>Số lượng</th>
                            <th>Giá</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td><img src="${sanPhamChiTiet.sanPham.anh}" alt="${gh.sanPhamChiTiet.sanPham.id}" width="100px" height="100px"></td>
                            <td>${sanPhamChiTiet.sanPham.ten}</td>
                            <td>${sanPhamChiTiet.kichCo.ten_kich_co}</td>
                            <td>${sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                            <td>${sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                            <td style="text-align: center;">
                                <div style="display: flex; align-items: center; margin: 10px 0;">
                                    <button type="button" class="quantity-btn decrease" style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer;">-</button>
                                    <input
                                            type="text"
                                            class="quantity-input"
                                            style="background-color: white; width: 40px; height: 20px; text-align: center; border-radius: 5px; margin: 0 5px;"
                                            value="1"
                                            name="soLuongBH"
                                            data-price="${sanPhamChiTiet.gia_ban}"
                                            max="${sanPhamChiTiet.so_luong_ton}"
                                    >
                                    <button ${sanPhamChiTiet.so_luong_ton == sanPhamChiTiet.so_luong_ton ? 'disable' : ''}
                                            type="button" class="quantity-btn increase"
                                            style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer;">
                                        +
                                    </button>
                                </div>
                            </td>
                            <td>${sanPhamChiTiet.gia_ban}₫</td>
                        </tr>
                        </tbody>
                    </table>
                </div>

                <input type="hidden" name="idSanPhamChiTiet" value="${param.idSanPhamChiTiet}">
                <div class="address-section">
                    <h2>Địa chỉ nhận hàng</h2>
                    <input type="text" name="tenNguoiNhan" placeholder="Tên người nhận" required value="${khachHang.tenKhachHang}">
                    <input type="text" name="soDienThoai" placeholder="Số điện thoại" required value="${khachHang.sdt}">
                    <input type="email" name="email" placeholder="Email" required value="${khachHang.email}">


                    <div style="display: flex; justify-content: space-between;">
                        <div style="width: 68%">
                            <div class="custom-select">
                                <select name="tinhThanhPho" id="tinhThanhPhoCOD" required>
                                    <option disabled selected value="">Chọn Tỉnh/Thành phố</option>
                                    <c:forEach items="${tinhThanhs}" var="tinh">
                                        <option value="${tinh}">${tinh}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div id="shipping-info-cod" style="font-weight: bold; font-size: 12px; color: green;"></div>
                            <input type="hidden" name="phiVanChuyen" id="phiVanChuyenCOD" value="0">
                            <input type="text" name="diaChi" placeholder="Địa chỉ cụ thể" required>
                            <div class="custom-select">
                                <select name="voucher" id="voucher" >
                                    <option value="" disabled selected hidden>-- Chọn mã giảm giá --</option>
                                    <option value="0">Không dùng mã giảm giá</option>
                                    <c:forEach items="${todayVoucher}" var="vcs">
                                        <option value="${vcs.id_voucher}" data-dieukien="${vcs.dieu_kien_ap_dung}"
                                                data-giamgia="${vcs.gia_tri}">
                                                ${vcs.ten} (Giá trị đơn hàng ≥ ${vcs.dieu_kien_ap_dung}) Giảm ${vcs.gia_tri}
                                        </option>
                                    </c:forEach>
                                </select>
                                <div id="voucherPreviewCOD" style="font-size:12px;font-weight:bold;color:#28a745;margin-top:4px">
                                    Chưa chọn mã giảm giá
                                </div>
                                <script>
                                    document.getElementById("voucher").addEventListener("change", function () {
                                        this.dataset.manual = "true";

                                        let opt = this.options[this.selectedIndex];
                                        let giam = Number(opt.getAttribute("data-giamgia")) || 0;
                                        let dieuKien = Number(opt.getAttribute("data-dieukien")) || 0;

                                        if(giam === 0){
                                            document.getElementById("voucherPreviewCOD").innerText = "Không dùng mã giảm giá";
                                            document.getElementById("voucherIdCOD").innerText = "0₫";
                                            return;
                                        }

                                        document.getElementById("voucherPreviewCOD").innerText =
                                            "🎁 Giảm " + giam.toLocaleString("vi-VN") +
                                            "₫ cho đơn từ " + dieuKien.toLocaleString("vi-VN") + "₫";

                                        document.getElementById("voucherIdCOD").innerText =
                                            giam.toLocaleString("vi-VN") + "₫";
                                    });

                                    function autoSelectBestVoucher(force = false){
                                        const select = document.getElementById("voucher");
                                        const tongTien = Number(document.getElementById("totalPriceInputCOD")?.value || 0);

                                        let bestIndex = 1; // option "Không dùng mã giảm giá"
                                        let maxDiscount = 0;

                                        for(let i = 0; i < select.options.length; i++){
                                            const opt = select.options[i];
                                            const giam = Number(opt.getAttribute("data-giamgia")) || 0;
                                            const dieuKien = Number(opt.getAttribute("data-dieukien")) || 0;

                                            if(tongTien >= dieuKien && giam > maxDiscount){
                                                maxDiscount = giam;
                                                bestIndex = i;
                                            }
                                        }

                                        // Nếu người dùng đã tự chọn voucher, không ép lại trừ khi force = true
                                        if(!force && select.dataset.manual === "true") return;

                                        select.selectedIndex = bestIndex;
                                        select.dispatchEvent(new Event("change"));
                                    }
                                </script>
                            </div>
                        </div>
                        <div style="width: 30%;">
                            <textarea name="ghiChu" id="ghiChu" placeholder="Ghi chú" style="width: 98%; height: 122px; margin-top: 5px"></textarea>
                        </div>
                    </div>
                </div>

                <div class="" style="display: block;">
                    <h2>Thông tin thanh toán</h2>
                    <div class="summary-details">
                        <span class="label">Tổng tiền hàng:</span>
                        <span id="total-price-cod">${sanPhamChiTiet.gia_ban}₫</span>
                    </div>
                    <input type="hidden" name="totalPrice" id="totalPriceInputCOD" value="">

                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Phí vận chuyển:</span>
                        <span class="shipping-info" id="shippingFeeCOD">30,000₫</span>
                    </div>

                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Mã giảm giá:</span>
                        <span class="shipping-info" id="voucherIdCOD">0₫</span>
                    </div>

                    <div class="summary-details">
                        <span class="label">Tổng thanh toán:</span>
                        <span id="total-pay-price-cod" name="total-pay-price"></span>
                        <input type="hidden" name="totalPayPriceC" id="totalPayPriceInputCOD" value="">
                    </div>

                    <div style="display: flex">
                        <button type="submit" class="btn" id="btnDatHang">Đặt hàng</button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Form VNPAY -->
        <div id="formVNPAY" class="form-container">
            <form id="formthanhtoans1112" method="post">
                <div class="product-summary">
                    <h2>Sản phẩm đã chọn</h2>
                    <table class="product-table">
                        <thead>
                        <tr>
                            <th>Ảnh sản phẩm</th>
                            <th>Tên sản phẩm</th>
                            <th>Size</th>
                            <th>Màu sắc</th>
                            <th>Thương hiệu</th>
                            <th>Số lượng</th>
                            <th>Giá</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td><img src="${sanPhamChiTiet.sanPham.anh}" alt="${gh.sanPhamChiTiet.sanPham.id}" width="100px" height="100px"></td>
                            <td>${sanPhamChiTiet.sanPham.ten}</td>
                            <td>${sanPhamChiTiet.kichCo.ten_kich_co}</td>
                            <td>${sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                            <td>${sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                            <td style="text-align: center;">
                                <div style="display: flex; align-items: center; margin: 10px 0;">
                                    <button type="button" class="quantity-btn decrease" style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer;">-</button>
                                    <input
                                            type="text"
                                            class="quantity-input"
                                            style="background-color: white; width: 40px; height: 20px; text-align: center; border-radius: 5px; margin: 0 5px;"
                                            value="1"
                                            id="soLuong"
                                            name="soLuongBH"
                                            data-price="${sanPhamChiTiet.gia_ban}"
                                            max="${sanPhamChiTiet.so_luong_ton}"
                                            >
                                    <button ${sanPhamChiTiet.so_luong_ton == sanPhamChiTiet.so_luong_ton ? 'disable' : ''}
                                            type="button" class="quantity-btn increase"
                                            style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer;">
                                        +
                                    </button>
                                </div>
                            </td>
                            <td>${sanPhamChiTiet.gia_ban}₫</td>
                            <input type="hidden" id="gia_ban" value="${sanPhamChiTiet.gia_ban}">
                        </tr>
                        </tbody>
                    </table>
                </div>

                <input type="hidden" id="idSanPhamChiTiet" name="idSanPhamChiTiet" value="${param.idSanPhamChiTiet}">
                <div class="address-section">
                    <h2>Địa chỉ nhận hàng</h2>
                    <input type="text" name="tenNguoiNhan" id="tenNguoiNhan" placeholder="Tên người nhận" required value="${khachHang.tenKhachHang}">
                    <input type="text" name="soDienThoai" id="soDienThoai" placeholder="Số điện thoại" required value="${khachHang.sdt}">
                    <input type="email" name="email" id="email" placeholder="Email" required value="${khachHang.email}">


                    <div style="display: flex; justify-content: space-between;">
                        <div style="width: 68%">
                            <div class="custom-select">
                                <select name="tinhThanhPho" id="tinhThanhPho" required>
                                    <option disabled selected value="">Chọn Tỉnh/Thành phố</option>
                                    <c:forEach items="${tinhThanhs}" var="tinh">
                                        <option value="${tinh}">${tinh}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div id="shipping-info" style="font-weight: bold; color: green;"></div>
                            <input type="hidden" name="phiVanChuyen" id="phiVanChuyen" value="0">
                            <input type="text" name="diaChi" id="diaChi" placeholder="Địa chỉ cụ thể" required>
                            <div class="custom-select">
                                <select name="voucherZ" id="voucherZ" required>
                                    <option value="" disabled selected hidden>-- Chọn mã giảm giá --</option>
                                    <option value="0">Không dùng mã giảm giá</option>
                                    <c:forEach items="${todayVoucher}" var="vcs">
                                        <option value="${vcs.id_voucher}"
                                                data-dieukien="${vcs.dieu_kien_ap_dung}"
                                                data-giamgia="${vcs.gia_tri}">
                                                ${vcs.ten} (Giá trị đơn hàng ≥ ${vcs.dieu_kien_ap_dung}) Giảm ${vcs.gia_tri}
                                        </option>
                                    </c:forEach>
                                </select>
                                <!-- Input hiển thị voucher id -->
                                <input type="hidden" id="voucherIdInput" readonly placeholder="ID voucher sẽ hiện ở đây">
                            </div>
                        </div>
                        <div style="width: 30%;">
                            <textarea name="ghiChuZ" id="ghiChuZ" placeholder="Ghi chú" style="width: 98%; height: 122px; margin-top: 5px"></textarea>
                        </div>
                    </div>
                </div>

                <div class="summary-section" style="display: block;">
                    <h2>Thông tin thanh toán</h2>
                    <div class="summary-details">
                        <span class="label">Tổng tiền hàng:</span>
                        <span id="totalPrice">${sanPhamChiTiet.gia_ban}₫</span>
                    </div>
                    <input type="hidden" name="totalPrice" id="totalPriceInput" value="">

                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Phí vận chuyển:</span>
                        <span class="shipping-info" id="shippingFee">30,000₫</span>
                    </div>

                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Mã giảm giá:</span>
                        <span class="shipping-info" id="voucherIdCODE">0₫</span>
                    </div>

                    <div class="summary-details">
                        <span class="label">Tổng thanh toán:</span>
                        <span id="total-pay-price" name="total-pay-price"></span>
                        <input type="hidden" name="totalPayPrice" id="totalPayPriceInput" value="">
                    </div>
                </div>
                <button type="submit" class="btn" id="thanhtoansssssd">Thanh toán VNPay</button>
            </form>
        </div>
    </div>
</div>
<div id="confirmModal" class="modal-overlay">
    <div class="modal-content">
        <div class="modal-header">
            <h2>Xác nhận đơn hàng</h2>
            <span class="close-modal">&times;</span>
        </div>

        <div class="modal-body">
            <!-- Thông tin sản phẩm -->
            <div class="confirm-section">
                <h3>Thông tin sản phẩm</h3>
                <div class="product-info">
                    <img id="confirmProductImg" src="" alt="Product" class="product-thumb">
                    <div class="product-details">
                        <p><strong id="confirmProductName"></strong></p>
                        <p>Size: <span id="confirmSize"></span> | Màu: <span id="confirmColor"></span></p>
                        <p>Số lượng: <span id="confirmQuantity"></span></p>
                        <p class="price">Giá: <span id="confirmPrice"></span>₫</p>
                    </div>
                </div>
            </div>

            <!-- Thông tin người nhận -->
            <div class="confirm-section">
                <h3>Thông tin người nhận</h3>
                <div class="info-grid">
                    <div class="info-item">
                        <i class="icon-user"></i>
                        <span id="confirmName"></span>
                    </div>
                    <div class="info-item">
                        <i class="icon-phone"></i>
                        <span id="confirmPhone"></span>
                    </div>
                    <div class="info-item">
                        <i class="icon-email"></i>
                        <span id="confirmEmail"></span>
                    </div>
                    <div class="info-item full-width">
                        <i class="icon-location"></i>
                        <span id="confirmAddress"></span>
                    </div>
                </div>
            </div>

            <!-- Thông tin thanh toán -->
            <div class="confirm-section">
                <h3>Thông tin thanh toán</h3>
                <div class="payment-summary">
                    <div class="summary-row">
                        <span>Phương thức:</span>
                        <strong id="confirmPaymentMethod"></strong>
                    </div>
                    <div class="summary-row">
                        <span>Tổng tiền hàng:</span>
                        <span id="confirmTotalPrice"></span>
                    </div>
                    <div class="summary-row">
                        <span>Phí vận chuyển:</span>
                        <span id="confirmShippingFee"></span>
                    </div>
                    <div class="summary-row">
                        <span>Mã giảm giá:</span>
                        <span id="confirmVoucher" class="voucher-discount"></span>
                    </div>
                    <div class="summary-row total">
                        <span>Tổng thanh toán:</span>
                        <strong id="confirmFinalPrice" class="final-price"></strong>
                    </div>
                </div>
            </div>

            <!-- Ghi chú -->
            <div class="confirm-section" id="noteSection" style="display: none;">
                <h3>Ghi chú</h3>
                <p id="confirmNote" class="note-text"></p>
            </div>
        </div>

        <div class="modal-footer">
            <button type="button" class="btn-cancel" id="btnCancelModal">Hủy</button>
            <button type="button" class="btn-confirm" id="btnConfirmOrder">Xác nhận đặt hàng</button>
        </div>
    </div>
</div>
<style>
    .modal-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        z-index: 9999;
        justify-content: center;
        align-items: center;
        animation: fadeIn 0.3s ease;
    }

    .modal-overlay.active {
        display: flex;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    /* Modal Content */
    .modal-content {
        background: white;
        border-radius: 12px;
        width: 90%;
        max-width: 650px;
        max-height: 90vh;
        overflow-y: auto;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
        animation: slideUp 0.3s ease;
    }

    @keyframes slideUp {
        from {
            transform: translateY(50px);
            opacity: 0;
        }
        to {
            transform: translateY(0);
            opacity: 1;
        }
    }

    /* Modal Header */
    .modal-header {
        padding: 20px 25px;
        border-bottom: 2px solid #f0f0f0;
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border-radius: 12px 12px 0 0;
    }

    .modal-header h2 {
        margin: 0;
        font-size: 24px;
        font-weight: 600;
    }

    .close-modal {
        font-size: 32px;
        cursor: pointer;
        color: white;
        line-height: 1;
        transition: transform 0.2s;
    }

    .close-modal:hover {
        transform: scale(1.2);
    }

    /* Modal Body */
    .modal-body {
        padding: 25px;
    }

    .confirm-section {
        margin-bottom: 25px;
        padding-bottom: 20px;
        border-bottom: 1px solid #e0e0e0;
    }

    .confirm-section:last-child {
        border-bottom: none;
        margin-bottom: 0;
    }

    .confirm-section h3 {
        margin: 0 0 15px 0;
        font-size: 18px;
        color: #333;
        font-weight: 600;
    }

    /* Product Info */
    .product-info {
        display: flex;
        gap: 15px;
        align-items: flex-start;
        background: #f8f9fa;
        padding: 15px;
        border-radius: 8px;
    }

    .product-thumb {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        border: 2px solid #e0e0e0;
    }

    .product-details {
        flex: 1;
    }

    .product-details p {
        margin: 5px 0;
        color: #555;
    }

    .product-details .price {
        color: #e74c3c;
        font-weight: 600;
        font-size: 16px;
    }

    /* Info Grid */
    .info-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 12px;
    }

    .info-item {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 10px;
        background: #f8f9fa;
        border-radius: 6px;
    }

    .info-item.full-width {
        grid-column: 1 / -1;
    }

    .info-item i::before {
        content: "•";
        color: #667eea;
        font-weight: bold;
        font-size: 18px;
    }

    /* Payment Summary */
    .payment-summary {
        background: #f8f9fa;
        padding: 15px;
        border-radius: 8px;
    }

    .summary-row {
        display: flex;
        justify-content: space-between;
        padding: 10px 0;
        border-bottom: 1px dashed #ddd;
    }

    .summary-row:last-child {
        border-bottom: none;
    }

    .summary-row.total {
        margin-top: 10px;
        padding-top: 15px;
        border-top: 2px solid #667eea;
        font-size: 18px;
    }

    .final-price {
        color: #e74c3c;
        font-size: 22px;
    }

    .voucher-discount {
        color: #27ae60;
        font-weight: 600;
    }

    /* Note */
    .note-text {
        background: #fff3cd;
        padding: 12px;
        border-radius: 6px;
        border-left: 4px solid #ffc107;
        color: #856404;
        margin: 0;
    }

    /* Modal Footer */
    .modal-footer {
        padding: 20px 25px;
        border-top: 2px solid #f0f0f0;
        display: flex;
        justify-content: flex-end;
        gap: 12px;
        background: #f8f9fa;
        border-radius: 0 0 12px 12px;
    }

    .btn-cancel, .btn-confirm {
        padding: 12px 30px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
    }

    .btn-cancel {
        background: #6c757d;
        color: white;
    }

    .btn-cancel:hover {
        background: #5a6268;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(108, 117, 125, 0.3);
    }

    .btn-confirm {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }

    .btn-confirm:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
    }

    /* Scrollbar */
    .modal-content::-webkit-scrollbar {
        width: 8px;
    }

    .modal-content::-webkit-scrollbar-track {
        background: #f1f1f1;
    }

    .modal-content::-webkit-scrollbar-thumb {
        background: #888;
        border-radius: 4px;
    }

    .modal-content::-webkit-scrollbar-thumb:hover {
        background: #555;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .modal-content {
            width: 95%;
            max-height: 95vh;
        }

        .info-grid {
            grid-template-columns: 1fr;
        }

        .modal-header h2 {
            font-size: 20px;
        }

        .modal-footer {
            flex-direction: column;
        }

        .btn-cancel, .btn-confirm {
            width: 100%;
        }
    }
</style>
<script>
    window.addEventListener("load", () => autoSelectBestVoucher(true));

    // JavaScript để xử lý modal
    document.addEventListener('DOMContentLoaded', function() {
        const modal = document.getElementById('confirmModal');
        const closeModal = document.querySelector('.close-modal');
        const btnCancelModal = document.getElementById('btnCancelModal');
        const btnConfirmOrder = document.getElementById('btnConfirmOrder');
        const btnDatHangCOD = document.getElementById('btnDatHang');
        const btnDatHangVNPAY = document.getElementById('thanhtoansssssd');

        let currentForm = null;
        let currentPaymentMethod = 'COD';

        // Hàm format số tiền
        function formatCurrency(amount) {
            return new Intl.NumberFormat('vi-VN').format(amount) + '₫';
        }

        // Hàm hiển thị modal với thông tin
        function showConfirmModal(paymentMethod) {
            currentPaymentMethod = paymentMethod;

            if (paymentMethod === 'COD') {
                const form = document.querySelector('#formCOD form');
                currentForm = form;

                // Lấy thông tin sản phẩm
                const productImg = document.querySelector('#formCOD .product-table img').src;
                const productName = '${sanPhamChiTiet.sanPham.ten}';
                const size = '${sanPhamChiTiet.kichCo.ten_kich_co}';
                const color = '${sanPhamChiTiet.mauSac.ten_mau_sac}';
                const quantity = form.querySelector('[name="soLuongBH"]').value;
                const price = '${sanPhamChiTiet.gia_ban}';

                // Thông tin người nhận
                const name = form.querySelector('[name="tenNguoiNhan"]').value;
                const phone = form.querySelector('[name="soDienThoai"]').value;
                const email = form.querySelector('[name="email"]').value;
                const diaChi = form.querySelector('[name="diaChi"]').value;
                const tinhThanhPho = form.querySelector('[name="tinhThanhPho"]').value;

                let fullAddress = '';
                if (diaChi && tinhThanhPho) {
                    fullAddress = diaChi + ', ' + tinhThanhPho;
                } else if (diaChi) {
                    fullAddress = diaChi;
                } else if (tinhThanhPho) {
                    fullAddress = tinhThanhPho;
                } else {
                    fullAddress = 'Chưa nhập đầy đủ địa chỉ';
                }
                // Thông tin thanh toán
                const totalPrice = document.getElementById('total-price-cod').textContent;
                const shippingFee = document.getElementById('shippingFeeCOD').textContent;
                const voucher = document.getElementById('voucherIdCOD').textContent;
                const finalPrice = document.getElementById('total-pay-price-cod').textContent;
                const note = form.querySelector('[name="ghiChu"]').value;

                // Điền thông tin vào modal
                document.getElementById('confirmProductImg').src = productImg;
                document.getElementById('confirmProductName').textContent = productName;
                document.getElementById('confirmSize').textContent = size;
                document.getElementById('confirmColor').textContent = color;
                document.getElementById('confirmQuantity').textContent = quantity;
                document.getElementById('confirmPrice').textContent = price;

                document.getElementById('confirmName').textContent = name || 'Chưa nhập';
                document.getElementById('confirmPhone').textContent = phone || 'Chưa nhập';
                document.getElementById('confirmEmail').textContent = email || 'Chưa nhập';
                document.getElementById('confirmAddress').textContent = fullAddress;

                document.getElementById('confirmPaymentMethod').textContent = 'Thanh toán khi nhận hàng (COD)';
                document.getElementById('confirmTotalPrice').textContent = totalPrice;
                document.getElementById('confirmShippingFee').textContent = shippingFee;
                document.getElementById('confirmVoucher').textContent = voucher;
                document.getElementById('confirmFinalPrice').textContent = finalPrice;

                if (note && note.trim() !== '') {
                    document.getElementById('noteSection').style.display = 'block';
                    document.getElementById('confirmNote').textContent = note;
                } else {
                    document.getElementById('noteSection').style.display = 'none';
                }

            } else {
                // VNPAY
                const form = document.querySelector('#formVNPAY form');
                currentForm = form;

                const productImg = document.querySelector('#formVNPAY .product-table img').src;
                const productName = '${sanPhamChiTiet.sanPham.ten}';
                const size = '${sanPhamChiTiet.kichCo.ten_kich_co}';
                const color = '${sanPhamChiTiet.mauSac.ten_mau_sac}';
                const quantity = form.querySelector('[name="soLuongBH"]').value;
                const price = '${sanPhamChiTiet.gia_ban}';

                const name = form.querySelector('[name="tenNguoiNhan"]').value;
                const phone = form.querySelector('[name="soDienThoai"]').value;
                const email = form.querySelector('[name="email"]').value;
                const diaChi = form.querySelector('[name="diaChi"]').value;
                const tinhThanhPho = form.querySelector('[name="tinhThanhPho"]').value;

                let fullAddress = '';
                if (diaChi && tinhThanhPho) {
                    fullAddress = diaChi + ', ' + tinhThanhPho;
                } else if (diaChi) {
                    fullAddress = diaChi;
                } else if (tinhThanhPho) {
                    fullAddress = tinhThanhPho;
                } else {
                    fullAddress = 'Chưa nhập đầy đủ địa chỉ';
                }

                const totalPrice = document.getElementById('totalPrice').textContent;
                const shippingFee = document.getElementById('shippingFee').textContent;
                const voucher = document.getElementById('voucherIdCODE').textContent;
                const finalPrice = document.getElementById('total-pay-price').textContent;
                const note = form.querySelector('[name="ghiChuZ"]').value;

                document.getElementById('confirmProductImg').src = productImg;
                document.getElementById('confirmProductName').textContent = productName;
                document.getElementById('confirmSize').textContent = size;
                document.getElementById('confirmColor').textContent = color;
                document.getElementById('confirmQuantity').textContent = quantity;
                document.getElementById('confirmPrice').textContent = price;

                document.getElementById('confirmName').textContent = name || 'Chưa nhập';
                document.getElementById('confirmPhone').textContent = phone || 'Chưa nhập';
                document.getElementById('confirmEmail').textContent = email || 'Chưa nhập';
                document.getElementById('confirmAddress').textContent = fullAddress;

                document.getElementById('confirmPaymentMethod').textContent = 'Thanh toán VNPAY';
                document.getElementById('confirmTotalPrice').textContent = totalPrice;
                document.getElementById('confirmShippingFee').textContent = shippingFee;
                document.getElementById('confirmVoucher').textContent = voucher;
                document.getElementById('confirmFinalPrice').textContent = finalPrice;

                if (note && note.trim() !== '') {
                    document.getElementById('noteSection').style.display = 'block';
                    document.getElementById('confirmNote').textContent = note;
                } else {
                    document.getElementById('noteSection').style.display = 'none';
                }
            }

            modal.classList.add('active');
        }

        // Đóng modal
        function closeConfirmModal() {
            modal.classList.remove('active');
        }

        // Event listeners
        closeModal.addEventListener('click', closeConfirmModal);
        btnCancelModal.addEventListener('click', closeConfirmModal);

        // Click outside modal
        modal.addEventListener('click', function(e) {
            if (e.target === modal) {
                closeConfirmModal();
            }
        });

        // Xác nhận đặt hàng
        if (btnConfirmOrder) {
            btnConfirmOrder.addEventListener('click', function() {
                if (currentForm) {
                    closeConfirmModal();

                    if (currentPaymentMethod === 'VNPAY') {
                        handleVNPAYPayment();
                    } else {
                        currentForm.submit();
                    }
                }
            });
        }
        function handleVNPAYPayment() {
            const form = document.getElementById("formthanhtoans1112");

            if (!form.checkValidity()) {
                form.reportValidity();
                return;
            }

            form.dispatchEvent(new Event("submit", { bubbles: true, cancelable: true }));
        }

        // Hàm chuyển đến VNPAY
        function thanhtoan(amount, idDonHang) {
            fetch("/pay/" + amount + "/" + idDonHang)
                .then(response => response.text())
                .then(paymentUrl => {
                    window.location.href = paymentUrl;
                })
                .catch(error => console.error("Lỗi khi lấy URL thanh toán:", error));
        }
        // Chặn submit mặc định và hiển thị modal
        if (btnDatHangCOD) {
            btnDatHangCOD.addEventListener('click', function(e) {
                e.preventDefault();
                const form = document.querySelector('#formCOD form');
                if (form.checkValidity()) {
                    showConfirmModal('COD');
                } else {
                    form.reportValidity();
                }
            });
        }

        if (btnDatHangVNPAY) {
            btnDatHangVNPAY.addEventListener('click', function(e) {
                e.preventDefault();
                const form = document.querySelector('#formVNPAY form');
                if (form.checkValidity()) {
                    showConfirmModal('VNPAY');
                } else {
                    form.reportValidity();
                }
            });
        }
    });
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && modal.classList.contains('active')) {
            closeConfirmModal();
        }
    });
</script>

<script>
    <%--document.addEventListener("DOMContentLoaded", function () {--%>
    <%--    const urlParams = new URLSearchParams(window.location.search);--%>
    <%--    const successParam = urlParams.get('success');--%>

    <%--    const showModalFromServer = "${showSuccessModal}";--%>

    <%--    console.log("Success param:", successParam);--%>
    <%--    console.log("Show modal from server:", showModalFromServer);--%>

    <%--    if (successParam === "true" || showModalFromServer === "true") {--%>
    <%--        const modalEl = document.getElementById('orderSuccessModal');--%>

    <%--        if (modalEl) {--%>
    <%--            setTimeout(function() {--%>
    <%--                if (typeof bootstrap !== 'undefined') {--%>
    <%--                    const modal = new bootstrap.Modal(modalEl, {--%>
    <%--                        backdrop: 'static',--%>
    <%--                        keyboard: false--%>
    <%--                    });--%>
    <%--                    modal.show();--%>

    <%--                    if (successParam === "true") {--%>
    <%--                        const newUrl = window.location.pathname + '?idSanPhamChiTiet=' + urlParams.get('idSanPhamChiTiet');--%>
    <%--                        window.history.replaceState({}, document.title, newUrl);--%>
    <%--                    }--%>
    <%--                } else {--%>
    <%--                    console.error("Bootstrap is not loaded");--%>
    <%--                }--%>
    <%--            }, 200);--%>
    <%--        } else {--%>
    <%--            console.error("Modal element not found");--%>
    <%--        }--%>
    <%--    }--%>
    <%--});--%>

    document.getElementById("voucherZ").addEventListener("change", function () {
        const selectedValue = this.value;
        document.getElementById("voucherIdInput").value = selectedValue;
    });
</script>
<script>
    function updateVoucherOptionsCOD() {
        const totalPay = parseInt(document.getElementById('totalPayPriceInputCOD').value) || 0;
        const voucherSelect = document.getElementById("voucher");

        // Lấy tất cả các option
        const options = voucherSelect.querySelectorAll("option");

        options.forEach(option => {
            const condition = parseInt(option.getAttribute("data-dieukien")) || 0;

            if (totalPay <= 0) {
                option.disabled = false;
                return;
            }
            if (condition > totalPay) {
                option.disabled = true;
            } else {
                option.disabled = false;
            }
        });

        // reset chọn lại voucher nếu voucher hiện tại không hợp lệ
        if (voucherSelect.selectedOptions.length > 0) {
            const selected = voucherSelect.selectedOptions[0];
            const condition = parseInt(selected.getAttribute("data-dieukien")) || 0;
            if (condition > totalPay) {
                voucherSelect.value = ""; // reset về "Không dùng voucher"
            }
        }
    }

    function updateVoucherOptions() {
        const totalPay = parseInt(document.getElementById('totalPayPriceInput').value) || 0;
        const voucherSelect = document.getElementById("voucherZ");

        console.log(voucherSelect)
        // Lấy tất cả các option
        const options = voucherSelect.querySelectorAll("option");

        options.forEach(option => {
            const condition = parseInt(option.getAttribute("data-dieukien")) || 0;

            if (option.value === "") {
                // luôn hiển thị "Không dùng voucher"
                option.hidden = false;
            } else {
                // ẩn nếu điều kiện > tổng tiền
                if (condition > totalPay) {
                    option.disabled = true;
                } else {
                    option.disabled = false;
                }
            }
        });

        // reset chọn lại voucher nếu voucher hiện tại không hợp lệ
        if (voucherSelect.selectedOptions.length > 0) {
            const selected = voucherSelect.selectedOptions[0];
            const condition = parseInt(selected.getAttribute("data-dieukien")) || 0;
            if (condition > totalPay) {
                voucherSelect.value = ""; // reset về "Không dùng voucher"
            }
        }
    }

    const btnCOD = document.getElementById('btnCOD');
    const btnVNPAY = document.getElementById('btnVNPAY');
    const formCOD = document.getElementById('formCOD');
    const formVNPAY = document.getElementById('formVNPAY');

    btnCOD.addEventListener('click', () => {
        btnCOD.classList.add('active');
        btnVNPAY.classList.remove('active');
        formCOD.classList.add('active');
        formVNPAY.classList.remove('active');
        console.log('COD form activated');
    });

    btnVNPAY.addEventListener('click', () => {
        btnVNPAY.classList.add('active');
        btnCOD.classList.remove('active');
        formVNPAY.classList.add('active');
        formCOD.classList.remove('active');
        console.log('VNPay form activated');
    });

    function thanhtoan(amout1, idDonHang) {
        fetch("/pay/" + amout1 + "/" + idDonHang)
            .then(response => response.text())
            .then(paymentUrl => {
                window.location.href = paymentUrl;
            })
            .catch(error => console.error("Lỗi khi lấy URL thanh toán:", error));
    }

    document.addEventListener("DOMContentLoaded", function () {
        const form = document.getElementById("formthanhtoans1112");
        const totalPriceInput = document.getElementById("totalPriceInput");

        function calculateTotalPrice() {
            const gia = parseFloat(document.getElementById("gia_ban").value) || 0;
            const soluong = parseInt(document.getElementById("soLuong").value) || 0;
            const phivanchuyen = parseFloat(document.getElementById("phiVanChuyen").value) || 0;

            // Lấy giá trị giảm giá từ voucher
            let giamGia = 0;
            const voucherSelect = document.getElementById("voucherZ");
            if (voucherSelect && voucherSelect.selectedOptions && voucherSelect.selectedOptions.length > 0) {
                const giamGiaStr = voucherSelect.selectedOptions[0].dataset.giamgia;
                if (giamGiaStr) {
                    giamGia = parseFloat(giamGiaStr) || 0;
                }
            }

            const tongTien = (gia * soluong) + phivanchuyen - giamGia;
            const tongTienFinal = Math.max(0, tongTien); // Đảm bảo không âm

            totalPriceInput.value = tongTienFinal;
            return tongTienFinal;
        }
        calculateTotalPrice();

        // Xử lý khi form submit
        document.getElementById("formthanhtoans1112").addEventListener("submit", function (event) {
            event.preventDefault();

            const tenNguoiNhan = document.getElementById("tenNguoiNhan").value;
            const soDienThoai = document.getElementById("soDienThoai").value;
            const soLuongBH = document.getElementById("soLuong").value;
            const diaChi = document.getElementById("diaChi").value;
            const tinhThanhPho = document.getElementById("tinhThanhPho").value;
            const voucherZ = document.getElementById("voucherZ").value;
            const ghiChuZ = document.getElementById("ghiChuZ").value;
            const phiVanChuyen = parseFloat(document.getElementById("phiVanChuyen").value) || 0;
            const email = document.getElementById("email").value;
            const idSanPhamChiTiet = document.getElementById("idSanPhamChiTiet").value;
            const tongTien = calculateTotalPrice();

            const formData = new FormData();
            formData.append("tenNguoiNhan", tenNguoiNhan);
            formData.append("soDienThoai", soDienThoai);
            formData.append("email", email);
            formData.append("idSanPhamChiTiet", idSanPhamChiTiet);
            formData.append("soLuongBH", soLuongBH);
            formData.append("phiVanChuyen", phiVanChuyen);
            formData.append("diaChi", diaChi);
            formData.append("tinhThanhPho", tinhThanhPho);
            formData.append("voucherZ", voucherZ);
            formData.append("ghiChuZ", ghiChuZ);
            formData.append("totalPrice", tongTien);

            // Gửi yêu cầu POST
            fetch("/api/addonhang", {
                method: "POST",
                body: formData,
            })
                .then((response) => response.json())
                .then((data) => {
                    const orderId = data.orderId; // Lấy orderId từ response
                    // Validate tongTien trước khi gọi thanhtoan
                    const tongTienNumber = parseFloat(tongTien);
                    if (isNaN(tongTienNumber) || tongTienNumber <= 0) {
                        alert("Số tiền thanh toán không hợp lệ. Vui lòng kiểm tra lại!");
                        return;
                    }
                    if (!orderId) {
                        alert("Không thể tạo đơn hàng. Vui lòng thử lại!");
                        return;
                    }
                    thanhtoan(Math.round(tongTienNumber), orderId);
                })
                .catch((error) => {
                    console.error("Lỗi khi xử lý thanh toán:", error);
                    alert("Đã xảy ra lỗi. Vui lòng thử lại!");
                });
        });
    });

    function formatCurrency(amount) {
        return amount.toLocaleString('vi-VN', {
            style: 'currency',
            currency: 'VND'
        });
    }

    // Phí vận chuyển cho form COD
    document.getElementById('tinhThanhPhoCOD').addEventListener('change', function () {
        const input = this.value.trim().toLowerCase();
        const shippingInfo = document.getElementById('shipping-info-cod');
        const shippingFeeElement = document.getElementById('shippingFeeCOD');
        const phiVanChuyen = document.getElementById('phiVanChuyenCOD');
        let shippingFee = '30,000₫';
        let feeValue = 30000;

        if (input === 'hà nội') {
            shippingInfo.style.color = 'green';
            shippingInfo.textContent = 'Miễn phí vận chuyển';
            shippingFee = '0₫';
            feeValue = 0;
        } else if (input !== '') {
            shippingInfo.style.color = 'red';
            shippingInfo.textContent = 'Phí vận chuyển: 30,000 VNĐ';
        } else {
            shippingInfo.textContent = '';
        }

        shippingFeeElement.textContent = shippingFee;
        phiVanChuyen.value = feeValue;
        updateTotalPriceCOD();
    });

    // Phí vận chuyển cho form VNPay
    document.getElementById('tinhThanhPho').addEventListener('change', function () {
        const input = this.value.trim().toLowerCase();
        const shippingInfo = document.getElementById('shipping-info');
        const shippingFeeElement = document.getElementById('shippingFee');
        const phiVanChuyen = document.getElementById('phiVanChuyen');
        let shippingFee = '30,000₫';
        let feeValue = 30000;

        if (input === 'hà nội') {
            shippingInfo.style.color = 'green';
            shippingInfo.textContent = 'Miễn phí vận chuyển';
            shippingFee = '0₫';
            feeValue = 0;
        } else if (input !== '') {
            shippingInfo.style.color = 'red';
            shippingInfo.textContent = 'Phí vận chuyển: 30,000 VNĐ';
        } else {
            shippingInfo.textContent = '';
        }

        shippingFeeElement.textContent = shippingFee;
        phiVanChuyen.value = feeValue;
        updateTotalPriceVNPay();
    });

    // Cập nhật tổng tiền cho form COD
    function updateTotalPriceCOD() {
        const input = document.querySelector('#formCOD .quantity-input');
        if (!input) return;

        const price = Number(input.dataset.price) || 0;
        const quantity = Number(input.value) || 1;

        const phiShip = Number(
            document.getElementById("phiVanChuyenCOD").value
        ) || 0;

        let voucherDiscount = 0;
        const voucherSelect = document.getElementById("voucher");
        if (voucherSelect && voucherSelect.value !== "") {
            voucherDiscount =
                Number(voucherSelect.selectedOptions[0].dataset.giamgia) || 0;
        }

        const tongHang = price * quantity;
        let tongThanhToan = tongHang + phiShip - voucherDiscount;
        if (tongThanhToan < 0) tongThanhToan = 0;

        document.getElementById("total-price-cod").innerText =
            tongHang.toLocaleString("vi-VN") + "₫";

        document.getElementById("shippingFeeCOD").innerText =
            phiShip.toLocaleString("vi-VN") + "₫";

        document.getElementById("voucherIdCOD").innerText =
            voucherDiscount.toLocaleString("vi-VN") + "₫";

        document.getElementById("total-pay-price-cod").innerText =
            tongThanhToan.toLocaleString("vi-VN") + "₫";

        document.getElementById("totalPriceInputCOD").value = tongHang;
        document.getElementById("totalPayPriceInputCOD").value = tongThanhToan;

        updateVoucherOptionsCOD();
    }

    // Cập nhật tổng tiền cho form VNPay
    function updateTotalPriceVNPay() {
        const input = document.querySelector('#formVNPAY .quantity-input');
        const price = parseFloat(input.dataset.price);
        const quantity = parseInt(input.value);
        const voucherSelect = document.getElementById("voucherZ")

        let voucherDiscount = 0;
        if (voucherSelect && voucherSelect.value !== "") {
            voucherDiscount = parseInt(voucherSelect.selectedOptions[0].getAttribute("data-giamgia")) || 0;
        }
        console.log(voucherDiscount)


        // Hiển thị số tiền voucher giảm
        document.getElementById("voucherIdCODE").textContent = formatCurrency(voucherDiscount);

        if (isNaN(price) || isNaN(quantity)) return;

        let shippingFeeText = document.getElementById("shippingFee").innerText;
        let shippingFee = parseInt(shippingFeeText.replace(/[^\d]/g, ''));

        if (isNaN(shippingFee)) shippingFee = 0;

        const total = price * quantity;
        const totalAll = total + shippingFee;


        // Tổng sau khi trừ voucher
        let finalPayPrice = totalAll - voucherDiscount ;
        if (finalPayPrice < 0) finalPayPrice = 0; // tránh âm tiền

        document.getElementById('totalPriceInput').value = total;
        document.getElementById('totalPrice').textContent = formatCurrencyVND(total);
        document.getElementById('total-pay-price').textContent = formatCurrencyVND(finalPayPrice);
        document.getElementById("totalPayPriceInput").value = finalPayPrice;

        updateVoucherOptions();
    }

    function formatCurrencyVND(amount) {
        return amount.toLocaleString() + '₫';
    }

    // Xử lý tăng/giảm số lượng
    document.querySelectorAll('.quantity-btn').forEach(button => {
        button.addEventListener('click', function () {
            const input = this.parentElement.querySelector('input[name="soLuongBH"]');
            const maxQuantity = parseInt(input.getAttribute('max'));
            let quantity = parseInt(input.value) || 1;

            if (this.classList.contains('increase')) {
                if (quantity < maxQuantity) {
                    quantity++;
                } else {
                    // Hiển thị cảnh báo khi đạt tối đa
                    alert(`⚠️ Bạn đã vượt quá số lượng sản phẩm hiện có ${maxQuantity}`);
                    return;
                }
            } else if (this.classList.contains('decrease')) {
                if (quantity > 1) {
                    quantity--;
                } else {
                    return; // Không giảm xuống dưới 1
                }
            }

            input.value = quantity;

            // Cập nhật trạng thái nút
            const increaseButton = this.parentElement.querySelector('.increase');
            const decreaseButton = this.parentElement.querySelector('.decrease');

            if (quantity >= maxQuantity) {
                increaseButton.setAttribute('disabled', 'true');
                increaseButton.style.opacity = '0.5';
                increaseButton.style.cursor = 'not-allowed';
            } else {
                increaseButton.removeAttribute('disabled');
                increaseButton.style.opacity = '1';
                increaseButton.style.cursor = 'pointer';
            }

            if (quantity <= 1) {
                decreaseButton.setAttribute('disabled', 'true');
                decreaseButton.style.opacity = '0.5';
                decreaseButton.style.cursor = 'not-allowed';
            } else {
                decreaseButton.removeAttribute('disabled');
                decreaseButton.style.opacity = '1';
                decreaseButton.style.cursor = 'pointer';
            }

            // Cập nhật tổng tiền dựa trên form hiện tại
            if (this.closest('#formCOD')) {
                updateTotalPriceCOD();
                autoSelectBestVoucher(true);
            } else if (this.closest('#formVNPAY')) {
                updateTotalPriceVNPay();
            }
        });
    });

    document.querySelectorAll('.quantity-input').forEach(input => {
        const maxQuantity = parseInt(input.getAttribute('max'));

        // Xử lý khi đang nhập
        input.addEventListener('input', function() {
            let currentValue = this.value;

            // Nếu xóa hết hoặc giá trị rỗng, cho phép người dùng nhập tiếp
            if (currentValue === '') {
                return;
            }

            // Chỉ cho phép nhập số
            currentValue = currentValue.replace(/[^0-9]/g, '');

            let value = parseInt(currentValue);

            // Kiểm tra giới hạn
            if (value > maxQuantity) {
                value = maxQuantity;
                alert(`⚠️ Bạn đã vượt quá số lượng sản phẩm hiện có ${maxQuantity}`);
            } else if (value < 1) {
                value = 1;
            }

            this.value = value;

            // Cập nhật trạng thái nút
            const increaseButton = this.parentElement.querySelector('.increase');
            const decreaseButton = this.parentElement.querySelector('.decrease');

            if (value >= maxQuantity) {
                increaseButton.setAttribute('disabled', 'true');
                increaseButton.style.opacity = '0.5';
                increaseButton.style.cursor = 'not-allowed';
            } else {
                increaseButton.removeAttribute('disabled');
                increaseButton.style.opacity = '1';
                increaseButton.style.cursor = 'pointer';
            }

            if (value <= 1) {
                decreaseButton.setAttribute('disabled', 'true');
                decreaseButton.style.opacity = '0.5';
                decreaseButton.style.cursor = 'not-allowed';
            } else {
                decreaseButton.removeAttribute('disabled');
                decreaseButton.style.opacity = '1';
                decreaseButton.style.cursor = 'pointer';
            }

            // Cập nhật tổng tiền
            if (this.closest('#formCOD')) {
                updateTotalPriceCOD();
            } else if (this.closest('#formVNPAY')) {
                updateTotalPriceVNPay();
            }
        });

        // Chỉ cho phép nhập số
        input.addEventListener('keypress', function(e) {
            if (!/[0-9]/.test(e.key)) {
                e.preventDefault();
            }
        });

        // Xử lý khi blur (rời khỏi input) - nếu rỗng thì set về 1
        input.addEventListener('blur', function() {
            const maxQuantity = parseInt(this.getAttribute('max'));

            if (this.value === '' || parseInt(this.value) < 1) {
                this.value = 1;

                // Cập nhật trạng thái nút
                const increaseButton = this.parentElement.querySelector('.increase');
                const decreaseButton = this.parentElement.querySelector('.decrease');

                if (increaseButton && decreaseButton) {
                    increaseButton.removeAttribute('disabled');
                    increaseButton.style.opacity = '1';
                    increaseButton.style.cursor = 'pointer';

                    decreaseButton.setAttribute('disabled', 'true');
                    decreaseButton.style.opacity = '0.5';
                    decreaseButton.style.cursor = 'not-allowed';
                }

                // Cập nhật tổng tiền
                if (this.closest('#formCOD')) {
                    updateTotalPriceCOD();
                } else if (this.closest('#formVNPAY')) {
                    updateTotalPriceVNPay();
                }
            }
        });

        // Xử lý khi focus - select all để dễ thay đổi
        input.addEventListener('focus', function() {
            this.select();
        });

        // Xử lý paste
        input.addEventListener('paste', function(e) {
            e.preventDefault();
            let pastedText = (e.clipboardData || window.clipboardData).getData('text');

            // Chỉ lấy số
            pastedText = pastedText.replace(/[^0-9]/g, '');

            if (pastedText !== '') {
                let numValue = parseInt(pastedText);
                const maxQuantity = parseInt(this.getAttribute('max'));

                if (numValue > maxQuantity) {
                    alert(`⚠️ Bạn đã vượt quá số lượng sản phẩm hiện có ${maxQuantity}`);
                    this.value = maxQuantity;
                } else if (numValue < 1) {
                    this.value = 1;
                } else {
                    this.value = numValue;
                }

                // Trigger input event để cập nhật
                this.dispatchEvent(new Event('input', { bubbles: true }));
            }
        });

        // Khởi tạo trạng thái ban đầu
        const initialValue = parseInt(input.value) || 1;
        const increaseButton = input.parentElement.querySelector('.increase');
        const decreaseButton = input.parentElement.querySelector('.decrease');

        if (increaseButton && decreaseButton) {
            if (initialValue >= maxQuantity) {
                increaseButton.setAttribute('disabled', 'true');
                increaseButton.style.opacity = '0.5';
                increaseButton.style.cursor = 'not-allowed';
            }

            if (initialValue <= 1) {
                decreaseButton.setAttribute('disabled', 'true');
                decreaseButton.style.opacity = '0.5';
                decreaseButton.style.cursor = 'not-allowed';
            }
        }
    });

    // Khởi tạo tổng tiền ban đầu
    document.addEventListener('DOMContentLoaded', function() {
        updateTotalPriceCOD();
        updateTotalPriceVNPay();
    });

    document.getElementById("voucherZ").addEventListener("change", function() {
        updateTotalPriceVNPay();
    });

    document.getElementById("voucher").addEventListener("change", function() {
        updateTotalPriceCOD();
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>