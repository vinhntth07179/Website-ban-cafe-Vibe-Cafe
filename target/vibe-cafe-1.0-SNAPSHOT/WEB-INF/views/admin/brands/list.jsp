<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:09:17 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/brands">
                    <input type="text" name="q" value="${param.q}" placeholder="Tìm thương hiệu...">
                    <select name="status">
                        <option value="all">Tất cả trạng thái</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Hoạt động</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Ngừng hoạt động</option>
                    </select>
                    <button type="submit" class="btn btn-primary">Tìm / Lọc</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Thương Hiệu Mới</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/brands">
                    <div class="form-grid">
                        <input type="text" name="name" placeholder="Tên thương hiệu" required>
                        <input type="text" name="slug" placeholder="Slug">
                        <input type="text" name="logo" placeholder="URL Logo thương hiệu">
                        <select name="status">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <input type="text" name="description" placeholder="Mô tả thương hiệu">
                    <br><br>
                    <button type="submit" class="btn btn-success">Thêm Thương Hiệu</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr><th>ID</th><th>Thương hiệu</th><th>Slug</th><th>Logo</th><th>Trạng thái</th><th>Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="b" items="${brands}">
                        <tr>
                            <td>${b.id}</td>
                            <td><strong>${b.name}</strong></td>
                            <td>${b.slug}</td>
                            <td>${b.logo}</td>
                            <td><span class="badge ${b.status == 'active' ? 'badge-active' : 'badge-inactive'}">${b.status}</span></td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/brands?action=edit&id=${b.id}"
                                        data-name="<c:out value='${b.name}'/>"
                                        data-slug="<c:out value='${b.slug}'/>"
                                        data-logo="<c:out value='${b.logo}'/>"
                                        data-status="${b.status}"
                                        data-desc="<c:out value='${b.description}'/>"
                                        onclick="editBrand(this)">Sửa</button>
                                <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/admin/brands?action=delete&id=${b.id}">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function editBrand(btn) {
                document.getElementById('brandId').value = btn.dataset.id;
                document.getElementById('brandName').value = btn.dataset.name;
                document.getElementById('brandSlug').value = btn.dataset.slug;
                document.getElementById('brandLogo').value = btn.dataset.logo;
                document.getElementById('brandStatus').value = btn.dataset.status;
                document.getElementById('brandDesc').value = btn.dataset.desc;
                document.getElementById('brandName').scrollIntoView({behavior: 'smooth'});
            }
        </script>
    </body>
</html>