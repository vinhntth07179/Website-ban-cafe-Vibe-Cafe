<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:00:22 PM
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
                <h2 style="margin:0;">Sửa Thuộc Tính #${attribute.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/attributes" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/attributes">
                    <input type="hidden" name="formType" value="addAttr">
                    <input type="hidden" name="id" value="${attribute.id}">
                    <div class="form-grid">
                        <input type="text" name="name" value="<c:out value='${attribute.name}'/>" placeholder="Tên thuộc tính" required>
                        <input type="text" name="description" value="<c:out value='${attribute.description}'/>" placeholder="Mô tả">
                    </div>
                    <button type="submit" class="btn btn-success">Cập Nhật Thuộc Tính</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>