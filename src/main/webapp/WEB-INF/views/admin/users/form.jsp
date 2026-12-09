<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:02:13 PM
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
                        <input type="password" name="password" placeholder="Mật khẩu mới (để trống nếu giữ cũ)">
                        <select name="roleName">
                            <option value="CUSTOMER" ${user.roleName == 'CUSTOMER' ? 'selected' : ''}>CUSTOMER</option>
                            <option value="STAFF" ${user.roleName == 'STAFF' ? 'selected' : ''}>STAFF</option>
                            <option value="ADMIN" ${user.roleName == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Cập Nhật Tài Khoản</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>