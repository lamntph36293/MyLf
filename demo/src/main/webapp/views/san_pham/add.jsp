<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        .main-content {
            padding: 20px;
        }

        .navbar {
            background: #3563E9;
            padding: 12px 20px;
            color: white;
            font-size: 18px;
            font-weight: bold;
            border-radius: 6px;
        }

        .content {
            margin-top: 20px;
            background: #fff;
            padding: 25px 40px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .form-wrapper {
            width: 100%;
            display: flex;
            justify-content: center;
        }

        .left-box {
            width: 320px;
            display: flex;
            flex-direction: column;
        }

        .right-box {
            width: 360px;
        }

        .preview-wrapper {
            width: 300px;
            height: 300px;
            border: 2px dashed #ccc;
            border-radius: 10px;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            background: #fafafa;
        }

        #previewImg {
            max-width: 100%;
            max-height: 100%;
            display: none;
        }

        .row {
            display: flex;
            flex-direction: column;
            margin-bottom: 16px;
        }

        .ko {
            font-weight: 600;
            margin-bottom: 6px;
        }

        .lol {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        button, .btn {
            padding: 10px 18px;
            border-radius: 6px !important;
        }

        button {
            background: #3563E9;
            border: none;
            color: white;
            font-weight: 600;
            cursor: pointer;
        }

        button:hover {
            background: #274dc7;
        }

        .right-box .row:last-child {
            display: flex;
            flex-direction: row;
            gap: 12px;
        }
        .two-col-form {
            display: flex;
            gap: 40px;
        }
        .toast {
            position: fixed;
            top: 25px;
            right: 25px;
            width: 300px;
            padding: 16px 20px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.15);
            color: #fff;
            opacity: 0;
            transform: translateX(120%);
            transition: 0.4s ease;
            z-index: 999999;
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-family: "Segoe UI", sans-serif;
        }
        .toast.show {
            opacity: 1;
            transform: translateX(0);
        }
        .toast-title {
            font-weight: bold;
            font-size: 17px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .toast-msg {
            font-size: 14px;
            line-height: 1.4;
            opacity: 0.95;
        }

        .toast-error {
            background: #e63946;
        }

        .toast-success {
            background: #2ecc71;
        }
    </style>
</head>
<body>
<div id="toast" class="toast">
    <div class="toast-title"></div>
    <div class="toast-msg"></div>
</div>
<div class="main-content" id="content">
    <div class="navbar">
        <span>Thêm sản phẩm</span>
    </div>
    <div class="content">
        <div class="ok">
            <div class="form-wrapper">
                <form action="/san-pham/add" method="post" enctype="multipart/form-data" class="two-col-form">
                    <div class="left-box">
                        <p class="ko">Ảnh sản phẩm</p>
                        <div class="preview-wrapper">
                            <img id="previewImg" src="#" alt="preview">
                        </div>
                        <input type="file" class="lol mt-4" name="anhSP" accept="image/*" id="anhSPInput">
                    </div>
                    <script>
                        document.getElementById("anhSPInput").addEventListener("change", function (event) {
                            const file = event.target.files[0];
                            if (!file) return;

                            if (!file.type.match("image/jpeg") && !file.type.match("image/png")) {
                                alert("Chỉ được chọn ảnh JPG hoặc PNG!");
                                event.target.value = "";
                                document.getElementById("previewImg").style.display = "none";
                                return;
                            }

                            const reader = new FileReader();
                            reader.onload = function (e) {
                                const img = document.getElementById("previewImg");
                                img.src = e.target.result;
                                img.style.display = "block";
                            };
                            reader.readAsDataURL(file);
                        });
                    </script>
                    <div class="right-box">

                        <div class="row">
                            <p class="ko">Mã sản phẩm</p>
                            <input type="text" class="lol" value="${ma}" name="maSP" readonly>
                        </div>
                        <div class="row">
                            <p class="ko">Tên sản phẩm</p>
                            <input type="text" class="lol" name="tenSP" placeholder="Nhập tên sản phẩm">
                        </div>
                        <div class="row">
                            <p class="ko">Giá</p>
                            <input type="number" class="lol" name="giaSP" value="" id="giaSP" step="10000" >
                        </div>
                        <div class="row">
                            <p class="ko">Loại Sản phẩm</p>
                            <select class="lol" name="loai" >
                                <option value="" disabled selected>-- Chọn loại sản phẩm --</option>
                                <c:forEach var="item" items="${loai}">
                                    <option value="${item}">${item}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="row">
                            <p class="ko">Thương hiệu</p>
                            <select class="lol" name="thuongHieu" id="thuongHieu">
                                <option value="hi" hidden>-- Chọn thương hiệu --</option>
                                <c:forEach var="thuongHieu" items="${thuongHieu}">
                                    <option value="${thuongHieu.id_thuong_hieu}">${thuongHieu.ten_thuong_hieu}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="row">
                            <p class="ko">Mô tả</p>
                            <textarea name="moTa" id="moTa" cols="3" rows="5"></textarea>
                        </div>

                        <div class="row mt-4">
                            <button type="submit">Thêm sản phẩm</button>
                            <a href="/san-pham/index" class="btn btn-secondary mt-3" >Quay lại danh sách sản phẩm</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
    const giaInput = document.querySelector('#giaSP');

    function validateNonNegativeAndMaxLength(input, maxLength) {
        input.addEventListener('input', function () {
            let value = this.value;

            // Loại bỏ ký tự không phải số
            value = value.replace(/\D/g, '');

            // Giới hạn độ dài tối đa
            if (value.length > maxLength) {
                value = value.slice(0, maxLength);
            }

            this.value = value;
        });
    }

    validateNonNegativeAndMaxLength(giaInput, 10);

    function showToast(message, type = "error") {
        const toast = document.getElementById("toast");
        const title = toast.querySelector(".toast-title");
        const msg = toast.querySelector(".toast-msg");

        if (type === "error") {
            toast.className = "toast toast-error";
            title.innerHTML = "⚠ Thông báo";
        } else {
            toast.className = "toast toast-success";
            title.innerHTML = "✔ Thành công";
        }

        msg.innerText = message;

        toast.classList.add("show");
        setTimeout(() => toast.classList.remove("show"), 3000);
    }
    window.onload = function () {
        const errorMsg = "${errorMsg}";
        const successMsg = "${successMsg}";

        if (errorMsg && errorMsg.trim() !== "") {
            showToast(errorMsg, "error");
        }

        if (successMsg && successMsg.trim() !== "") {
            showToast(successMsg, "success");
        }
    }
    document.querySelector("form").addEventListener("submit", function(e) {

        let anh = document.getElementById("anhSPInput").value;
        let ten = document.querySelector("input[name='tenSP']").value.trim();
        let loai = document.querySelector("select[name='loai']").value;
        let thuongHieu = document.querySelector("select[name='thuongHieu']").value;
        let gia = document.querySelector("input[name='giaSP']").value.trim();
        let moTa = document.querySelector("textarea[name='moTa']").value.trim();


        if (!anh) {
            e.preventDefault();
            showToast("Vui lòng chọn ảnh sản phẩm!", "error");
            return;
        }

        if (ten === "") {
            e.preventDefault();
            showToast("Tên sản phẩm không được để trống!", "error");
            return;
        }

        if (loai === "") {
            e.preventDefault();
            showToast("Vui lòng chọn loại sản phẩm!", "error");
            return;
        }

        if (gia === "" || gia === null) {
            e.preventDefault();
            showToast("Giá sản phẩm không được để trống!", "error");
            return;
        }

        if (moTa === "") {
            e.preventDefault();
            showToast("Chưa nhập mô tả!", "error");
            return;
        }

        if (thuongHieu === "hi" || thuongHieu === "") {
            e.preventDefault();
            showToast("Vui lòng chọn thương hiệu!", "error");
            return;
        }
    });
</script>
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
