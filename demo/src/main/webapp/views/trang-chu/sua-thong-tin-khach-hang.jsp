<%@page language="java" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa thông tin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background-color: #ffffff; /* Nền trắng */
        }

        .container {
            background-color: #ffffff; /* Nền trắng */
            border: 1px solid black; /* Đường viền đen */
            padding: 40px;
            border-radius: 8px;
            width: 100%;
            max-width: 600px;
        }
        h2 {
            text-align: center;
            color: black; /* Chữ màu đen */
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: black; /* Chữ màu đen */
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-control {
            border: 1px solid black; /* Đường viền đen */
            border-radius: 4px;
        }

        .btn {
            border: 1px solid black;
            border-radius: 4px;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
        }

        .btn:hover {
            background-color: #333333; /* Đậm hơn khi hover */
        }

        .btn-back {
            background-color: #f8f9fa;
            color: black;
            border: 1px solid black;
            border-radius: 4px;
            padding: 10px 20px;
            font-size: 16px;
            text-decoration: none;
        }

        .btn-back:hover {
            background-color: #e0e0e0; /* Màu xám nhạt khi hover */
        }

        .form-actions {
            text-align: center;
            margin-top: 30px;
        }

        .error-message {
            color: red;
            font-size: 12px;
            margin-top: 5px;
            display: none;
        }

        .input-error {
            border-color: red !important;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Thông tin cá nhân</h2>

    <form action="/trang-chu/sua" method="post" onsubmit="return validateForm()">
        <div class="form-group">
            <label for="tenKhachHang">Tên khách hàng</label>
            <input type="text" id="tenKhachHang" name="tenKhachHang" class="form-control" value="${khachHang.tenKhachHang}">
            <div id="tenKhachHangError" class="error-message"></div>
        </div>

        <div class="form-group">
            <label for="ngaySinh">Ngày sinh</label>
            <input type="date" id="ngaySinh" name="ngaySinh" class="form-control" value="${formattedNgaySinh}">
        </div>

        <div class="form-group">
            <label for="gioiTinh">Giới tính</label>
            <select class="form-control" id="gioiTinh" name="gioiTinh">
                <option value="Nam" ${khachHang.gioiTinh == 'Nam' ? 'selected' : ''}>Nam</option>
                <option value="Nữ" ${khachHang.gioiTinh == 'Nữ' ? 'selected' : ''}>Nữ</option>
            </select>
        </div>

        <div class="form-group">
            <label for="sdt">Số điện thoại</label>
            <input type="text" class="form-control" id="sdt" name="sdt" value="${khachHang.sdt}" required>
            <div id="sdtError" class="error-message"></div>
        </div>

        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" class="form-control" value="${khachHang.email}" required>
            <div id="emailError" class="error-message"></div>
        </div>

        <div class="form-group">
            <label for="diaChi">Địa chỉ</label>
            <input type="text" id="diaChi" name="diaChi" class="form-control" value="${khachHang.diaChi}">
            <div id="diaChiError" class="error-message"></div>
        </div>

        <div class="form-group">
            <label for="matKhau">Mật khẩu</label>
            <input type="password" id="matKhau" name="matKhau" class="form-control" value="${khachHang.matKhau}">
            <div id="matKhauError" class="error-message"></div>
        </div>

        <div class="form-actions">
            <a href="/trang-chu/thong-tin-khach-hang" class="btn btn-success">Quay lại</a>
            <button type="submit" id="submitBtn" class="btn btn-primary">Sửa</button>
        </div>
    </form>
</div>

<script>
    function validateLength(value, min, max) {
        return value.length >= min && value.length <= max;
    }
    const existingPhones = [
        <c:forEach var="sdtItem" items="${sdt}" varStatus="status">
        "${sdtItem}"<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];

    const existingEmails = [
        <c:forEach var="emailItem" items="${emaill}" varStatus="status">
        "${emailItem}"<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];

    const existingPhonesKhach = [
        <c:forEach var="sdtKhachItem" items="${sdtKhach}" varStatus="status">
        "${sdtKhachItem}"<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];

    const existingEmailsKhach = [
        <c:forEach var="emailKhachItem" items="${emaillKhach}" varStatus="status">
        "${emailKhachItem}"<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];

    function checkPhoneExists(phone) {
        const currentUserPhone = "${khachHang.sdt}";

        if (phone === currentUserPhone) {
            return false;
        }

        return existingPhones.includes(phone) || existingPhonesKhach.includes(phone);
    }


    function checkEmailExists(email) {
        const currentUserEmail = "${khachHang.email}";

        if (email === currentUserEmail) {
            return false;
        }

        return existingEmails.includes(email) || existingEmailsKhach.includes(email);
    }

    function validatePhoneNumber(phone) {
        const phoneRegex = /^(0[3|5|7|8|9])+([0-9]{8})$/;
        return phoneRegex.test(phone);
    }

    function validateEmail(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    }

    function showError(elementId, message) {
        const errorElement = document.getElementById(elementId);
        errorElement.textContent = message;
        errorElement.style.display = 'block';

        const inputElement = document.getElementById(elementId.replace('Error', ''));
        inputElement.classList.add('input-error');
    }

    function hideError(elementId) {
        const errorElement = document.getElementById(elementId);
        errorElement.style.display = 'none';

        const inputElement = document.getElementById(elementId.replace('Error', ''));
        inputElement.classList.remove('input-error');
    }

    document.getElementById('sdt').addEventListener('input', function() {
        const phone = this.value.trim();

        if (phone === '') {
            showError('sdtError', 'Số điện thoại không được để trống');
            return;
        }

        if (!validatePhoneNumber(phone)) {
            showError('sdtError', 'Số điện thoại không hợp lệ.');
        } else if (checkPhoneExists(phone)) {
            showError('sdtError', 'Số điện thoại đã tồn tại');
        } else {
            hideError('sdtError');
        }
    });

    document.getElementById('email').addEventListener('input', function() {
        const email = this.value.trim();

        if (email === '') {
            showError('emailError', 'Email không được để trống');
            return;
        }

        if (!validateEmail(email)) {
            showError('emailError', 'Email không hợp lệ.');
        } else if (checkEmailExists(email)) {
            showError('emailError', 'Email đã tồn tại');
        } else {
            hideError('emailError');
        }
    });

    function validateForm() {
        const phone = document.getElementById('sdt').value.trim();
        const email = document.getElementById('email').value.trim();
        const diaChi = document.getElementById('diaChi').value.trim();
        const mk = document.getElementById('matKhau').value.trim();
        const ten = document.getElementById('tenKhachHang').value.trim();

        let isValid = true;

        if (ten === '') {
            showError('tenKhachHangError', 'Tên khách hàng không được để trống');
            isValid = false;
        } else if (!validateLength(ten, 3, 50)) {
            showError('tenKhachHangError', 'Tên khách hàng phải từ 3–50 ký tự');
            isValid = false;
        } else {
            hideError('tenKhachHangError');
        }
        if (phone === '') {
            showError('sdtError', 'Số điện thoại không được để trống');
            isValid = false;
        } else if (!validatePhoneNumber(phone)) {
            showError('sdtError', 'Số điện thoại không hợp lệ.');
            isValid = false;
        } else if (checkPhoneExists(phone)) {
            showError('sdtError', 'Số điện thoại đã tồn tại');
            isValid = false;
        } else {
            hideError('sdtError');
        }

        if (email === '') {
            showError('emailError', 'Email không được để trống');
            isValid = false;
        } else if (!validateEmail(email)) {
            showError('emailError', 'Email không hợp lệ.');
            isValid = false;
        } else if (checkEmailExists(email)) {
            showError('emailError', 'Email đã tồn tại');
            isValid = false;
        }else if (!validateLength(email, 5, 50)) {
            showError('emailError', 'Email phải từ 5–50 ký tự');
            isValid = false;
        } else {
            hideError('emailError');
        }

        if (diaChi === '') {
            showError('diaChiError', 'Địa chỉ không được để trống');
            isValid = false;
        } else if (!validateLength(diaChi, 5, 100)) {
            showError('diaChiError', 'Địa chỉ phải từ 5–100 ký tự');
            isValid = false;
        } else {
            hideError('diaChiError');
        }
        if (mk === '') {
            showError('matKhauError', 'Mật khẩu không được để trống');
            isValid = false;
        } else if (!validateLength(mk, 6, 30)) {
            showError('matKhauError', 'Mật khẩu phải từ 6–30 ký tự');
            isValid = false;
        } else {
            hideError('matKhauError');
        }
        return isValid;
    }

    document.addEventListener('DOMContentLoaded', function() {
        const phoneInput = document.getElementById('sdt');
        const emailInput = document.getElementById('email');

        if (phoneInput.value.trim() !== '') {
            phoneInput.dispatchEvent(new Event('input'));
        }

        if (emailInput.value.trim() !== '') {
            emailInput.dispatchEvent(new Event('input'));
        }
    });
</script>
</body>
</html>