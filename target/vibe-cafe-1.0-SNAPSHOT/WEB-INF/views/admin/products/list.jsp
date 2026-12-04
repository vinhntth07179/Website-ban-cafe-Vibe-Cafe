<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:11:08 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/products">
                    <input type="text" name="q" value="${param.q}" placeholder="Tên sản phẩm...">
                    <select name="categoryId">
                        <option value="all">Tất cả danh mục</option>
                        <c:forEach var="c" items="${categories}">
                            <option value="${c.id}" ${param.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                        </c:forEach>
                    </select>
                    <select name="brandId">
                        <option value="all">Tất cả thương hiệu</option>
                        <c:forEach var="b" items="${brands}">
                            <option value="${b.id}" ${param.brandId == b.id ? 'selected' : ''}>${b.name}</option>
                        </c:forEach>
                    </select>
                    <button type="submit" class="btn btn-primary">Lọc</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Sản Phẩm Mới</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/products">
                    <div class="form-grid">
                        <input type="text" name="name" placeholder="Tên sản phẩm (VD: Arabica Cầu Đất)" required>
                        <input type="text" name="slug" placeholder="Slug">
                        <select name="categoryId" required>
                            <c:forEach var="c" items="${categories}">
                                <option value="${c.id}">${c.name}</option>
                            </c:forEach>
                        </select>
                        <select name="brandId">
                            <option value="">-- Thương hiệu --</option>
                            <c:forEach var="b" items="${brands}">
                                <option value="${b.id}">${b.name}</option>
                            </c:forEach>
                        </select>
                        <input type="text" name="origin" placeholder="Xuất xứ (VD: Lâm Đồng)">
                        <select name="status">
                            <option value="active">active</option>
                            <option value="inactive">inactive</option>
                        </select>
                    </div>
                    <textarea name="description" rows="2" placeholder="Mô tả sản phẩm..."></textarea>
                    <br><label><input type="checkbox" name="featured"> Sản phẩm nổi bật</label><br><br>
                    <button type="submit" class="btn btn-success">Lưu Sản Phẩm</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr><th>ID</th><th>Sản phẩm</th><th>Danh mục</th><th>Thương hiệu</th><th>Xuất xứ</th><th>Trạng thái</th><th>Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td>${p.id}</td>
                            <td><strong>${p.name}</strong></td>
                            <td>${p.categoryName}</td>
                            <td>${p.brandName}</td>
                            <td>${p.origin}</td>
                            <td><span class="badge ${p.status == 'active' ? 'badge-active' : 'badge-inactive'}">${p.status}</span></td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}"
                                        data-name="<c:out value='${p.name}'/>"
                                        data-slug="<c:out value='${p.slug}'/>"
                                        data-cat="${p.categoryId}"
                                        data-brand="${p.brandId}"
                                        data-origin="<c:out value='${p.origin}'/>"
                                        data-status="${p.status}"
                                        data-desc="<c:out value='${p.description}'/>"
                                        data-featured="${p.featured}"
                                        onclick="editProduct(this)">Sửa</button>
                                <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function editProduct(btn) {
                document.getElementById('prodId').value = btn.dataset.id;
                document.getElementById('prodName').value = btn.dataset.name;
                document.getElementById('prodSlug').value = btn.dataset.slug;
                document.getElementById('prodCat').value = btn.dataset.cat;
                document.getElementById('prodBrand').value = btn.dataset.brand || '';
                document.getElementById('prodOrigin').value = btn.dataset.origin;
                document.getElementById('prodStatus').value = btn.dataset.status;
                document.getElementById('prodDesc').value = btn.dataset.desc;
                document.getElementById('prodFeatured').checked = (btn.dataset.featured === 'true');
                document.getElementById('prodName').scrollIntoView({behavior: 'smooth'});
            }
        </script>
    </body>
</html>