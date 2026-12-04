<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:07:11 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/categories">
                    <input type="text" name="q" value="${param.q}" placeholder="Tìm tên danh mục...">
                    <select name="status">
                        <option value="all" ${param.status == 'all' ? 'selected' : ''}>Tất cả trạng thái</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Hoạt động</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Ngừng hoạt động</option>
                    </select>
                    <button type="submit" class="btn btn-primary">Lọc</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm / Cập Nhật Danh Mục</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/categories">
                    <input type="hidden" name="id" id="catId">
                    <div class="form-grid">
                        <input type="text" name="name" id="catName" placeholder="Tên danh mục (VD: Cà phê rang xay)" required>
                        <input type="text" name="slug" id="catSlug" placeholder="Slug (VD: ca-phe-rang-xay)">
                        <input type="text" name="image" id="catImage" placeholder="URL hình ảnh">
                        <select name="status" id="catStatus">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <textarea name="description" id="catDesc" rows="2" placeholder="Mô tả danh mục..."></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Lưu Danh Mục</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th><th>Tên danh mục</th><th>Slug</th><th>Hình ảnh</th><th>Trạng thái</th><th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="c" items="${categories}">
                        <tr>
                            <td>${c.id}</td>
                            <td><strong>${c.name}</strong></td>
                            <td>${c.slug}</td>
                            <td>${c.image}</td>
                            <td><span class="badge ${c.status == 'active' ? 'badge-active' : 'badge-inactive'}">${c.status}</span></td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/categories?action=edit&id=${c.id}"
                                        data-name="<c:out value='${c.name}'/>"
                                        data-slug="<c:out value='${c.slug}'/>"
                                        data-image="<c:out value='${c.image}'/>"
                                        data-status="${c.status}"
                                        data-desc="<c:out value='${c.description}'/>"
                                        onclick="editCategory(this)">Sửa</button>
                                <a class="btn btn-danger btn-sm"
                                   href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${c.id}"
                                   onclick="return confirm('Xóa danh mục này?')">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function editCategory(btn) {
                document.getElementById('catId').value = btn.dataset.id;
                document.getElementById('catName').value = btn.dataset.name;
                document.getElementById('catSlug').value = btn.dataset.slug;
                document.getElementById('catImage').value = btn.dataset.image;
                document.getElementById('catStatus').value = btn.dataset.status;
                document.getElementById('catDesc').value = btn.dataset.desc;
                document.getElementById('catName').scrollIntoView({behavior: 'smooth'});
            }
        </script>
    </body>
</html>