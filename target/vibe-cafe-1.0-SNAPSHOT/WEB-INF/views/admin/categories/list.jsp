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
                <form method="post" action="${pageContext.request.contextPath}/admin/categories" enctype="multipart/form-data">
                    <div class="form-grid" style="grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px; align-items: center;">
                        <input type="text" name="name" placeholder="Tên danh mục (VD: Cà phê rang xay)" required>
                        <input type="text" name="slug" placeholder="Slug (VD: ca-phe-rang-xay)">

                        <div style="display:flex; align-items:center; gap:8px;">
                            <input type="file" id="addCatImageFile" name="imageFile" accept="image/*" onchange="previewCatImg(this, 'addCatPreview')">
                            <img id="addCatPreview" src="" alt="Preview"
                                 style="display:none; width:40px; height:40px; object-fit:cover; border-radius:6px; border:1px solid #d7ccc8;">
                        </div>

                        <select name="status">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <br>
                    <textarea name="description" rows="3" placeholder="Mô tả danh mục..."></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Lưu Danh Mục</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Tên danh mục</th>
                        <th>Slug</th>
                        <th>Mô tả</th>
                        <th>Hình ảnh</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="c" items="${categories}">
                        <tr>
                            <td>${c.id}</td>
                            <td><strong><c:out value="${c.name}"/></strong></td>
                            <td><c:out value="${c.slug}"/></td>
                            <td style="max-width: 260px; color: #5d4037;">
                                <c:choose>
                                    <c:when test="${not empty c.description}">
                                        <c:out value="${c.description}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #9e9e9e; font-style: italic;">Chưa có mô tả</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty c.image}">
                                        <c:set var="imgSrc" value="${c.image}" />
                                        <c:if test="${not imgSrc.startsWith('http')}">
                                            <c:set var="imgSrc" value="${pageContext.request.contextPath}${c.image}" />
                                        </c:if>
                                        <img src="${imgSrc}" alt="<c:out value='${c.name}'/>"
                                             style="width:52px; height:52px; object-fit:cover; border-radius:6px; border:1px solid #e0d6d0; display:block;">
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#8d6e63; font-size:12px;">Chưa có ảnh</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="badge ${c.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                    ${c.status}
                                </span>
                            </td>
                            <td class="action-cell">
                                <a class="btn btn-warning btn-sm"
                                   href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${c.id}">Sửa</a>
                                <a class="btn btn-danger btn-sm"
                                   href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${c.id}"
                                   onclick="return confirm('Xóa danh mục này?');">Xóa</a>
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

        <script>
            function previewCatImg(input, previewId) {
                const img = document.getElementById(previewId);
                if (input.files && input.files[0]) {
                    const reader = new FileReader();
                    reader.onload = function (e) {
                        img.src = e.target.result;
                        img.style.display = 'block';
                    };
                    reader.readAsDataURL(input.files[0]);
                }
            }
        </script>
    </body>
</html>