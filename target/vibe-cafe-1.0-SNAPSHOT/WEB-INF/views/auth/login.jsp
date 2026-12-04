<%-- 
    Document   : login
    Created on : Dec 4, 2026, 11:13:24 AM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Đăng Nhập - Vibe Cafe</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/auth.css">
    </head>
    <body>
        <div class="auth-container">
            <h2>VIBE CAFE</h2>
            <c:if test="${not empty error}">
                <div class="error-msg">${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" required placeholder="admin@vibecafe.com">
                </div>
                <div class="form-group">
                    <label>Mật Khẩu</label>
                    <input type="password" name="password" required>
                </div>
                <button type="submit" class="btn-submit">Đăng Nhập</button>
            </form>
            <p style="text-align: center; font-size: 13px; margin-top: 15px;">
                Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register" style="color: #6F4E37;">Đăng ký</a>
            </p>
        </div>
    </body>
</html>