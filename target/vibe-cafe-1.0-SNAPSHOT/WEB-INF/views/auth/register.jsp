<%-- 
    Document   : register
    Created on : Dec 4, 2026, 12:32:55 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng Ký Tài Khoản - Vibe Cafe</title>
        <link rel="stylesheet" href="${ctx}/assets/css/auth.css">
        <style>
            * {
                box-sizing: border-box;
            }
            body {
                margin: 0;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 24px;
                font-family: "Segoe UI", Roboto, Arial, sans-serif;
                background: radial-gradient(circle at top left, #5d3d28 0%, #2b1a12 65%, #1c100a 100%);
                color: #2c1e16;
            }
            .auth-shell {
                width: 100%;
                max-width: 900px;
                display: grid;
                grid-template-columns: 0.88fr 1.12fr;
                background: #ffffff;
                border-radius: 18px;
                overflow: hidden;
                box-shadow: 0 24px 60px rgba(0, 0, 0, 0.35);
            }
            .auth-brand-panel {
                background: linear-gradient(160deg, #6f4e37 0%, #3e2723 100%);
                color: #fff8f2;
                padding: 36px 30px;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
            }
            .auth-badge {
                display: inline-block;
                width: fit-content;
                padding: 5px 12px;
                border-radius: 999px;
                background: rgba(255, 248, 242, 0.16);
                font-size: 11.5px;
                font-weight: 700;
                letter-spacing: 0.8px;
                text-transform: uppercase;
            }
            .auth-brand-panel h1 {
                margin: 18px 0 10px;
                font-size: 27px;
                color: #ffffff;
            }
            .auth-brand-panel p {
                margin: 0;
                font-size: 13.5px;
                line-height: 1.65;
                color: #f3e5dc;
            }
            .auth-brand-points {
                margin-top: 24px;
                padding-top: 18px;
                border-top: 1px solid rgba(255, 248, 242, 0.18);
                font-size: 12.5px;
                line-height: 1.8;
                color: #ffe8d6;
            }
            .auth-form-panel {
                padding: 34px 34px;
                background: #ffffff;
            }
            .auth-form-panel h2 {
                margin: 0 0 6px;
                font-size: 22px;
                color: #3e2723;
            }
            .auth-subtitle {
                margin: 0 0 18px;
                font-size: 13px;
                color: #7c685c;
            }
            .form-grid-2 {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 12px;
            }
            .form-group {
                margin-bottom: 14px;
            }
            .form-group label {
                display: block;
                margin-bottom: 6px;
                font-size: 13px;
                font-weight: 600;
                color: #3e2723;
            }
            .form-group input {
                width: 100%;
                height: 42px;
                padding: 0 13px;
                border: 1.5px solid #dfd3ca;
                border-radius: 9px;
                font-size: 13.5px;
                color: #2c1e16;
                background: #fcfaf8;
                transition: border-color 0.15s ease, box-shadow 0.15s ease, background 0.15s ease;
            }
            .form-group input:focus {
                outline: none;
                border-color: #6f4e37;
                background: #ffffff;
                box-shadow: 0 0 0 3px rgba(111, 78, 55, 0.14);
            }
            .auth-password-box {
                position: relative;
                display: flex;
                align-items: center;
                width: 100%;
            }
            .auth-password-box input {
                padding-right: 58px;
            }
            .auth-toggle-pw {
                position: absolute;
                right: 8px;
                height: 28px;
                padding: 0 9px;
                border: none;
                border-radius: 6px;
                background: #f3ebe4;
                color: #5d4037;
                font-size: 12px;
                font-weight: 700;
                cursor: pointer;
                transition: background 0.15s ease, color 0.15s ease;
            }
            .auth-toggle-pw:hover {
                background: #e4d5c9;
                color: #3e2723;
            }
            .btn-submit {
                width: 100%;
                height: 44px;
                margin-top: 4px;
                border: none;
                border-radius: 10px;
                background: linear-gradient(135deg, #6f4e37 0%, #4e342e 100%);
                color: #ffffff;
                font-size: 14px;
                font-weight: 700;
                cursor: pointer;
                box-shadow: 0 8px 18px rgba(62, 39, 35, 0.22);
                transition: transform 0.12s ease, filter 0.15s ease;
            }
            .btn-submit:hover {
                filter: brightness(1.06);
                transform: translateY(-1px);
            }
            .auth-footer-text {
                text-align: center;
                font-size: 13px;
                color: #6d5d53;
                margin: 16px 0 0;
            }
            .auth-footer-text a {
                color: #6f4e37;
                font-weight: 700;
                text-decoration: none;
            }
            .auth-footer-text a:hover {
                text-decoration: underline;
            }
            .error-msg {
                background: #fdecea;
                color: #b71c1c;
                border: 1px solid #f5c6cb;
                padding: 10px 12px;
                border-radius: 8px;
                font-size: 13px;
                margin-bottom: 14px;
            }
            @media (max-width: 780px) {
                .auth-shell {
                    grid-template-columns: 1fr;
                    max-width: 450px;
                }
                .form-grid-2 {
                    grid-template-columns: 1fr;
                    gap: 0;
                }
                .auth-brand-panel {
                    padding: 24px;
                }
                .auth-form-panel {
                    padding: 26px 22px;
                }
            }
        </style>
    </head>
    <body>
        <div class="auth-shell">
            <div class="auth-brand-panel">
                <div>
                    <span class="auth-badge">Vibe Cafe</span>
                    <h1>Tạo tài khoản mới</h1>
                    <p>Tham gia Vibe Cafe để đặt cà phê, dụng cụ pha chế và nhận ưu đãi thành viên dễ dàng.</p>
                </div>
                <div class="auth-brand-points">
                    • Đăng ký nhanh chóng chỉ trong vài giây<br>
                    • Quản lý lịch sử đơn hàng thuận tiện
                </div>
            </div>

            <div class="auth-form-panel">
                <h2>Đăng Ký Tài Khoản</h2>
                <p class="auth-subtitle">Điền đầy đủ thông tin bên dưới để tạo tài khoản</p>

                <c:if test="${not empty error}">
                    <div class="error-msg"><c:out value="${error}"/></div>
                </c:if>

                <form action="${ctx}/register" method="post">
                    <div class="form-group">
                        <label for="fullName">Họ và tên</label>
                        <input type="text" id="fullName" name="fullName" required placeholder="Nguyễn Văn A"
                               value="<c:out value='${param.fullName}'/>">
                    </div>

                    <div class="form-grid-2">
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" required placeholder="name@example.com"
                                   value="<c:out value='${param.email}'/>">
                        </div>

                        <div class="form-group">
                            <label for="phone">Số điện thoại</label>
                            <input type="text" id="phone" name="phone" placeholder="0912345678"
                                   value="<c:out value='${param.phone}'/>">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="password">Mật khẩu</label>
                        <div class="auth-password-box">
                            <input type="password" id="password" name="password" required minlength="6"
                                   placeholder="Tối thiểu 6 ký tự">
                            <button type="button" class="auth-toggle-pw" onclick="toggleAuthPassword('password', this)">Hiện</button>
                        </div>
                    </div>

                    <button type="submit" class="btn-submit">Tạo Tài Khoản</button>
                </form>

                <p class="auth-footer-text">
                    Đã có tài khoản? <a href="${ctx}/login">Đăng nhập</a>
                </p>
            </div>
        </div>

        <script>
            function toggleAuthPassword(inputId, btn) {
                const input = document.getElementById(inputId);
                if (!input)
                    return;
                if (input.type === 'password') {
                    input.type = 'text';
                    btn.textContent = 'Ẩn';
                } else {
                    input.type = 'password';
                    btn.textContent = 'Hiện';
                }
            }
        </script>
    </body>
</html>