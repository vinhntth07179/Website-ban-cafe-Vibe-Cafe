<%-- 
    Document   : forgot-password
    Created on : Dec 4, 2026, 12:33:30 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Quên Mật Khẩu - Vibe Cafe</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/auth.css">
    </head>
    <body>
        <div class="auth-container">
            <h2>QUÊN MẬT KHẨU</h2>

            <c:if test="${not empty error}">
                <div class="error-msg">${error}</div>
            </c:if>
            <c:if test="${not empty message}">
                <div style="color: #2E7D32; background: #E8F5E9; padding: 10px; border-radius: 6px; font-size: 13px; margin-bottom: 15px;">
                    ${message}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                <div class="form-group">
                    <label for="email">Nhập email đã đăng ký</label>
                    <input type="email" id="email" name="email" required placeholder="name@example.com">
                </div>
                <div class="form-group">
                    <label for="newPassword">Mật khẩu mới</label>
                    <input type="password" id="newPassword" name="newPassword" required minlength="6">
                </div>
                <button type="submit" class="btn-submit">Cập Nhật Mật Khẩu</button>
            </form>

            <p style="text-align: center; font-size: 13px; margin-top: 15px;">
                <a href="${pageContext.request.contextPath}/login" style="color: #6F4E37;">Quay lại đăng nhập</a>
            </p>
        </div>
    </body>
</html>