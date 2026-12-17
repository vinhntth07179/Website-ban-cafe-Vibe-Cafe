<%-- 
    Document   : form
    Created on : Dec 4, 2026, 7:59:51 PM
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
                <h2 style="margin:0;">Sửa Sản Phẩm #${product.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/products" enctype="multipart/form-data">
                    <c:set var="rawProdImg" value="${not empty product.imageUrl ? product.imageUrl : product.image}" />
                    <input type="hidden" name="id" value="${product.id}">
                    <input type="hidden" name="existingImage" value="<c:out value='${rawProdImg}'/>">

                    <div class="form-grid">
                        <input type="text" name="name" value="<c:out value='${product.name}'/>" placeholder="Tên sản phẩm" required>
                        <input type="text" name="slug" value="<c:out value='${product.slug}'/>" placeholder="Slug">
                        <select name="categoryId" required>
                            <c:forEach var="c" items="${categories}">
                                <option value="${c.id}" ${product.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                            </c:forEach>
                        </select>
                        <select name="brandId">
                            <option value="">-- Thương hiệu --</option>
                            <c:forEach var="b" items="${brands}">
                                <option value="${b.id}" ${product.brandId == b.id ? 'selected' : ''}>${b.name}</option>
                            </c:forEach>
                        </select>
                        <input type="text" name="origin" value="<c:out value='${product.origin}'/>" placeholder="Xuất xứ">
                        <select name="status">
                            <option value="active" ${product.status == 'active' ? 'selected' : ''}>active</option>
                            <option value="inactive" ${product.status == 'inactive' ? 'selected' : ''}>inactive</option>
                        </select>
                    </div>

                    <br>
                    <div style="display:flex; align-items:center; gap:10px; margin-bottom:12px;">
                        <c:set var="editPImgSrc" value="" />
                        <c:if test="${not empty rawProdImg}">
                            <c:choose>
                                <c:when test="${rawProdImg.startsWith('http')}">
                                    <c:set var="editPImgSrc" value="${rawProdImg}" />
                                </c:when>
                                <c:when test="${not empty pageContext.request.contextPath and rawProdImg.startsWith(pageContext.request.contextPath)}">
                                    <c:set var="editPImgSrc" value="${rawProdImg}" />
                                </c:when>
                                <c:otherwise>
                                    <c:set var="normalizedProdPath" value="${rawProdImg.startsWith('/') ? rawProdImg : '/'.concat(rawProdImg)}" />
                                    <c:set var="editPImgSrc" value="${pageContext.request.contextPath}${normalizedProdPath}" />
                                </c:otherwise>
                            </c:choose>
                        </c:if>

                        <img id="editProdPreview"
                             src="${editPImgSrc}"
                             alt="Ảnh sản phẩm"
                             onerror="this.style.display='none';"
                             style="${empty editPImgSrc ? 'display:none;' : ''} width:48px; height:48px; object-fit:cover; border-radius:6px; border:1px solid #d7ccc8; flex-shrink:0;">
                        <input type="file" name="imageFile" accept="image/*" onchange="previewProdImg(this, 'editProdPreview')">
                    </div>

                    <textarea name="description" rows="3" placeholder="Mô tả sản phẩm..."><c:out value='${product.description}'/></textarea>
                    <br><label><input type="checkbox" name="featured" ${product.featured ? 'checked' : ''}> Sản phẩm nổi bật</label><br><br>
                    <button type="submit" class="btn btn-success">Cập Nhật Sản Phẩm</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script>
            function previewProdImg(input, previewId) {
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