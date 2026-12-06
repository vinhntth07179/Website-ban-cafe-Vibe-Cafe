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
                <form method="post" action="${pageContext.request.contextPath}/admin/brands" enctype="multipart/form-data">
                    <div class="form-grid" style="grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px; align-items: center;">
                        <input type="text" name="name" placeholder="Tên thương hiệu" required>
                        <input type="text" name="slug" placeholder="Slug">

                        <div style="display:flex; align-items:center; gap:8px;">
                            <input type="file" id="addBrandLogoFile" name="logoFile" accept="image/*"
                                   onchange="previewBrandImg(this, 'addBrandPreview')">
                            <img id="addBrandPreview" src="" alt="Logo preview"
                                 style="display:none; width:40px; height:40px; object-fit:contain; border-radius:6px; border:1px solid #d7ccc8; background:#fff;">
                        </div>

                        <select name="status">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <br>
                    <textarea name="description" rows="3" placeholder="Mô tả thương hiệu..."></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Thêm Thương Hiệu</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Thương hiệu</th>
                        <th>Slug</th>
                        <th>Mô tả</th>
                        <th>Logo</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="b" items="${brands}">
                        <tr>
                            <td>${b.id}</td>
                            <td><strong><c:out value="${b.name}"/></strong></td>
                            <td><c:out value="${b.slug}"/></td>
                            <td style="max-width: 260px; color: #5d4037;">
                                <c:choose>
                                    <c:when test="${not empty b.description}">
                                        <c:out value="${b.description}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #9e9e9e; font-style: italic;">Chưa có mô tả</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty b.logo}">
                                        <c:set var="logoSrc" value="${b.logo}" />
                                        <c:if test="${not logoSrc.startsWith('http')}">
                                            <c:set var="logoSrc" value="${pageContext.request.contextPath}${b.logo}" />
                                        </c:if>
                                        <img src="${logoSrc}" alt="<c:out value='${b.name}'/>"
                                             style="width:52px; height:52px; object-fit:contain; border-radius:6px; border:1px solid #e0d6d0; background:#fff; padding:2px; display:block;">
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#8d6e63; font-size:12px;">Chưa có logo</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="badge ${b.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                    ${b.status}
                                </span>
                            </td>
                            <td class="action-cell">
                                <a class="btn btn-warning btn-sm"
                                   href="${pageContext.request.contextPath}/admin/brands?action=edit&id=${b.id}">Sửa</a>
                                <a class="btn btn-danger btn-sm"
                                   href="${pageContext.request.contextPath}/admin/brands?action=delete&id=${b.id}"
                                   onclick="return confirm('Xóa thương hiệu này?');">Xóa</a>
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

        <script>
            function previewBrandImg(input, previewId) {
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