<%--
    Document   : list
    Created on : Dec 4, 2026, 1:09:17 PM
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
            .admin-table-card {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 14px 16px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                overflow-x: auto;
            }

            .admin-clean-table {
                width: 100%;
                border-collapse: collapse;
                min-width: 780px;
            }

            .admin-clean-table th,
            .admin-clean-table td {
                padding: 10px 12px;
                vertical-align: middle;
                border-bottom: 1px solid #efe7e1;
                font-size: 13px;
            }

            .admin-clean-table th {
                white-space: nowrap;
                font-weight: 700;
                text-align: left;
            }

            .col-id {
                width: 64px;
                text-align: center !important;
                font-weight: 600;
                color: #5d4037;
            }

            .col-thumb {
                width: 78px;
                text-align: center !important;
            }

            .col-status {
                width: 105px;
                text-align: center !important;
                white-space: nowrap;
            }

            .col-actions {
                width: 124px;
                text-align: center !important;
                white-space: nowrap;
            }

            .item-thumb {
                width: 50px;
                height: 50px;
                object-fit: cover;
                border-radius: 7px;
                border: 1px solid #dfd3ca;
                background: #faf6f2;
                display: inline-block;
            }

            .item-no-img {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                width: 50px;
                height: 50px;
                border-radius: 7px;
                border: 1px dashed #d7ccc8;
                background: #faf6f2;
                color: #8d6e63;
                font-size: 11px;
                text-align: center;
                line-height: 1.2;
            }

            .item-desc-text {
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
                max-width: 280px;
                color: #5d4037;
                line-height: 1.45;
            }

            .action-btns-row {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                white-space: nowrap;
            }

            .action-btns-row .btn {
                white-space: nowrap;
                margin: 0;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/admin-alert.jsp" />

            <div class="toolbar">
                <form method="get" action="${pageContext.request.contextPath}/admin/brands">
                    <input type="text" name="q" value="<c:out value='${param.q}'/>" placeholder="Tìm thương hiệu...">
                    <select name="status">
                        <option value="all" ${param.status == 'all' ? 'selected' : ''}>Tất cả trạng thái</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Hoạt động</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Ngừng hoạt động</option>
                    </select>
                    <button type="submit" class="btn btn-primary">Tìm / Lọc</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Thương Hiệu</h3>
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

            <div class="admin-table-card">
                <table class="data-table admin-clean-table">
                    <thead>
                        <tr>
                            <th class="col-id">ID</th>
                            <th class="col-thumb">Logo</th>
                            <th>Thương hiệu</th>
                            <th>Slug</th>
                            <th>Mô tả</th>
                            <th class="col-status">Trạng thái</th>
                            <th class="col-actions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty brands}">
                                <c:forEach var="b" items="${brands}">
                                    <c:set var="rawLogo" value="${b.logo}" />
                                    <tr>
                                        <td class="col-id">${b.id}</td>
                                        <td class="col-thumb">
                                            <c:choose>
                                                <c:when test="${not empty rawLogo}">
                                                    <c:set var="bImgSrc" value="${rawLogo}" />
                                                    <c:if test="${not bImgSrc.startsWith('http') and not bImgSrc.startsWith(pageContext.request.contextPath)}">
                                                        <c:set var="bImgSrc" value="${pageContext.request.contextPath}${rawLogo}" />
                                                    </c:if>
                                                    <img src="${bImgSrc}"
                                                         alt="<c:out value='${b.name}'/>"
                                                         class="item-thumb"
                                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='inline-flex';">
                                                    <span class="item-no-img" style="display:none;">Không có ảnh</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="item-no-img">Chưa có ảnh</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><strong><c:out value="${b.name}"/></strong></td>
                                        <td><c:out value="${b.slug}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty b.description}">
                                                    <div class="item-desc-text" title="<c:out value='${b.description}'/>">
                                                        <c:out value="${b.description}"/>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color:#9e9e9e; font-style:italic;">Chưa có mô tả</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="col-status">
                                            <span class="badge ${b.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                                ${b.status}
                                            </span>
                                        </td>
                                        <td class="col-actions">
                                            <div class="action-btns-row">
                                                <a class="btn btn-warning btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/brands?action=edit&id=${b.id}">Sửa</a>
                                                <a class="btn btn-danger btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/brands?action=delete&id=${b.id}"
                                                   onclick="return confirm('Xóa thương hiệu này?');">Xóa</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#8d6e63; padding:20px;">
                                        Chưa có thương hiệu nào phù hợp với bộ lọc.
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
            function previewBrandImg(input, previewId) {
                const img = document.getElementById(previewId);
                if (img && input.files && input.files[0]) {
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