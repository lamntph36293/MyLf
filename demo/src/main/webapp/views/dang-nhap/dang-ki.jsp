<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<!DOCTYPE HTML>
<html lang="en">
<head>
    <title>Đăng Ký</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="css/font-awesome.css"> <!-- Font-Awesome-Icons-CSS -->

    <script>
        function validateForm() {
            var tenKhachHang = document.forms["formDangky"]["tenKhachHang"].value;
            var sdt = document.forms["formDangky"]["sdt"].value;
            var email = document.forms["formDangky"]["email"].value;
            var matKhau = document.forms["formDangky"]["matKhau"].value;

            // Reset thông báo lỗi client-side
            document.getElementById("loiTen").innerText = "";
            document.getElementById("loiSdt").innerText = "";
            document.getElementById("loiEmail").innerText = "";
            document.getElementById("loiMatKhau").innerText = "";

            let isValid = true;

            // Kiểm tra tên
            if (tenKhachHang.length < 3 || tenKhachHang.length > 50) {
                document.getElementById("loiTen").innerText = "Tên phải từ 3 đến 50 ký tự.";
                isValid = false;
            }

            // Kiểm tra số điện thoại
            var sdtPattern = /^0[0-9]{9}$/;
            if (!sdtPattern.test(sdt)) {
                document.getElementById("loiSdt").innerText = "Số điện thoại phải 10 số và bắt đầu bằng số 0.";
                isValid = false;
            }

            // Kiểm tra email
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                document.getElementById("loiEmail").innerText = "Email không đúng định dạng.";
                isValid = false;
            }

            // Kiểm tra mật khẩu
            if (matKhau.length < 6) {
                document.getElementById("loiMatKhau").innerText = "Mật khẩu phải có ít nhất 6 ký tự.";
                isValid = false;
            }

            return isValid;
        }

        document.addEventListener('DOMContentLoaded', function() {
            <c:if test="${not empty thongBaoThanhCong}">
            //chuyen trang sau 4s
            setTimeout(function() {
                window.location.href = "${pageContext.request.contextPath}/dang-nhap/login";
            }, 4000);
            </c:if>
        });
    </script>

    <style>
        .error {
            color: red;
            font-size: 0.9rem;
        }

        .dang-ki {
            background-image: url("/images/Bia1.jpg");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
            padding: 0;
        }

        .sub-main-w3 {
            background: #fff;
            padding: 40px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            width: 350px;
            border-radius: 8px;
            font-family: 'Open Sans', sans-serif;
        }

        .wthree-pro h2 {
            text-align: center;
            font-size: 1.5rem;
            color: #333;
        }

        .pom-agile {
            position: relative;
            margin: 20px 5px 5px 5px;
        }

        .pom-agile input,
        .pom-agile select {
            width: 93%;
            padding: 12px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .sub-w3l {
            display: flex;
            justify-content: center; /* Căn giữa cho nút đăng ký */
            align-items: center;
        }

        .right-w3l input[type="submit"] {
            margin-top: 10px;
            width: 100%; /* Chiều rộng 100% của container */
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            background-color: limegreen;
            color: #fff;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .right-w3l input[type="submit"]:hover {
            background-color: darkgreen;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
        }

        .footer p {
            font-size: 14px;
        }

        .formDN a {
            text-decoration: none;
            color: #007bff;
        }

        .formDN a:hover {
            text-decoration: underline;
        }

        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
            width: 100%;
            padding: 12px;
            font-size: 16px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        a {
            color: #4CAF50;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
        .thong-bao-thanh-cong {
            background-color: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #c3e6cb;
        }

        .thong-bao-that-bai {
            background-color: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>

<body>
<div class="dang-ki">
    <div class="sub-main-w3">
        <div class="wthree-pro">
            <h2>ĐĂNG KÝ</h2>
        </div>

        <!-- Thông báo từ server -->
        <c:if test="${not empty thongBaoThanhCong}">
            <div id="thongBaoThanhCong" class="thong-bao-thanh-cong">
                    ${thongBaoThanhCong}
            </div>
        </c:if>


        <c:if test="${not empty thongBaoThatBai}">
            <div class="thong-bao-that-bai">
                    ${thongBaoThatBai}
            </div>
        </c:if>

        <form name="formDangky" action="${pageContext.request.contextPath}/dang-nhap/dang-ki" method="post"
              onsubmit="return validateForm()">
            <div class="pom-agile">
                <input placeholder="Tên" name="tenKhachHang" type="text" value="${khachHang.tenKhachHang}" required>
                <span id="loiTen" class="error"></span>
            </div>
            <div class="pom-agile">
                <input placeholder="Ngày Sinh" name="ngaySinh" type="date" value="${khachHang.ngaySinh}" required>
            </div>
            <div class="pom-agile">
                <select name="gioiTinh" required>
                    <option value="" disabled <c:if test="${empty khachHang.gioiTinh}">selected</c:if>>Chọn Giới Tính</option>
                    <option value="Nam" <c:if test="${khachHang.gioiTinh eq 'Nam'}">selected</c:if>>Nam</option>
                    <option value="Nữ" <c:if test="${khachHang.gioiTinh eq 'Nữ'}">selected</c:if>>Nữ</option>
                </select>
            </div>
            <div class="pom-agile">
                <input placeholder="SĐT" name="sdt" type="text" value="${khachHang.sdt}" required>
                <span id="loiSdt" class="error">${sdtError}</span>
            </div>

            <div class="pom-agile">
                <select name="diaChi" required>
                    <option value="" disabled selected>Chọn Tỉnh/Thành Phố</option>
                    <c:forEach var="tinhThanh" items="${tinhThanhs}">
                        <option value="${tinhThanh}"
                                <c:if test="${khachHang.diaChi eq tinhThanh}">selected</c:if>>
                                ${tinhThanh}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="pom-agile">
                <input placeholder="Email" name="email" type="email" value="${khachHang.email}" required>
                <span id="loiEmail" class="error">${emailError}</span>
            </div>
            <div class="pom-agile">
                <input placeholder="Mật Khẩu" name="matKhau" type="password" value="${khachHang.matKhau}" required>
                <span id="loiMatKhau" class="error"></span>
            </div>
            <div class="sub-w3l">
                <div class="right-w3l">
                    <input type="submit" value="Đăng Ký">
                </div>
            </div>
        </form>
        <div style="text-align: center; margin-top: 20px">
            <a href="${pageContext.request.contextPath}/dang-nhap/login">Đã có tài khoản? Đăng Nhập</a>
        </div>
    </div>
</div>
</body>
</html>