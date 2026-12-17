<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:21:11 PM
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

            .user-actions-cell {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                white-space: nowrap;
            }

            .user-actions-cell form {
                margin: 0;
                display: inline-block;
            }

            .change-pw-box {
                margin-top: 16px;
                padding: 16px;
                background: #fffdfb;
                border: 1px solid #e0d4cb;
                border-radius: 8px;
            }

            .alert-banner {
                padding: 10px 14px;
                border-radius: 6px;
                margin-bottom: 14px;
                font-size: 13px;
                background: #f5efe9;
                color: #3e2723;
                border: 1px solid #d7ccc8;
            }

            .user-table-card {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 14px 16px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                overflow-x: auto;
            }

            .user-data-table {
                width: 100%;
                border-collapse: collapse;
                min-width: 860px;
            }

            .user-data-table th,
            .user-data-table td {
                padding: 11px 12px;
                vertical-align: middle;
                border-bottom: 1px solid #efe7e1;
                font-size: 13px;
            }

            .user-data-table th {
                font-weight: 700;
                white-space: nowrap;
                text-align: left;
            }

            .col-user-id {
                width: 68px;
                text-align: center !important;
                font-weight: 600;
                color: #5d4037;
            }

            .col-user-role {
                width: 115px;
                white-space: nowrap;
            }

            .col-user-status {
                width: 105px;
                text-align: center !important;
                white-space: nowrap;
            }

            .col-user-actions {
                width: 225px;
                text-align: center !important;
                white-space: nowrap;
            }

            .user-action-btns {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                white-space: nowrap;
            }

            .user-action-btns .btn,
            .user-action-btns form {
                margin: 0;
                display: inline-flex;
                align-items: center;
            }

            .user-empty-text {
                color: #9e9e9e;
                font-style: italic;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/admin-alert.jsp" />

            <div class="toolbar">
                <form method="get" action="${pageContext.request.contextPath}/admin/users">
                    <input type="text" name="q" value="<c:out value='${param.q}'/>" placeholder="Tên, email, SĐT...">
                    <select name="roleName">
                        <option value="all" ${empty param.roleName or param.roleName == 'all' ? 'selected' : ''}>Tất cả vai trò</option>
                        <option value="CUSTOMER" ${param.roleName == 'CUSTOMER' ? 'selected' : ''}>CUSTOMER</option>
                        <option value="STAFF" ${param.roleName == 'STAFF' ? 'selected' : ''}>STAFF</option>
                        <option value="ADMIN" ${param.roleName == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                    </select>
                    <select name="status">
                        <option value="all" ${empty param.status or param.status == 'all' ? 'selected' : ''}>Tất cả trạng thái</option>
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
                        <div class="pw-wrap">
                            <input type="password" id="newAccountPass" name="password" placeholder="Mật khẩu" required>
                            <button type="button" class="pw-toggle-btn" onclick="togglePw('newAccountPass', this)">Hiện</button>
                        </div>
                        <select name="roleName">
                            <option value="CUSTOMER">CUSTOMER</option>
                            <option value="STAFF">STAFF</option>
                            <option value="ADMIN">ADMIN</option>
                        </select>
                    </div>
                    <br>
                    <button type="submit" class="btn btn-success">Tạo Tài Khoản</button>
                </form>

                <div id="changePasswordBox" class="change-pw-box" style="display:none;">
                    <h4 id="changePasswordTitle" style="margin:0 0 10px 0;">Đổi Mật Khẩu Tài Khoản</h4>
                    <form method="post" action="${pageContext.request.contextPath}/admin/users"
                          style="display:flex; flex-wrap:wrap; gap:10px; align-items:center;">
                        <input type="hidden" name="action" value="changePassword">
                        <input type="hidden" id="changePwUserId" name="id" value="">
                        <div class="pw-wrap" style="max-width:260px;">
                            <input type="password" id="changePwInput" name="newPassword"
                                   placeholder="Mật khẩu mới (tối thiểu 6 ký tự)" minlength="6" required>
                            <button type="button" class="pw-toggle-btn" onclick="togglePw('changePwInput', this)">Hiện</button>
                        </div>
                        <button type="submit" class="btn btn-primary btn-sm">Lưu Mật Khẩu Mới</button>
                        <button type="button" class="btn btn-warning btn-sm" onclick="closeChangePwBox()">Hủy</button>
                    </form>
                </div>
            </div>

            <div class="user-table-card">
                <table class="data-table user-data-table">
                    <thead>
                        <tr>
                            <th class="col-user-id">ID</th>
                            <th>Họ tên</th>
                            <th>Email</th>
                            <th>SĐT</th>
                            <th class="col-user-role">Vai trò</th>
                            <th class="col-user-status">Trạng thái</th>
                            <th class="col-user-actions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty users}">
                                <c:forEach var="u" items="${users}">
                                    <tr>
                                        <td class="col-user-id">${u.id}</td>
                                        <td><strong><c:out value="${u.fullName}"/></strong></td>
                                        <td><c:out value="${u.email}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty u.phone}">
                                                    <c:out value="${u.phone}"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="user-empty-text">Chưa cập nhật</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="col-user-role"><c:out value="${u.roleName}"/></td>
                                        <td class="col-user-status">
                                            <span class="badge ${u.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                                ${u.status}
                                            </span>
                                        </td>
                                        <td class="col-user-actions">
                                            <div class="user-action-btns">
                                                <a class="btn btn-warning btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/users?action=edit&id=${u.id}">Sửa</a>
                                                <button type="button" class="btn btn-primary btn-sm"
                                                        onclick="openChangePwBox('${u.id}', '<c:out value="${u.fullName}"/>')">Đổi MK</button>
                                                <a class="btn btn-warning btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/users?action=toggleStatus&id=${u.id}&status=${u.status}">
                                                    ${u.status == 'active' ? 'Khóa' : 'Mở khóa'}
                                                </a>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                                      onsubmit="return confirm('Xóa tài khoản #${u.id} (<c:out value="${u.fullName}"/>)?');">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="id" value="${u.id}">
                                                    <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#8d6e63; padding:20px;">
                                        Không có tài khoản nào phù hợp với bộ lọc.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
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

            function openChangePwBox(userId, fullName) {
                const box = document.getElementById('changePasswordBox');
                const idField = document.getElementById('changePwUserId');
                const title = document.getElementById('changePasswordTitle');
                const pwInput = document.getElementById('changePwInput');
                if (!box || !idField)
                    return;

                idField.value = userId;
                if (title) {
                    title.textContent = 'Đổi Mật Khẩu Tài Khoản #' + userId + (fullName ? ' - ' + fullName : '');
                }
                if (pwInput) {
                    pwInput.type = 'password';
                    pwInput.value = '';
                    pwInput.focus();
                }
                const toggleBtn = box.querySelector('.pw-toggle-btn');
                if (toggleBtn)
                    toggleBtn.textContent = 'Hiện';

                box.style.display = 'block';
                box.scrollIntoView({behavior: 'smooth', block: 'nearest'});
            }

            function closeChangePwBox() {
                const box = document.getElementById('changePasswordBox');
                if (box)
                    box.style.display = 'none';
            }
        </script>
    </body>
</html>