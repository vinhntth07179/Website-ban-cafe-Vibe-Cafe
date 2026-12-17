<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:00:38 PM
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
                <h2 style="margin:0;">Sửa Thương Hiệu #${brand.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/brands" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/brands" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="${brand.id}">
                    <input type="hidden" name="existingLogo" value="<c:out value='${brand.logo}'/>">

                    <div class="form-grid" style="grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px; align-items: center;">
                        <input type="text" name="name" value="<c:out value='${brand.name}'/>" placeholder="Tên thương hiệu" required>
                        <input type="text" name="slug" value="<c:out value='${brand.slug}'/>" placeholder="Slug">

                        <div style="display:flex; align-items:center; gap:10px;">
                            <c:set var="rawBrandLogo" value="${brand.logo}" />
                            <c:set var="editLogoSrc" value="" />
                            <c:if test="${not empty rawBrandLogo}">
                                <c:choose>
                                    <c:when test="${rawBrandLogo.startsWith('http')}">
                                        <c:set var="editLogoSrc" value="${rawBrandLogo}" />
                                    </c:when>
                                    <c:when test="${not empty pageContext.request.contextPath and rawBrandLogo.startsWith(pageContext.request.contextPath)}">
                                        <c:set var="editLogoSrc" value="${rawBrandLogo}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="normalizedLogoPath" value="${rawBrandLogo.startsWith('/') ? rawBrandLogo : '/'.concat(rawBrandLogo)}" />
                                        <c:set var="editLogoSrc" value="${pageContext.request.contextPath}${normalizedLogoPath}" />
                                    </c:otherwise>
                                </c:choose>
                            </c:if>

                            <img id="editBrandPreview"
                                 src="${editLogoSrc}"
                                 alt="Logo thương hiệu"
                                 onerror="this.style.display='none';"
                                 style="${empty editLogoSrc ? 'display:none;' : ''} width:44px; height:44px; object-fit:contain; border-radius:6px; border:1px solid #d7ccc8; background:#fff; padding:2px; flex-shrink:0;">
                            <input type="file" name="logoFile" accept="image/*" onchange="previewBrandImg(this, 'editBrandPreview')">
                        </div>

                        <select name="status">
                            <option value="active" ${brand.status == 'active' ? 'selected' : ''}>active</option>
                            <option value="inactive" ${brand.status == 'inactive' ? 'selected' : ''}>inactive</option>
                        </select>
                    </div>

                    <br>
                    <textarea name="description" rows="3" placeholder="Mô tả thương hiệu..."><c:out value='${brand.description}'/></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Cập Nhật Thương Hiệu</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script>
            function previewBrandImg(input, previewId) {
                const img = document.getElementById(previewId);
                if (!img)
                    return;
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