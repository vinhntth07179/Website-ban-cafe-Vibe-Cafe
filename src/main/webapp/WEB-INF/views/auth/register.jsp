<%-- 
    Document   : register
    Created on : Dec 4, 2026, 12:32:55 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đăng Ký Tài Khoản - Vibe Cafe</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/auth.css">
    </head>
    <body>
        <div class="auth-container">
            <h2>ĐĂNG KÝ VIBE CAFE</h2>

            <c:if test="${not empty error}">
                <div class="error-msg">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="post">
                <div class="form-group">
                    <label for="fullName">Họ và tên</label>
                    <input type="text" id="fullName" name="fullName" required placeholder="Nguyễn Văn A">
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required placeholder="name@example.com">
                </div>
                <div class="form-group">
                    <label for="phone">Số điện thoại</label>
                    <input type="text" id="phone" name="phone" placeholder="0912345678">
                </div>
                <div class="form-group">
                    <label for="password">Mật khẩu</label>
                    <input type="password" id="password" name="password" required minlength="6">
                </div>
                <button type="submit" class="btn-submit">Tạo Tài Khoản</button>
            </form>

            <p style="text-align: center; font-size: 13px; margin-top: 15px;">
                Đã có tài khoản? <a href="${pageContext.request.contextPath}/login" style="color: #6F4E37;">Đăng nhập</a>
            </p>
        </div>
    </body>
</html>