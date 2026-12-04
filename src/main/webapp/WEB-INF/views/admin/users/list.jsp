<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:21:11 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/users">
                    <input type="text" name="q" value="${param.q}" placeholder="Tên, email, SĐT...">
                    <select name="roleId">
                        <option value="all">Tất cả vai trò</option>
                        <option value="1" ${param.roleId == '1' ? 'selected' : ''}>ADMIN</option>
                        <option value="2" ${param.roleId == '2' ? 'selected' : ''}>CUSTOMER</option>
                    </select>
                    <select name="status">
                        <option value="all">Tất cả trạng thái</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>active</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>inactive</option>
                    </select>
                    <button type="submit" class="btn btn-primary">Lọc</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Tài Khoản Mới</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/users">
                    <div class="form-grid">
                        <input type="text" name="fullName" placeholder="Họ và tên" required>
                        <input type="email" name="email" placeholder="Email" required>
                        <input type="text" name="phone" placeholder="Số điện thoại">
                        <input type="password" name="password" placeholder="Mật khẩu" required>
                        <select name="roleId">
                            <option value="2">CUSTOMER</option>
                            <option value="1">ADMIN</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Tạo Tài Khoản</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr><th>ID</th><th>Họ tên</th><th>Email</th><th>SĐT</th><th>Vai trò</th><th>Trạng thái</th><th>Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.id}</td>
                            <td><strong>${u.fullName}</strong></td>
                            <td>${u.email}</td>
                            <td>${u.phone}</td>
                            <td>${u.roleName}</td>
                            <td><span class="badge ${u.status == 'active' ? 'badge-active' : 'badge-inactive'}">${u.status}</span></td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/users?action=edit&id=${u.id}"
                                        data-name="<c:out value='${u.fullName}'/>"
                                        data-email="<c:out value='${u.email}'/>"
                                        data-phone="<c:out value='${u.phone}'/>"
                                        data-role="${u.roleId}"
                                        onclick="editUser(this)">Sửa</button>
                                <a class="btn btn-warning btn-sm"
                                   href="${pageContext.request.contextPath}/admin/users?action=toggleStatus&id=${u.id}&status=${u.status}">
                                    ${u.status == 'active' ? 'Khóa' : 'Mở khóa'}
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
    <script>
        function editUser(btn) {
            document.getElementById('userId').value = btn.dataset.id;
            document.getElementById('userName').value = btn.dataset.name;
            document.getElementById('userEmail').value = btn.dataset.email;
            document.getElementById('userPhone').value = btn.dataset.phone;
            document.getElementById('userRole').value = btn.dataset.role;
            const passInput = document.getElementById('userPass');
            if (passInput) {
                passInput.value = '';
                passInput.placeholder = 'Để trống nếu giữ mật khẩu cũ';
            }
            document.getElementById('userName').scrollIntoView({behavior: 'smooth'});
        }
    </script>
</html>