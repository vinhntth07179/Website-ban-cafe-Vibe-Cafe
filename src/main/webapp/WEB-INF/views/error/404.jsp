<%-- 
    Document   : 404
    Created on : Dec 17, 2026, 6:08:37 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Không Tìm Thấy Trang | Vibe Cafe</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            background: #f7f3ef;
            color: #3e2723;
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
        }
        .error-card {
            width: 100%;
            max-width: 520px;
            background: #ffffff;
            border: 1px solid #e6dad0;
            border-radius: 14px;
            padding: 36px 32px;
            text-align: center;
            box-shadow: 0 10px 28px rgba(62, 39, 35, 0.08);
        }
        .error-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 999px;
            background: #f3e8df;
            color: #6f4e37;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.06em;
            margin-bottom: 14px;
        }
        .error-code {
            font-size: 64px;
            font-weight: 800;
            line-height: 1;
            color: #5d4037;
            margin-bottom: 12px;
        }
        h1 {
            font-size: 22px;
            margin-bottom: 10px;
            color: #2c1810;
        }
        p {
            font-size: 14.5px;
            line-height: 1.6;
            color: #6d4c41;
            margin-bottom: 24px;
        }
        .error-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: center;
        }
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 18px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            border: 1px solid transparent;
            transition: all 0.2s ease;
        }
        .btn-primary {
            background: #6f4e37;
            color: #ffffff;
        }
        .btn-primary:hover {
            background: #543926;
        }
        .btn-secondary {
            background: #faf6f2;
            color: #4e342e;
            border-color: #d7ccc8;
        }
        .btn-secondary:hover {
            background: #efe6de;
        }
    </style>
</head>
<body>
<div class="error-card">
    <div class="error-badge">VIBE CAFE</div>
    <div class="error-code">404</div>
    <h1>Không tìm thấy trang bạn yêu cầu</h1>
    <p>
        Đường dẫn có thể đã bị thay đổi, không còn tồn tại hoặc bạn đã nhập sai địa chỉ.
        Hãy quay lại trang chủ hoặc trở về trang trước đó.
    </p>
    <div class="error-actions">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/home">Về trang chủ</a>
        <button type="button" class="btn btn-secondary" onclick="history.back()">Quay lại</button>
    </div>
</div>
</body>
</html>
