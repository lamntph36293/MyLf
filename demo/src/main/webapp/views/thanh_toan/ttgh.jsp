<%@page contentType="text/html" pageEncoding="UTF-8" %>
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
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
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

        /* Container */
        .checkout-container {
            flex: 1;
            margin-left: 270px;
            max-width: 900px;
            margin-right: 20px;
            padding: 20px;
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            min-height: calc(100vh - 120px);
        }

        /* Product Summary */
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

        /* Address Section */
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

        /* Summary Section */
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

        /* Place Order Button */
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

        /* Style for disabled buttons */
        .quantity-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            pointer-events: none;
        }

        /* Quantity input styling */
        .quantity-input {
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 3px;
        }

        .quantity-input::-webkit-outer-spin-button,
        .quantity-input::-webkit-inner-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }

        .quantity-input[type=number] {
            -moz-appearance: textfield;
        }
    </style>
</head>
<body>

<!-- Navbar -->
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
        <a href="/trang-chu/thong-tin-khach-hang"><i class="fas fa-user"></i></a>
        <a href="/trang-chu/gio-hang"><i class="fas fa-shopping-cart"></i></a>
    </div>
</div>

<div class="main-container">
    <div class="sidebar">
        <button id="btnCOD" class="active">Thanh toán khi nhận hàng</button>
        <button id="btnVNPAY">Thanh toán VNPAY</button>
    </div>

    <div class="checkout-container">
        <!-- Form COD -->
        <div id="formCOD" class="form-container active">
            <form action="/trang-chu/add-mua-gio-hang" method="POST">
                <div class="product-summary">
                    <h2>Sản phẩm đã chọn</h2>
                    <table class="product-table">
                        <thead>
                        <tr>
                            <th>Tên sản phẩm</th>
                            <th>Kích cỡ</th>
                            <th>Màu sắc</th>
                            <th>Thương hiệu</th>
                            <th>Số lượng</th>
                            <th>Giá</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${gioHang}" var="gh">
                            <tr>
                                <td>${gh.sanPhamChiTiet.sanPham.ten}</td>
                                <td>${gh.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                                <td>${gh.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                                <td>${gh.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                                <td style="text-align: center;">
                                    <div style="display: flex; align-items: center; margin: 10px 0; justify-content: center;">
                                        <button type="button" class="quantity-btn decrease"
                                                style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer; border: 1px solid #ddd;"
                                                data-target="cod-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}">-
                                        </button>
                                        <input
                                                type="number"
                                                class="quantity-input"
                                                style="background-color: white; width: 60px; height: 30px; text-align: center; border-radius: 5px; margin: 0 5px; border: 1px solid #ddd;"
                                                value="${gh.so_luong}"
                                                min="1"
                                                max="${gh.sanPhamChiTiet.so_luong_ton}"
                                                id="cod-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}"
                                                name="soLuongBH_${gh.sanPhamChiTiet.id_san_pham_ct}"
                                                data-price="${gh.sanPhamChiTiet.gia_ban}"
                                                data-max="${gh.sanPhamChiTiet.so_luong_ton}"
                                                data-id="${gh.sanPhamChiTiet.id_san_pham_ct}"
                                        >
                                        <button type="button" class="quantity-btn increase"
                                                style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer; border: 1px solid #ddd;"
                                                data-target="cod-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}">+
                                        </button>
                                    </div>
                                        <%--                                    <small style="color: #666; font-size: 10px;">Còn lại: ${gh.sanPhamChiTiet.so_luong_ton}</small>--%>
                                </td>
                                <td>${gh.sanPhamChiTiet.gia_ban}₫</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Địa chỉ nhận hàng -->
                <c:forEach items="${gioHang}" var="gh">
                    <input type="hidden" name="idSanPhamChiTiet" value="${gh.sanPhamChiTiet.id_san_pham_ct}">
                </c:forEach>

                <div class="address-section">
                    <h2>Địa chỉ nhận hàng</h2>
                    <input type="text" name="tenNguoiNhan" placeholder="Tên người nhận"
                           value="${khachHang.tenKhachHang}" required>
                    <input type="text" name="soDienThoai" placeholder="Số điện thoại" value="${khachHang.sdt}" required>
                    <input type="email" name="email" placeholder="Email" value="${khachHang.email}" required>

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
                            <input type="hidden" name="phiVanChuyen" id="phiVanChuyenCOD" value="30000">
                            <input type="text" name="diaChi" placeholder="Địa chỉ cụ thể" required>
                            <div class="custom-select">
                                <select name="voucher" id="voucher" required>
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

                <!-- Thông tin thanh toán -->
                <div class="summary-section" style="display: block;">
                    <h2>Thông tin thanh toán</h2>
                    <div class="summary-details">
                        <span class="label">Tổng tiền hàng:</span>
                        <span id="total-price-cod">${gh.sanPhamChiTiet.gia_ban}₫</span>
                    </div>
                    <input type="hidden" name="totalPrice" id="totalPriceInputCOD" value="">

                    <!-- Phí vận chuyển -->
                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Phí vận chuyển:</span>
                        <span class="shipping-info" id="shippingFeeCOD">30,000₫</span>
                    </div>

                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Mã giảm giá:</span>
                        <span class="shipping-info" id="voucherIdCOD">0₫</span>
                    </div>

                    <!-- Tổng thanh toán -->
                    <div class="summary-details">
                        <span class="label">Tổng thanh toán:</span>
                        <span id="total-pay-price-cod" name="total-pay-price"></span>
                        <input type="hidden" name="totalPayPriceC" id="totalPayPriceInputCOD" value="">
                    </div>
                </div>

                <button type="submit" class="btn" onclick="handleSubmit()">Đặt hàng</button>
            </form>
        </div>

        <!-- Form VNPAY -->
        <div id="formVNPAY" class="form-container">
            <form id="formthanhtoans1112">
                <div class="product-summary">
                    <h2>Sản phẩm đã chọn</h2>
                    <table class="product-table">
                        <thead>
                        <tr>
                            <th>Tên sản phẩm</th>
                            <th>Kích cỡ</th>
                            <th>Màu sắc</th>
                            <th>Thương hiệu</th>
                            <th>Số lượng</th>
                            <th>Giá</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${gioHang}" var="gh">
                            <tr>
                                <td>${gh.sanPhamChiTiet.sanPham.ten}</td>
                                <td>${gh.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                                <td>${gh.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                                <td>${gh.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                                <td style="text-align: center;">
                                    <div style="display: flex; align-items: center; margin: 10px 0; justify-content: center;">
                                        <button type="button" class="quantity-btn decrease"
                                                style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer; border: 1px solid #ddd;"
                                                data-target="vnpay-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}">-
                                        </button>
                                        <input
                                                type="number"
                                                class="quantity-input"
                                                style="background-color: white; width: 60px; height: 30px; text-align: center; border-radius: 5px; margin: 0 5px; border: 1px solid #ddd;"
                                                value="${gh.so_luong}"
                                                min="1"
                                                max="${gh.sanPhamChiTiet.so_luong_ton}"
                                                id="vnpay-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}"
                                                name="soLuongBH_${gh.sanPhamChiTiet.id_san_pham_ct}"
                                                data-price="${gh.sanPhamChiTiet.gia_ban}"
                                                data-max="${gh.sanPhamChiTiet.so_luong_ton}"
                                                data-id="${gh.sanPhamChiTiet.id_san_pham_ct}"
                                        >
                                        <button type="button" class="quantity-btn increase"
                                                style="border-radius: 5px; background-color: #f0f0f0; padding: 5px 10px; cursor: pointer; border: 1px solid #ddd;"
                                                data-target="vnpay-quantity-${gh.sanPhamChiTiet.id_san_pham_ct}">+
                                        </button>
                                    </div>
                                        <%--                                    <small style="color: #666; font-size: 10px;">Còn lại: ${gh.sanPhamChiTiet.so_luong_ton}</small>--%>
                                </td>
                                <td>${gh.sanPhamChiTiet.gia_ban}₫</td>
                                <input type="hidden" id="gia_ban" value="${sanPhamChiTiet.gia_ban}">
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Địa chỉ nhận hàng -->
                <c:forEach items="${gioHang}" var="gh">
                    <input type="hidden" name="idSanPhamChiTiet" value="${gh.sanPhamChiTiet.id_san_pham_ct}">
                </c:forEach>

                <div class="address-section">
                    <h2>Địa chỉ nhận hàng</h2>
                    <input type="text" name="tenNguoiNhan" id="tenNguoiNhan" placeholder="Tên người nhận"
                           value="${khachHang.tenKhachHang}" required>
                    <input type="text" name="soDienThoai" id="soDienThoai" placeholder="Số điện thoại"
                           value="${khachHang.sdt}" required>
                    <input type="email" name="email" id="email" placeholder="Email" value="${khachHang.email}" required>
                    <div class="custom-select">
                        <select name="tinhThanhPho" id="tinhThanhPho" required>
                            <option disabled selected value="">Chọn Tỉnh/Thành phố</option>
                            <c:forEach items="${tinhThanhs}" var="tinh">
                                <option value="${tinh}">${tinh}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div id="shipping-info" style="font-weight: bold; font-size: 12px; color: green;"></div>
                    <input type="hidden" name="phiVanChuyen" id="phiVanChuyen" value="30000">
                    <input type="text" name="diaChi" id="diaChi" placeholder="Địa chỉ cụ thể" required>
                </div>

                <!-- Thông tin thanh toán -->
                <div class="summary-section" style="display: block;">
                    <h2>Thông tin thanh toán</h2>
                    <div class="summary-details">
                        <span class="label">Tổng tiền hàng:</span>
                        <span id="total-price">${gh.sanPhamChiTiet.gia_ban}₫</span>
                    </div>
                    <input type="hidden" name="totalPrice" id="totalPriceInput" value="">

                    <!-- Phí vận chuyển -->
                    <div class="summary-details" style="margin-top: 10px;">
                        <span class="label">Phí vận chuyển:</span>
                        <span class="shipping-info" id="shippingFee">30,000₫</span>
                    </div>

                    <!-- Tổng thanh toán -->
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

<script>
    window.addEventListener("load", () => autoSelectBestVoucher(true));
    function updateVoucherOptionsCOD() {
        const totalPay = parseInt(document.getElementById('totalPayPriceInputCOD').value) || 0;
        const voucherSelect = document.getElementById("voucher");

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


    document.getElementById("formCOD").addEventListener("submit", function (event) {
        const selectTinh = document.getElementById("tinhThanhPhoCOD");
        if (selectTinh.value === "") {
            event.preventDefault(); // chặn submit
            alert("Vui lòng chọn Tỉnh/Thành phố!");
            selectTinh.style.border = "2px solid red"; // highlight viền đỏ
            selectTinh.focus();
        } else {
            selectTinh.style.border = ""; // reset lại viền
        }
    });
    document.getElementById("formCOD").addEventListener("submit", function (event) {
        const phone = document.getElementById("soDienThoai").value.trim();
        const email = document.getElementById("email").value.trim();

        const phoneRegex = /^0\d{9}$/; // Số VN: bắt đầu bằng 0, dài 10 số
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!phoneRegex.test(phone)) {
            event.preventDefault();
            alert("Số điện thoại không hợp lệ! (VD: 0912345678)");
            return;
        }

        if (!emailRegex.test(email)) {
            event.preventDefault();
            alert("Email không hợp lệ! (VD: abc@gmail.com)");
            return;
        }
    });


    // Sidebar functionality
    const btnCOD = document.getElementById('btnCOD');
    const btnVNPAY = document.getElementById('btnVNPAY');
    const formCOD = document.getElementById('formCOD');
    const formVNPAY = document.getElementById('formVNPAY');

    btnCOD.addEventListener('click', () => {
        btnCOD.classList.add('active');
        btnVNPAY.classList.remove('active');
        formCOD.classList.add('active');
        formVNPAY.classList.remove('active');
        updateTotalPriceCOD();
    });

    btnVNPAY.addEventListener('click', () => {
        btnVNPAY.classList.add('active');
        btnCOD.classList.remove('active');
        formVNPAY.classList.add('active');
        formCOD.classList.remove('active');
        updateTotalPrice();
    });

    // Hàm định dạng tiền tệ
    function formatCurrency(amount) {
        return amount.toLocaleString('vi-VN') + '₫';
    }

    // Hàm validate số lượng
    function validateQuantity(input) {
        let value = parseInt(input.value);
        const min = 1;
        const max = parseInt(input.getAttribute('max'));

        // Nếu giá trị không hợp lệ, set về 1
        if (isNaN(value) || value < min) {
            value = min;
        } else if (value > max) {
            value = max;
        }

        input.value = value;
        return value;
    }

    // Hàm update trạng thái buttons
    function updateButtonStates(input) {
        const quantity = parseInt(input.value);
        const max = parseInt(input.getAttribute('max'));
        const target = input.id;

        const decreaseBtn = document.querySelector(`button[data-target="${target}"].decrease`);
        const increaseBtn = document.querySelector(`button[data-target="${target}"].increase`);

        // Disable nút giảm nếu số lượng là 1
        if (decreaseBtn) {
            decreaseBtn.disabled = (quantity <= 1);
        }

        // Disable nút tăng nếu số lượng đạt max
        if (increaseBtn) {
            increaseBtn.disabled = (quantity >= max);
        }
    }

    // Hàm thanh toán VNPay
    function thanhtoan(amount1, idDonHang) {
        fetch("/pay/" + amount1 + "/" + idDonHang)
            .then(response => response.text())
            .then(paymentUrl => {
                window.location.href = paymentUrl;
            })
            .catch(error => {
                console.error("Lỗi khi lấy URL thanh toán:", error);
                alert("Đã xảy ra lỗi. Vui lòng thử lại!");
            });
    }

    // Xử lý phí vận chuyển COD
    document.getElementById('tinhThanhPhoCOD').addEventListener('change', function () {
        const input = this.value.trim().toLowerCase();
        const shippingInfo = document.getElementById('shipping-info-cod');
        const shippingFeeElement = document.getElementById('shippingFeeCOD');
        const phiVanChuyen = document.getElementById('phiVanChuyenCOD');
        let shippingFee = '30,000₫';
        let feeValue = 30000;

        if (input === 'hà nội') {
            shippingInfo.style.color = 'green';
            shippingInfo.textContent = '  Miễn phí vận chuyển';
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

    // Xử lý phí vận chuyển VNPAY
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
        updateTotalPrice();
    });

    // Hàm cập nhật tổng tiền cho tất cả các sản phẩm (COD)
    function updateTotalPriceCOD() {
        let totalPrice = 0;
        let shippingFee = parseInt(document.getElementById('phiVanChuyenCOD').value) || 0;

        document.querySelectorAll('#formCOD .quantity-input').forEach(function (input) {
            const price = parseFloat(input.dataset.price);
            const quantity = validateQuantity(input);

            if (!isNaN(price) && !isNaN(quantity)) {
                totalPrice += price * quantity;
            }
            updateButtonStates(input);
        });

        // Tổng tạm tính (chưa trừ voucher)
        let totalPayPrice = totalPrice + shippingFee;

        // 🔥 Lấy giá trị voucher được chọn
        const voucherSelect = document.getElementById("voucher");
        let voucherDiscount = 0;
        if (voucherSelect && voucherSelect.value !== "") {
            voucherDiscount = parseInt(voucherSelect.selectedOptions[0].getAttribute("data-giamgia")) || 0;
        }

        // Hiển thị số tiền voucher giảm
        document.getElementById("voucherIdCOD").textContent = formatCurrency(voucherDiscount);

        // Tổng sau khi trừ voucher
        let finalPayPrice = totalPayPrice - voucherDiscount ;
        if (finalPayPrice < 0) finalPayPrice = 0; // tránh âm tiền

        // Cập nhật input hidden
        document.getElementById('totalPriceInputCOD').value = totalPrice;
        document.getElementById('totalPayPriceInputCOD').value = finalPayPrice;
        console.log(finalPayPrice)

        // Hiển thị ra UI
        document.getElementById('total-price-cod').textContent = formatCurrency(totalPrice);
        document.getElementById('total-pay-price-cod').textContent = formatCurrency(finalPayPrice);

        // 🔥 lọc lại voucher theo tổng đơn hàng
        updateVoucherOptionsCOD();
    }


    // Hàm cập nhật tổng tiền cho tất cả các sản phẩm (VNPAY)
    function updateTotalPrice() {
        let totalPrice = 0;
        let shippingFee = parseInt(document.getElementById('phiVanChuyen').value) || 0;

        // Lặp qua tất cả các ô nhập số lượng và tính tổng tiền
        document.querySelectorAll('#formVNPAY .quantity-input').forEach(function (input) {
            const price = parseFloat(input.dataset.price);
            const quantity = validateQuantity(input);

            if (!isNaN(price) && !isNaN(quantity)) {
                totalPrice += price * quantity;
            }

            updateButtonStates(input);
        });

        // Tính tổng tiền thanh toán (bao gồm phí vận chuyển)
        const totalPayPrice = totalPrice + shippingFee;

        // Cập nhật giá trị vào input ẩn
        document.getElementById('totalPriceInput').value = totalPrice;
        document.getElementById('totalPayPriceInput').value = totalPayPrice;

        // Hiển thị tổng tiền hàng
        document.getElementById('total-price').textContent = formatCurrency(totalPrice);
        document.getElementById('total-pay-price').textContent = formatCurrency(totalPayPrice);

        updateVoucherOptionsCOD();
    }

    // Xử lý sự kiện tăng/giảm số lượng
    document.querySelectorAll('.quantity-btn').forEach(button => {
        button.addEventListener('click', function () {
            const targetId = this.getAttribute('data-target');
            const input = document.getElementById(targetId);

            if (!input) return;

            const maxQuantity = parseInt(input.getAttribute('max'));
            let quantity = parseInt(input.value);

            if (this.classList.contains('increase')) {
                if (quantity < maxQuantity) {
                    quantity++;
                }
            } else if (this.classList.contains('decrease')) {
                if (quantity > 1) {
                    quantity--;
                }
            }

            input.value = quantity;
            updateButtonStates(input);

            // Cập nhật tổng tiền dựa trên form hiện tại
            if (input.closest('#formCOD')) {
                updateTotalPriceCOD();
                autoSelectBestVoucher(true);
            } else if (input.closest('#formVNPAY')) {
                updateTotalPrice();
            }
        });
    });

    // Xử lý input số lượng khi người dùng nhập trực tiếp
    document.querySelectorAll('.quantity-input').forEach(input => {
        // Chặn nhập các ký tự không phải số
        input.addEventListener('keypress', function (e) {
            // Chỉ cho phép số, backspace, delete, tab, escape, enter, và các phím điều hướng
            if (!/[0-9]/.test(e.key) &&
                !['Backspace', 'Delete', 'Tab', 'Escape', 'Enter', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
                e.preventDefault();
            }
        });

        // Xử lý khi người dùng nhập xong
        input.addEventListener('input', function () {
            validateQuantity(this);
            updateButtonStates(this);

            // Cập nhật tổng tiền dựa trên form hiện tại
            if (this.closest('#formCOD')) {
                updateTotalPriceCOD();
            } else if (this.closest('#formVNPAY')) {
                updateTotalPrice();
            }
        });

        // Xử lý khi mất focus
        input.addEventListener('blur', function () {
            validateQuantity(this);
            updateButtonStates(this);

            // Cập nhật tổng tiền dựa trên form hiện tại
            if (this.closest('#formCOD')) {
                updateTotalPriceCOD();
            } else if (this.closest('#formVNPAY')) {
                updateTotalPrice();
            }
        });

        // Xử lý paste
        input.addEventListener('paste', function (e) {
            e.preventDefault();
            const paste = (e.clipboardData || window.clipboardData).getData('text');
            const number = parseInt(paste);

            if (!isNaN(number)) {
                this.value = number;
                validateQuantity(this);
                updateButtonStates(this);

                // Cập nhật tổng tiền dựa trên form hiện tại
                if (this.closest('#formCOD')) {
                    updateTotalPriceCOD();
                } else if (this.closest('#formVNPAY')) {
                    updateTotalPrice();
                }
            }
        });
    });

    // Xử lý form submit cho VNPay
    document.getElementById('formthanhtoans1112').addEventListener('submit', function (e) {
        e.preventDefault();

        const selectTinh = document.getElementById("tinhThanhPho");
        if (selectTinh.value === "") {
            alert("Vui lòng chọn Tỉnh/Thành phố!");
            selectTinh.style.border = "2px solid red";
            selectTinh.focus();
            return;
        } else {
            selectTinh.style.border = "";
        }

        // Kiểm tra số điện thoại và email
        const phone = document.getElementById("soDienThoai").value.trim();
        const email = document.getElementById("email").value.trim();
        const phoneRegex = /^0\d{9}$/;
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!phoneRegex.test(phone)) {
            alert("Số điện thoại không hợp lệ! (VD: 0912345678)");
            return;
        }

        if (!emailRegex.test(email)) {
            alert("Email không hợp lệ! (VD: abc@gmail.com)");
            return;
        }

        // Kiểm tra tất cả số lượng trước khi submit
        let isValid = true;
        document.querySelectorAll('#formVNPAY .quantity-input').forEach(function (input) {
            const quantity = validateQuantity(input);
            const max = parseInt(input.getAttribute('max'));

            if (quantity > max) {
                isValid = false;
                alert(`Số lượng sản phẩm không được vượt quá ${max}`);
                return;
            }
        });

        if (!isValid) return;

        const formData = new FormData();

        // Thu thập thông tin cơ bản
        formData.append('tenNguoiNhan', document.getElementById('tenNguoiNhan').value);
        formData.append('soDienThoai', document.getElementById('soDienThoai').value);
        formData.append('email', document.getElementById('email').value);
        formData.append('diaChi', document.getElementById('diaChi').value);
        formData.append('tinhThanhPho', document.getElementById('tinhThanhPho').value);
        formData.append('phiVanChuyen', document.getElementById('phiVanChuyen').value);

        // Thu thập ID sản phẩm chi tiết
        const idSanPhamChiTietInputs = document.querySelectorAll('#formVNPAY input[name="idSanPhamChiTiet"]');
        idSanPhamChiTietInputs.forEach(input => {
            formData.append('idSanPhamChiTiet', input.value);
        });

        // Thu thập số lượng cho từng sản phẩm
        document.querySelectorAll('#formVNPAY .quantity-input').forEach(input => {
            const id = input.dataset.id;
            const quantity = input.value;
            formData.append('soLuongBH_' + id, quantity);
        });

        // Tính tổng tiền
        const totalPrice = parseFloat(document.getElementById('totalPriceInput').value);
        const totalPayPrice = parseFloat(document.getElementById('totalPayPriceInput').value);

        formData.append('totalPrice', totalPayPrice);
        formData.append('voucherIdInput', 0); // Giỏ hàng VNPay chưa có voucher
        formData.append('ghiChuZ', ''); // Chưa có ghi chú

        // 🔥 GỌI API MỚI: /api/addgiohang-vnpay thay vì /api/addgiohang
        fetch('/api/addgiohang-vnpay', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.orderId) {
                    // Tạo payment URL với VNPay
                    fetch('/vnpay/create-payment', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: 'amount=' + Math.round(totalPayPrice) + '&orderId=' + data.orderId
                    })
                        .then(response => response.text())
                        .then(paymentUrl => {
                            if (paymentUrl && !paymentUrl.startsWith('error')) {
                                window.location.href = paymentUrl;
                            } else {
                                alert('Không thể tạo link thanh toán. Vui lòng thử lại!');
                            }
                        })
                        .catch(error => {
                            console.error('Lỗi khi tạo payment URL:', error);
                            alert('Đã xảy ra lỗi. Vui lòng thử lại!');
                        });
                } else {
                    throw new Error('Không thể tạo đơn hàng');
                }
            })
            .catch(error => {
                console.error('Lỗi:', error);
                alert('Đã xảy ra lỗi. Vui lòng thử lại!');
            });
    });

    // Khởi tạo tổng tiền ban đầu
    document.addEventListener('DOMContentLoaded', function () {
        // Khởi tạo trạng thái buttons
        document.querySelectorAll('.quantity-input').forEach(input => {
            validateQuantity(input);
            updateButtonStates(input);
        });

        updateTotalPriceCOD();
        updateTotalPrice();
    });

    document.getElementById("voucher").addEventListener("change", function() {
        updateTotalPriceCOD();
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>