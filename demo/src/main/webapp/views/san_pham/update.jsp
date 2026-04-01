<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cập nhật sản phẩm</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <%--    <script>--%>
    <%--        function confirmUpdate() {--%>
    <%--            return confirm("Bạn có chắc chắn muốn cập nhật sản phẩm này không?");--%>
    <%--        }--%>
    <%--    </script>--%>
    <style>
        .content {
            max-width: 850px;
            margin: auto;
            padding: 20px;
        }

        h3 {
            margin-bottom: 20px;
        }

        .row {
            margin-bottom: 18px;
            display: flex;
            flex-direction: column;
        }

        .ko {
            font-weight: bold;
            margin-bottom: 6px;
        }

        .lol {
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            width: 100%;
        }

        button.btn-primary {
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 16px;
        }

        .image-section {
            display: flex;
            gap: 25px;
            align-items: flex-start;
            justify-content: flex-start;
            margin-bottom: 20px;
        }

        #currentImg {
            width: 180px;
            height: 180px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .preview-wrapper {
            width: 180px;
            height: 180px;
            border: 1px dashed #aaa;
            border-radius: 8px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #fafafa;
            overflow: hidden;
        }

        .preview-wrapper img {
            display: none;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .image-label {
            font-weight: bold;
            margin-bottom: 8px;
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
        .custom-modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            animation: fadeIn 0.3s;
        }

        .custom-modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 0;
            border-radius: 8px;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
            animation: slideIn 0.3s;
        }

        .custom-modal-header {
            padding: 20px;
            background-color: #4CAF50;
            color: white;
            border-radius: 8px 8px 0 0;
            font-size: 18px;
            font-weight: bold;
        }

        .custom-modal-body {
            padding: 20px;
            font-size: 16px;
            color: #333;
        }

        .custom-modal-footer {
            padding: 15px 20px;
            text-align: right;
            border-top: 1px solid #e0e0e0;
        }

        .custom-modal-btn {
            padding: 10px 20px;
            margin-left: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .custom-modal-btn-cancel {
            background-color: #f1f1f1;
            color: #333;
        }

        .custom-modal-btn-cancel:hover {
            background-color: #ddd;
        }

        .custom-modal-btn-confirm {
            background-color: #4CAF50;
            color: white;
        }

        .custom-modal-btn-confirm:hover {
            background-color: #45a049;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideIn {
            from {
                transform: translateY(-50px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
    </style>
</head>
<body>
<div id="toast" class="toast">
    <div class="toast-title"></div>
    <div class="toast-msg"></div>
</div>
<div id="confirmModal" class="custom-modal">
    <div class="custom-modal-content">
        <div class="custom-modal-header">
            ✓ Xác nhận cập nhật
        </div>
        <div class="custom-modal-body">
            Bạn có chắc chắn muốn cập nhật sản phẩm này không?
        </div>
        <div class="custom-modal-footer">
            <button type="button" class="custom-modal-btn custom-modal-btn-cancel" onclick="closeModal()">
                Hủy
            </button>
            <button type="button" class="custom-modal-btn custom-modal-btn-confirm" onclick="confirmSubmit()">
                Xác nhận
            </button>
        </div>
    </div>
</div>
<div class="main-content" id="content">
    <div class="content">
        <div class="mb-4" style="text-align: center">
            <h3>Chỉnh sửa sản phẩm</h3>
        </div>
        <form id="updateForm" action="/san-pham/cap-nhat" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${sp.id}">

            <div class="ok">
                <div class="row" hidden>
                    <label class="ko" for="ma">Mã sản phẩm:</label>
                    <input type="text" class="lol" id="ma" name="ma" value="${sp.ma}" readonly>
                </div>

                <div class="row">
                    <div class="image-section">
                        <div>
                            <p class="image-label">Ảnh hiện tại:</p>
                            <img src="${sp.anh}" id="currentImg">
                        </div>
                        <div>
                            <p class="image-label">Chọn ảnh mới:</p>
                            <input type="file" class="lol" name="anhFile" id="anhSPInput" accept="image/*">

                            <p class="image-label" style="margin-top:10px;">Preview ảnh mới:</p>
                            <div class="preview-wrapper">
                                <img id="previewImg" src="#">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <label class="ko" for="ten">Tên sản phẩm:</label>
                    <input type="text" class="lol" id="ten" name="ten" value="${tenGoc}">
                </div>
                <div class="row">
                    <label class="ko">Giá sản phẩm:</label>
                    <input type="number" class="lol" name="giaSP" value="${sp.gia_ban}" id="giaSP"  step="10000" min="0">
                </div>

<%--                <div class="row">--%>
<%--                    <p class="ko">Giá</p>--%>
<%--                    <input type="number" class="lol" name="giaSP" value="" id="giaSP" step="10000" >--%>
<%--                </div>--%>
                <div class="row">
                    <p class="ko">Loại Sản phẩm</p>
                    <select class="lol" name="loai">
                        <option value="">Chọn loại sản phẩm</option>
                        <c:forEach var="item" items="${loai}">
                            <option value="${item}"
                                    <c:if test="${item == sp.loai}">selected</c:if>>
                                    ${item}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="row">
                    <p class="ko">Thương hiệu</p>
                    <select class="lol" name="thuongHieu" >
                        <option value="">Chọn thương hiệu</option>
                        <c:forEach var="th" items="${thuongHieu}">
                            <option value="${th.id_thuong_hieu}"
                                ${sp.thuongHieu.id_thuong_hieu == th.id_thuong_hieu ? 'selected' : ''}>
                                    ${th.ten_thuong_hieu}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="row">
                    <p class="ko">Mô tả</p>
                    <textarea name="moTa" id="moTa" cols="3" rows="5">${sp.moTa}</textarea>
                </div>
                <div class="row">
                    <button type="button" class="btn btn-primary" onclick="validateAndShowModal()">
                        Cập nhật sản phẩm
                    </button>
                    <a href="/san-pham/index" class="btn btn-secondary mt-3">Quay lại danh sách sản phẩm</a>
                </div>
            </div>
        </form>
    </div>
</div>
<script>
    const giaInput = document.querySelector('#giaSP');

    function validateNonNegativeAndMaxLength(input, maxLength) {
        input.addEventListener('input', function () {
            let value = this.value;

            value = value.replace(/\D/g, '');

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
    function validateAndShowModal() {
        const ten = document.getElementById("ten").value.trim();
        const mota = document.getElementById("moTa").value.trim();
        const loai = document.querySelector("select[name='loai']").value;
        const th = document.querySelector("select[name='thuongHieu']").value;
        const gia = document.getElementById("giaSP").value.trim();
        if (ten === "") {
            showToast("Tên sản phẩm không được để trống!", "error");
            return;
        }
        if (gia === "" || Number(gia) <= 9999) {
            showToast("Giá sản phẩm phải lớn hơn 10000!", "error");
            return;
        }
        if (mota === "") {
            showToast("Mô tả sản phẩm không được để trống!", "error");
            return;
        }
        if (mota.length > 255) {
            showToast("Mô tả sản phẩm không được vượt quá 255 ký tự!", "error");
            return;
        }
        if (loai === "") {
            showToast("Vui lòng chọn loại sản phẩm!", "error");
            return;
        }
        if (th === "") {
            showToast("Vui lòng chọn thương hiệu!", "error");
            return;
        }

        showConfirmModal();
    }
    function showConfirmModal() {
        document.getElementById("confirmModal").style.display = "block";
    }

    function closeModal() {
        document.getElementById("confirmModal").style.display = "none";
    }

    function confirmSubmit() {
        document.getElementById("updateForm").submit();
    }

    window.onclick = function(event) {
        const modal = document.getElementById("confirmModal");
        if (event.target == modal) {
            closeModal();
        }
    }

    document.getElementById("anhSPInput").addEventListener("change", function (event) {
        const file = event.target.files[0];
        const previewImg = document.getElementById("previewImg");

        if (!file) {
            previewImg.style.display = "none";
            return;
        }

        if (!file.type.match("image/jpeg") && !file.type.match("image/png")) {
            alert("Chỉ được chọn ảnh JPG hoặc PNG!");
            event.target.value = "";
            previewImg.style.display = "none";
            return;
        }

        const reader = new FileReader();
        reader.onload = function (e) {
            previewImg.src = e.target.result;
            previewImg.style.display = "block";
        };
        reader.readAsDataURL(file);
    });
</script>
<c:if test="${not empty successMsg}">
    <script>
        showToast("${successMsg}", "success");
    </script>
</c:if>

<c:if test="${not empty errorMsg}">
    <script>
        showToast("${errorMsg}", "error");
    </script>
</c:if>
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>