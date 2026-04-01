<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Tạo & Kiểm tra QR</title>
    <script src="https://unpkg.com/html5-qrcode" type="text/javascript"></script>
</head>
<body>

<h2>Nhập nội dung để tạo QR</h2>

<form action="/generate-qr" method="post">
    <input type="text" name="inputText" value="${content}" placeholder="Nhập nội dung..." required>
    <button type="submit">Tạo QR</button>
</form>

<br>

<c:if test="${not empty qrBase64}">
    <h3>QR đã tạo:</h3>
    <img src="data:image/png;base64,${qrBase64}" width="200" style="border:1px solid #ccc;">
</c:if>

<c:if test="${not empty error}">
    <p style="color:red">${error}</p>
</c:if>

<hr>

<h2>Quét QR bằng Camera</h2>
<div id="qr-reader" style="width:350px"></div>

<script>
    function onScanSuccess(decodedText, decodedResult) {
        console.log("QR đọc được:", decodedText);

        // Gửi lên backend check-qr
        fetch("/check-qr", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "qrCode=" + decodedText
        })
            .then(res => res.text())
            .then(data => {
                console.log("Kết quả từ server:", data);
                alert(data);
            });
    }

    function onScanError(errorMessage) {
        // lỗi quét có thể bỏ qua
    }

    let html5QrcodeScanner = new Html5QrcodeScanner(
        "qr-reader",
        { fps: 10, qrbox: 250 },
        false
    );
    html5QrcodeScanner.render(onScanSuccess, onScanError);
</script>

<hr>

<h2>Khung Chat kiểm tra QR thủ công</h2>
<input type="text" id="chatInput" placeholder="Nhập QR để kiểm tra...">
<button onclick="checkQR()">Gửi</button>

<script>
    function checkQR() {
        let qr = document.getElementById("chatInput").value;

        fetch("/check-qr", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "qrCode=" + qr
        })
            .then(res => res.text())
            .then(data => console.log("Kết quả:", data));
    }
</script>

</body>
</html>
