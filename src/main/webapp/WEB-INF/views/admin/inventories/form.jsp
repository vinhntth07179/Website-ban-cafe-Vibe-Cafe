<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:01:27 PM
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
                <h2 style="margin:0;">Điều Chỉnh Tồn Kho — ${inventory.sku}</h2>
                <a href="${pageContext.request.contextPath}/admin/inventories" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <p><strong>Sản phẩm:</strong> ${inventory.productName} | <strong>Biến thể:</strong> ${inventory.variantName} | <strong>Tồn hiện tại:</strong> ${inventory.quantity}</p>
                <form method="post" action="${pageContext.request.contextPath}/admin/inventories">
                    <input type="hidden" name="variantId" value="${inventory.variantId}">
                    <div class="form-grid">
                        <select name="mode">
                            <option value="set" selected>Kiểm kê (Đặt số lượng =)</option>
                            <option value="in">Nhập kho (+)</option>
                            <option value="out">Xuất kho (-)</option>
                        </select>
                        <input type="number" name="quantity" min="0" value="${inventory.quantity}" required>
                    </div>
                    <button type="submit" class="btn btn-success">Lưu Tồn Kho</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>