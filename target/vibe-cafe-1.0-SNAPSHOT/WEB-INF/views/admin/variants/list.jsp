<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:14:56 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${pageTitle}</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-modules.css">
        <style>
            .variant-table th,
            .variant-table td {
                vertical-align: middle;
                padding: 10px 12px;
            }
            .variant-actions {
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                white-space: nowrap;
            }
            .variant-attr-tags {
                display: inline-block;
                padding: 3px 8px;
                border-radius: 6px;
                font-size: 12px;
                background: #f5efe9;
                color: #4e342e;
                border: 1px solid #e0d2c7;
            }
            .variant-attr-empty {
                color: #9e9e9e;
                font-style: italic;
                font-size: 12.5px;
            }
            .price-invalid {
                color: #b71c1c;
                font-weight: 600;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/admin-alert.jsp" />

            <div class="toolbar">
                <form method="get" action="${pageContext.request.contextPath}/admin/variants">
                    <input type="text" name="q" value="${param.q}" placeholder="Tìm theo SKU, tên sản phẩm...">
                    <button type="submit" class="btn btn-primary">Tìm</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Biến Thể Sản Phẩm</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/variants">
                    <div class="form-grid">
                        <select name="productId" required>
                            <c:forEach var="p" items="${products}">
                                <option value="${p.id}">${p.name}</option>
                            </c:forEach>
                        </select>
                        <input type="text" name="sku" placeholder="SKU (VD: VC-ARA-250)" required>
                        <input type="text" name="variantName" placeholder="Tên biến thể (VD: Gói 250g - Hạt)" required>
                        <input type="number" step="0.01" name="price" placeholder="Giá bán" required>
                        <input type="number" step="0.01" name="salePrice" placeholder="Giá khuyến mãi">
                        <input type="number" step="0.01" name="weight" placeholder="Khối lượng (g)">
                        <select name="status">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Thêm Biến Thể</button>
                </form>
            </div>

                <table class="data-table variant-table">
                    <thead>
                        <tr>
                            <th style="width: 68px;">ID</th>
                            <th>Sản phẩm</th>
                            <th style="width: 135px;">SKU</th>
                            <th>Biến thể</th>
                            <th>Thuộc tính</th>
                            <th style="width: 125px; text-align: right;">Giá bán</th>
                            <th style="width: 125px; text-align: right;">Giá KM</th>
                            <th style="width: 95px; text-align: center;">Trạng thái</th>
                            <th style="width: 135px; text-align: center;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty variants}">
                                <tr>
                                    <td colspan="9" style="text-align: center; color: #777; padding: 18px;">
                                        Chưa có biến thể sản phẩm nào.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="v" items="${variants}">
                                    <tr>
                                        <td><strong>${v.id}</strong></td>
                                        <td><c:out value="${v.productName}"/></td>
                                        <td><code><c:out value="${v.sku}"/></code></td>
                                        <td><strong><c:out value="${v.variantName}"/></strong></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty variantAttrSummaryMap[v.id]}">
                                                    <span class="variant-attr-tags"><c:out value="${variantAttrSummaryMap[v.id]}"/></span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="variant-attr-empty">Chưa gán thuộc tính</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td style="text-align: right; white-space: nowrap;">
                                <fmt:formatNumber value="${v.price}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                </td>
                                <td style="text-align: right; white-space: nowrap;">
                                    <c:choose>
                                        <c:when test="${not empty v.salePrice}">
                                            <span class="${v.salePrice >= v.price ? 'price-invalid' : ''}">
                                                <fmt:formatNumber value="${v.salePrice}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="color: #9e9e9e;">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="text-align: center; white-space: nowrap;">
                                    <span class="badge ${v.status == 'active' ? 'badge-active' : 'badge-low'}">
                                        <c:out value="${v.status}"/>
                                    </span>
                                </td>
                                <td>
                                    <div class="variant-actions">
                                        <a href="${pageContext.request.contextPath}/admin/variants?action=edit&id=${v.id}"
                                           class="btn btn-warning btn-sm">Sửa</a>
                                        <a href="${pageContext.request.contextPath}/admin/variants?action=delete&id=${v.id}"
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('Xóa biến thể #${v.id} (${v.sku})?');">Xóa</a>
                                    </div>
                                </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function editVariant(btn) {
                document.getElementById('varId').value = btn.dataset.id;
                document.getElementById('varProd').value = btn.dataset.prod;
                document.getElementById('varSku').value = btn.dataset.sku;
                document.getElementById('varName').value = btn.dataset.name;
                document.getElementById('varPrice').value = btn.dataset.price;
                document.getElementById('varSale').value = btn.dataset.sale || '';
                document.getElementById('varWeight').value = btn.dataset.weight || '';
                document.getElementById('varStatus').value = btn.dataset.status;
                document.getElementById('varSku').scrollIntoView({behavior: 'smooth'});
            }
        </script>
    </body>
</html>