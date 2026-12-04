<%-- 
    Document   : form
    Created on : Dec 4, 2026, 7:59:51 PM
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
                <form method="post" action="${pageContext.request.contextPath}/admin/products">
                    <input type="hidden" name="id" value="${product.id}">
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
                    <textarea name="description" rows="3" placeholder="Mô tả sản phẩm..."><c:out value='${product.description}'/></textarea>
                    <br><label><input type="checkbox" name="featured" ${product.featured ? 'checked' : ''}> Sản phẩm nổi bật</label><br><br>
                    <button type="submit" class="btn btn-success">Cập Nhật Sản Phẩm</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>