<%@page language="java" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông tin cá nhân</title>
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
        .toast {
            position: fixed;
            top: 25px;
            right: 25px;
            min-width: 300px;
            max-width: 380px;
            padding: 14px 18px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 15px;
            font-weight: 500;
            color: #fff;
            box-shadow: 0 10px 30px rgba(0,0,0,0.18);
            z-index: 9999;
            animation: slideIn 0.5s ease, fadeOut 0.5s ease 3s forwards;
        }

        .toast-success {
            background: linear-gradient(135deg, #20c997, #38d9a9);
        }

        .toast-error {
            background: linear-gradient(135deg, #ff6b6b, #fa5252);
        }

        .toast-icon {
            font-size: 20px;
        }

        @keyframes slideIn {
            from {
                transform: translateX(120%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes fadeOut {
            to {
                opacity: 0;
                transform: translateX(120%);
            }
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
            /*background-color: black;*/
            /*color: white;*/
            /*border: 1px solid black;*/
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

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<div id="toast"
     style="display:none;
            position:fixed;
            top:20px;
            right:20px;
            background:#28a745;
            color:white;
            padding:15px 20px;
            border-radius:6px;
            z-index:9999;">
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        <% if (request.getAttribute("successMessage") != null) { %>
        const toast = document.getElementById("toast");
        toast.innerText = "<%= request.getAttribute("successMessage") %>";
        toast.style.display = "block";

        setTimeout(() => {
            toast.style.display = "none";
        }, 3000);
        <% } %>
    });
</script>

<div class="container">
    <h2>Thông tin cá nhân</h2>

<%--    <form action="/khach-hang/add" method="post">--%>
<%--        <div class="form-group">--%>
<%--            <label for="maKhachHang">Mã khách hàng</label>--%>
<%--            <input type="text" id="maKhachHang" name="maKhachHang" class="form-control" value="${khachHang.maKhachHang}">--%>
<%--        </div>--%>

        <div class="form-group">
            <label for="tenKhachHang">Tên khách hàng</label>
            <div style="display: flex">

                <input type="text" style="width: 55%" id="tenKhachHang" name="tenKhachHang" class="form-control" value="${khachHang.tenKhachHang}" readonly>

                <a href="/trang-chu/sua-thong-tin" class="btn btn-warning" style="margin-left: 45px">Chỉnh sửa thông tin</a>
<%--                    <button style="margin-left: 45px" class="btn btn-warning">Chỉnh sửa thông tin</button>--%>

            </div>
        </div>

        <div class="form-group">
            <label for="ngaySinh">Ngày sinh</label>
            <input type="text" id="ngaySinh" name="ngaySinh" class="form-control" value="${formattedNgaySinh}" readonly>
        </div>

        <div class="form-group">
            <label for="gioiTinh">Giới tính</label>
            <select class="form-control" id="gioiTinh" name="gioiTinh" disabled>
                <option value="Nam" ${khachHang.gioiTinh == 'Nam' ? 'selected' : ''}>Nam</option>
                <option value="Nữ" ${khachHang.gioiTinh == 'Nữ' ? 'selected' : ''}>Nữ</option>
            </select>
        </div>

        <div class="form-group">
            <label for="sdt">Số điện thoại</label>
            <input type="text" id="sdt" name="sdt" class="form-control" value="${khachHang.sdt}" readonly>
        </div>

        <div class="form-group">
            <label for="sdt">Email</label>
            <input type="text" id="email" name="email" class="form-control" value="${khachHang.email}" readonly>
        </div>

        <div class="form-group">
            <label for="diaChi">Địa chỉ</label>
            <input type="text" id="diaChi" name="diaChi" class="form-control" value="${khachHang.diaChi}" readonly>
        </div>

<%--        <div class="form-group">--%>
<%--            <label for="email">Email</label>--%>
<%--            <input type="email" id="email" name="email" class="form-control" value="${khachHang.email}">--%>
<%--        </div>--%>

<%--        <div class="form-group">--%>
<%--            <label for="matKhau">Mật khẩu</label>--%>
<%--            <input type="password" id="matKhau" name="matKhau" class="form-control" value="${khachHang.matKhau}">--%>
<%--        </div>--%>

    <div class="form-actions">
        <a href="/trang-chu/trang-chu" class="btn-back">Quay lại</a>
        <a href="/trang-chu/hoa-don-khach-hang" class="btn-back" style="margin-left: 10px">Hóa đơn của tôi</a>
    </div>

<%--    </form>--%>
</div>
</body>
</html>
