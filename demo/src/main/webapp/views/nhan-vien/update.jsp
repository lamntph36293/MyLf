<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cập nhật nhân viên</title>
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
    <h2>Cập nhật nhân viên</h2>
    <c:if test="${not empty errorUpdate}">
        <div class="alert alert-danger mt-3" role="alert">
                ${errorUpdate}
        </div>
    </c:if>

    <form action="/nhan-vien/update/${nv.id_nhan_vien}" method="post">
        <div class="form-group">
            <label for="ma_nv">Mã nhân viên</label>
            <input type="text" id="ma_nv" name="ma_nv" class="form-control" value="${nv.ma_nv}" readonly>
        </div>

        <div class="form-group">
            <label for="ten_nv">Tên nhân viên</label>
            <input type="text" id="ten_nv" name="ten_nv" class="form-control" value="${nv.ten_nv}">
        </div>

        <div class="form-group">
            <label for="ngay_sinh">Ngày sinh</label>
            <fmt:formatDate value="${nv.ngay_sinh}" pattern="dd-MM-yyyy" var="formattedDate"/>
            <input type="text" id="ngay_sinh" name="ngaySinhStr" class="form-control" value="${formattedDate}" placeholder="dd-MM-yyyy">
        </div>

        <div class="form-group">
            <label for="gioi_tinh">Giới tính</label>
            <select class="form-control" id="gioi_tinh" name="gioi_tinh">
                <option value="Nam" ${nv.gioi_tinh == 'Nam' ? 'selected' : ''}>Nam</option>
                <option value="Nữ" ${nv.gioi_tinh == 'Nữ' ? 'selected' : ''}>Nữ</option>
            </select>
        </div>

        <div class="form-group">
            <label for="sdt">Số điện thoại</label>
            <input type="text" id="sdt" name="sdt" class="form-control" value="${nv.sdt}">
        </div>

        <div class="form-group">
            <label for="dia_chi">Địa chỉ</label>
            <input type="text" id="dia_chi" name="dia_chi" class="form-control" value="${nv.dia_chi}">
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="text" id="email" name="email" class="form-control" value="${nv.email}">
        </div>
        <div class="form-group">
            <label for="chuc_vu">Chức vụ</label>
            <input type="text" id="chuc_vu" name="chuc_vu" class="form-control" value="${nv.chuc_vu}">
        </div>
        <div class="form-group">
            <label for="trang_thai">Trạng thái</label>
            <select name="trang_thai" class="form-control">
                <option value="1" ${nv.trang_thai == 1 ? 'selected' : ''}>Đang làm việc</option>
                <option value="0" ${nv.trang_thai == 0 ? 'selected' : ''}>Đã nghỉ</option>
            </select>
        </div>
        <div class="form-actions">
            <button type="submit" class="btn">Cập nhật</button>
            <a href="/nhan-vien/index" class="btn-back">Quay lại</a>
        </div>
    </form>
</div>
</body>
</html>
