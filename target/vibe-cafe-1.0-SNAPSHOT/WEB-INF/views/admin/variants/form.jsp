<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:01:02 PM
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
                <h2 style="margin:0;">Sửa Biến Thể #${variant.id}</h2>
                <a href="${pageContext.request.contextPath}/admin/variants" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <form method="post" action="${pageContext.request.contextPath}/admin/variants">
                    <input type="hidden" name="id" value="${variant.id}">
                    <div class="form-grid">
                        <select name="productId" required>
                            <c:forEach var="p" items="${products}">
                                <option value="${p.id}" ${variant.productId == p.id ? 'selected' : ''}>${p.name}</option>
                            </c:forEach>
                        </select>
                        <input type="text" name="sku" value="<c:out value='${variant.sku}'/>" placeholder="SKU" required>
                        <input type="text" name="variantName" value="<c:out value='${variant.variantName}'/>" placeholder="Tên biến thể" required>
                        <input type="number" step="0.01" name="price" value="${variant.price}" placeholder="Giá bán" required>
                        <input type="number" step="0.01" name="salePrice" value="${variant.salePrice}" placeholder="Giá khuyến mãi">
                        <input type="number" step="0.01" name="weight" value="${variant.weight}" placeholder="Khối lượng (g)">
                        <select name="status">
                            <option value="active" ${variant.status == 'active' ? 'selected' : ''}>active</option>
                            <option value="inactive" ${variant.status == 'inactive' ? 'selected' : ''}>inactive</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Cập Nhật Biến Thể</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>