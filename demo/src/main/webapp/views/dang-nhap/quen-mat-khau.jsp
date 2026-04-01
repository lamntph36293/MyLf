<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE HTML>
<html lang="en">
<head>
    <title>Quên Mật Khẩu</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="css/style.css" type="text/css" media="all" />
    <link rel="stylesheet" href="css/font-awesome.css">
    <style>
        body {
            font-family: 'Open Sans', sans-serif;
            background-image: url("/images/Bia1.jpg");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
            margin: 0;
            padding: 0;
        }

        .center-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100%;
        }

        .sub-main-w3 {
            background: #fff;
            padding: 40px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            width: 350px;
            border-radius: 8px;
        }

        .wthree-pro h2 {
            text-align: center;
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 20px;
        }

        .pom-agile {
            position: relative;
            margin: 20px 5px 5px 5px;
        }

        .pom-agile input {
            width: 93%;
            padding: 12px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .icon1 {
            position: absolute;
            margin-top: -30px;
            margin-left: 10px;
        }

        .right-w3l input[type="submit"] {
            margin-top: 10px;
            width: 100%;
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

        .footer a {
            text-decoration: none;
            color: #007bff;
        }

        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
<div class="center-container">
    <div class="sub-main-w3">
        <div class="wthree-pro">
            <h2>Quên Mật Khẩu</h2>
        </div>

        <!-- THÀNH CÔNG -->
        <c:if test="${not empty message}">
            <div class="alert alert-success" style="color: green; text-align: center; margin-bottom: 20px; padding: 15px; background-color: #d4edda; border: 1px solid #c3e6cb; border-radius: 5px;">
                <i class="fa fa-check-circle"></i> ${message}
            </div>
        </c:if>

        <!-- LỖI -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger" style="color: red; text-align: center; margin-bottom: 20px; padding: 15px; background-color: #f8d7da; border: 1px solid #f5c6cb; border-radius: 5px;">
                <i class="fa fa-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/dang-nhap/quen-mat-khau" method="post">
            <div class="pom-agile">
                <input type="email" name="email" placeholder="Nhập E-mail của bạn" required>
                <span class="icon1"><i class="fa fa-envelope" aria-hidden="true"></i></span>
            </div>
            <div class="right-w3l">
                <input type="submit" value="Gửi Liên Kết Khôi Phục">
            </div>
        </form>
        <div class="footer">
            <a href="${pageContext.request.contextPath}/dang-nhap/login">Quay lại Đăng Nhập</a>
        </div>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        var successAlert = document.querySelector('.alert-success');
        var errorAlert = document.querySelector('.alert-danger');

        // Kiểm tra chiều cao thực tế của thông báo
        function hasRealContent(alert) {
            if (!alert) return false;
            var height = alert.offsetHeight;
            var text = alert.textContent || alert.innerText;
            return height > 10 && text.trim().length > 10; // Chiều cao > 10px và text > 10 ký tự
        }

        var shouldHide = hasRealContent(successAlert) || hasRealContent(errorAlert);

        if (shouldHide) {
            setTimeout(function() {
                if (successAlert) successAlert.style.display = 'none';
                if (errorAlert) errorAlert.style.display = 'none';
            }, 2000);
        } else {
            // Ẩn luôn nếu không có nội dung thực
            if (successAlert) successAlert.style.display = 'none';
            if (errorAlert) errorAlert.style.display = 'none';
        }
    });
</script>
</body>
</html>