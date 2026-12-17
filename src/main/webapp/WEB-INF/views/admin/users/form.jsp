<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:02:13 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${pageTitle}</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-modules.css">
        <style>
            .pw-wrap {
                position: relative;
                display: flex;
                align-items: center;
                width: 100%;
            }

            .pw-wrap input {
                width: 100%;
                padding-right: 46px;
                box-sizing: border-box;
            }

            .pw-toggle-btn {
                position: absolute;
                right: 8px;
                background: transparent;
                border: none;
                color: #5d4037;
                font-size: 12px;
                font-weight: 600;
                cursor: pointer;
                padding: 4px 6px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />

            <div class="toolbar">
                <h2 style="margin:0;">Sửa Tài Khoản #${editUser.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/users">
                    <input type="hidden" name="id" value="${editUser.id}">
                    <div class="form-grid">
                        <input type="text" name="fullName" value="<c:out value='${editUser.fullName}'/>" placeholder="Họ và tên" required>
                        <input type="email" name="email" value="<c:out value='${editUser.email}'/>" placeholder="Email" required>
                        <input type="text" name="phone" value="<c:out value='${editUser.phone}'/>" placeholder="Số điện thoại">
                        <div class="pw-wrap">
                            <input type="password" id="editUserPass" name="password" placeholder="Mật khẩu mới (để trống nếu giữ cũ)">
                            <button type="button" class="pw-toggle-btn" onclick="togglePw('editUserPass', this)">Hiện</button>
                        </div>
                        <select name="roleName">
                            <option value="CUSTOMER" ${editUser.roleName == 'CUSTOMER' ? 'selected' : ''}>CUSTOMER</option>
                            <option value="STAFF" ${editUser.roleName == 'STAFF' ? 'selected' : ''}>STAFF</option>
                            <option value="ADMIN" ${editUser.roleName == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                        </select>
                    </div>
                    <br>
                    <button type="submit" class="btn btn-success">Cập Nhật Tài Khoản</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script>
            function togglePw(inputId, btn) {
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