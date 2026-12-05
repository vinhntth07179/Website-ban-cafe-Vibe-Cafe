<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:00:38 PM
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
                <form method="post" action="${pageContext.request.contextPath}/admin/brands">
                    <input type="hidden" name="id" value="${brand.id}">
                    <div class="form-grid">
                        <input type="text" name="name" value="<c:out value='${brand.name}'/>" placeholder="Tên thương hiệu" required>
                        <input type="text" name="slug" value="<c:out value='${brand.slug}'/>" placeholder="Slug">
                        <input type="text" name="logo" value="<c:out value='${brand.logo}'/>" placeholder="URL Logo thương hiệu">
                        <select name="status">
                            <option value="active" ${brand.status == 'active' ? 'selected' : ''}>active</option>
                            <option value="inactive" ${brand.status == 'inactive' ? 'selected' : ''}>inactive</option>
                        </select>
                    </div>
                    <textarea name="description" rows="3" placeholder="Mô tả thương hiệu..."><c:out value='${brand.description}'/></textarea>
                    <br><br>
                    <button type="submit" class="btn btn-success">Cập Nhật Thương Hiệu</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>