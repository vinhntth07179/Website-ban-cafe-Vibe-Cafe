<%--
    Document   : form
    Created on : Dec 4, 2026, 7:59:05 PM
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
                <h2 style="margin:0;">Sửa Danh Mục #${category.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/categories" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="${category.id}">
                    <input type="hidden" name="existingImage" value="<c:out value='${category.image}'/>">

                    <div class="form-grid" style="grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px; align-items: center;">
                        <input type="text" name="name" value="<c:out value='${category.name}'/>" placeholder="Tên danh mục" required>
                        <input type="text" name="slug" value="<c:out value='${category.slug}'/>" placeholder="Slug">

                        <div style="display:flex; align-items:center; gap:10px;">
                            <c:set var="rawCatImg" value="${not empty category.image ? category.image : category.imageUrl}" />
                            <c:set var="editImgSrc" value="" />
                            <c:if test="${not empty rawCatImg}">
                                <c:choose>
                                    <c:when test="${rawCatImg.startsWith('http')}">
                                        <c:set var="editImgSrc" value="${rawCatImg}" />
                                    </c:when>
                                    <c:when test="${not empty pageContext.request.contextPath and rawCatImg.startsWith(pageContext.request.contextPath)}">
                                        <c:set var="editImgSrc" value="${rawCatImg}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="normalizedPath" value="${rawCatImg.startsWith('/') ? rawCatImg : '/'.concat(rawCatImg)}" />
                                        <c:set var="editImgSrc" value="${pageContext.request.contextPath}${normalizedPath}" />
                                    </c:otherwise>
                                </c:choose>
                            </c:if>

                            <img id="editCatPreview"
                                 src="${editImgSrc}"
                                 alt="Ảnh danh mục"
                                 onerror="this.style.display='none';"
                                 style="${empty editImgSrc ? 'display:none;' : ''} width:44px; height:44px; object-fit:cover; border-radius:6px; border:1px solid #d7ccc8; flex-shrink:0;">
                            <input type="file" name="imageFile" accept="image/*" onchange="previewCatImg(this, 'editCatPreview')">
                        </div>

                        <select name="status">
                            <option value="active" ${category.status == 'active' ? 'selected' : ''}>active</option>
                            <option value="inactive" ${category.status == 'inactive' ? 'selected' : ''}>inactive</option>
                        </select>
                    </div>

                    <br>
                    <textarea name="description" rows="3" placeholder="Mô tả danh mục..."><c:out value='${category.description}'/></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Cập Nhật Danh Mục</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script>
            function previewCatImg(input, previewId) {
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