<%-- 
    Document   : 500
    Created on : Dec 17, 2026, 6:09:25 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Lỗi Hệ Thống | Vibe Cafe</title>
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
            max-width: 540px;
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
            background: #fdecea;
            color: #b71c1c;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.06em;
            margin-bottom: 14px;
        }
        .error-code {
            font-size: 64px;
            font-weight: 800;
            line-height: 1;
            color: #b71c1c;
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
    <div class="error-badge">SYSTEM ERROR</div>
    <div class="error-code">500</div>
    <h1>Đã xảy ra lỗi hệ thống</h1>
    <p>
        Máy chủ gặp sự cố khi xử lý yêu cầu của bạn. Vui lòng thử tải lại trang hoặc quay về trang chủ sau ít phút.
    </p>
    <div class="error-actions">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/home">Về trang chủ</a>
        <button type="button" class="btn btn-secondary" onclick="location.reload()">Thử lại</button>
    </div>
</div>
</body>
</html>
