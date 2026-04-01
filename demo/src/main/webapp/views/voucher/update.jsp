<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa voucher</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f0f0;
            font-family: 'Comic Sans MS', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .container {
            background-color: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 600px;
        }

        h2 {
            text-align: center;
            color: #007bff;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-control {
            border: 2px solid #007bff;
            border-radius: 8px;
        }

        .btn {
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            font-size: 16px;
            transition: box-shadow 0.3s ease;
        }

        .btn-back {
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            font-size: 16px;
            text-decoration: none;
            transition: box-shadow 0.3s ease, background-color 0.3s ease;
        }

        .btn-back:hover {
            background-color: #218838;
            box-shadow: 0px 0px 15px 5px rgba(0, 123, 255, 0.7);
        }

        .btn:hover {
            box-shadow: 0px 0px 15px 5px rgba(0, 123, 255, 0.7);
        }

        .form-actions {
            text-align: center;
            margin-top: 30px;
        }

        label {
            margin-top: 10px;
        }

        .form-group input {
            margin-top: 5px;
        }

        @media (max-width: 768px) {
            .container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Chỉnh sửa voucher</h2>
    <c:if test="${not empty errorUpdate}">
        <div class="alert alert-danger mt-3" role="alert">
                ${errorUpdate}
        </div>
    </c:if>

    <form action="/voucher/update/${vc.id_voucher}" method="post">
        <div class="form-group">
            <label for="ma">Mã voucher</label>
            <input type="text" id="ma" name="ma" class="form-control" value="${vc.ma}" readonly>
        </div>

        <div class="form-group">
            <label for="ten">Tên voucher</label>
            <input type="text" id="ten" name="ten" class="form-control" value="${vc.ten}">
        </div>

        <div class="form-group">
            <label for="ngay_bat_dau">Ngày bắt đầu</label>
            <input type="date" id="ngay_bat_dau" name="ngay_bat_dau" class="form-control" value="${vc.ngay_bat_dau}">
        </div>
        <div class="form-group">
            <label for="ngay_ket_thuc">Ngày kết thúc</label>
            <input type="date" id="ngay_ket_thuc" name="ngay_ket_thuc" class="form-control" value="${vc.ngay_ket_thuc}">
        </div>
        <div class="form-group">
            <label for="giaTri" class="form-label">Giá trị (Đ)</label>
            <input type="number" class="form-control" id="giaTri" name="gia_tri" min="1" value="${vc.gia_tri}">
        </div>

        <div class="form-group">
            <label for="dieuKien" class="form-label">Điều kiện áp dụng</label>
            <input type="text" class="form-control" id="dieuKien" name="dieu_kien_ap_dung" value="${vc.dieu_kien_ap_dung}">
        </div>
        <div class="form-group">
            <label for="soLuong" class="form-label">Số lượng</label>
            <input type="number" class="form-control" id="soLuong" name="so_luong" value="${vc.so_luong}">
        </div>

        <div class="form-actions">
            <button type="submit" class="btn">Cập nhật</button>
            <a href="/voucher/voucher" class="btn-back">Quay lại</a>
        </div>
    </form>
</div>
</body>
</html>
