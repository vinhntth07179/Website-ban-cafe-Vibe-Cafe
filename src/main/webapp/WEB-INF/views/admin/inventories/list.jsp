<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:17:14 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/inventories">
                    <input type="text" name="q" value="${param.q}" placeholder="Tìm SKU hoặc sản phẩm...">
                    <label><input type="checkbox" name="lowStock" value="1" ${param.lowStock == '1' ? 'checked' : ''}> Tồn kho thấp (&le; 10)</label>
                    <button type="submit" class="btn btn-primary">Lọc</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr><th>SKU</th><th>Sản phẩm</th><th>Biến thể</th><th>Tồn kho</th><th>Cập nhật</th><th>Nhập / Xuất / Kiểm kê</th><th style="text-align: center;">Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="inv" items="${inventories}">
                        <tr>
                            <td><strong>${inv.sku}</strong></td>
                            <td>${inv.productName}</td>
                            <td>${inv.variantName}</td>
                            <td>
                                <span class="badge ${inv.quantity <= 10 ? 'badge-low' : 'badge-active'}">${inv.quantity}</span>
                            </td>
                            <td>${inv.updatedAt}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/inventories" style="display:flex; gap:6px;">
                                    <input type="hidden" name="variantId" value="${inv.variantId}">
                                    <select name="mode">
                                        <option value="in">Nhập (+)</option>
                                        <option value="out">Xuất (-)</option>
                                        <option value="set">Kiểm kê (=)</option>
                                    </select>
                                    <input type="number" name="quantity" min="0" value="1" style="width:75px;" required>
                                    <button type="submit" class="btn btn-success btn-sm">Áp dụng</button>
                                </form>
                            </td>
                            <td style="text-align: center; white-space: nowrap;">
                                <a class="btn btn-warning btn-sm"
                                   href="${pageContext.request.contextPath}/admin/inventories?action=edit&variantId=${inv.variantId}">Sửa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function focusStockEdit(btn) {
                const row = btn.closest('tr');
                const modeSelect = row.querySelector('select[name="mode"]');
                const qtyInput = row.querySelector('input[name="quantity"]');
                if (modeSelect)
                    modeSelect.value = 'set';
                if (qtyInput) {
                    qtyInput.focus();
                    qtyInput.select();
                }
            }
        </script>
    </body>
</html>