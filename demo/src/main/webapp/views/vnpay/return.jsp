<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả thanh toán VNPay</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 40px;
            max-width: 600px;
            width: 100%;
            text-align: center;
        }

        .icon {
            font-size: 80px;
            margin-bottom: 20px;
        }

        .success .icon {
            color: #4CAF50;
        }

        .error .icon {
            color: #f44336;
        }

        h1 {
            color: #333;
            margin-bottom: 20px;
            font-size: 28px;
        }

        .message {
            font-size: 18px;
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .success .message {
            color: #4CAF50;
        }

        .error .message {
            color: #f44336;
        }

        .info-box {
            background: #f5f5f5;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
            text-align: left;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #ddd;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: bold;
            color: #333;
        }

        .info-value {
            color: #666;
        }

        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 20px;
            transition: background 0.3s;
        }

        .btn:hover {
            background: #5568d3;
        }

        .btn-secondary {
            background: #6c757d;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }
    </style>
</head>
<body>
<div class="container ${success ? 'success' : 'error'}">
    <div class="icon">
        ${success ? '✓' : '✗'}
    </div>
    <h1>${message}</h1>

    <c:if test="${vnp_TxnRef != null}">
        <div class="info-box">
            <div class="info-item">
                <span class="info-label">Mã giao dịch:</span>
                <span class="info-value">${vnp_TxnRef}</span>
            </div>
            <c:if test="${vnp_Amount != null}">
                <div class="info-item">
                    <span class="info-label">Số tiền:</span>
                    <span class="info-value">${vnp_Amount} VNĐ</span>
                </div>
            </c:if>
            <c:if test="${vnp_ResponseCode != null}">
                <div class="info-item">
                    <span class="info-label">Mã phản hồi:</span>
                    <span class="info-value">${vnp_ResponseCode}</span>
                </div>
            </c:if>
        </div>
    </c:if>

    <div style="margin-top: 30px;">
        <a href="/trang-chu/trang-chu" class="btn">Về trang chủ</a>
        <c:if test="${success}">
            <a href="/trang-chu/hoa-don-khach-hang" class="btn btn-secondary">Xem đơn hàng</a>
        </c:if>
    </div>
</div>
</body>
</html>