<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:14:56 PM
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

            <table class="data-table">
                <thead>
                    <tr><th>ID</th><th>Sản phẩm</th><th>SKU</th><th>Biến thể</th><th>Giá bán</th><th>Giá KM</th><th>Trạng thái</th><th>Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="v" items="${variants}">
                        <tr>
                            <td>${v.id}</td>
                            <td>${v.productName}</td>
                            <td><strong>${v.sku}</strong></td>
                            <td>${v.variantName}</td>
                            <td>${v.price}</td>
                            <td>${v.salePrice}</td>
                            <td><span class="badge ${v.status == 'active' ? 'badge-active' : 'badge-inactive'}">${v.status}</span></td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/variants?action=edit&id=${v.id}"
                                        data-prod="${v.productId}"
                                        data-sku="<c:out value='${v.sku}'/>"
                                        data-name="<c:out value='${v.variantName}'/>"
                                        data-price="${v.price}"
                                        data-sale="${v.salePrice}"
                                        data-weight="${v.weight}"
                                        data-status="${v.status}"
                                        onclick="editVariant(this)">Sửa</button>
                                <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/admin/variants?action=delete&id=${v.id}">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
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