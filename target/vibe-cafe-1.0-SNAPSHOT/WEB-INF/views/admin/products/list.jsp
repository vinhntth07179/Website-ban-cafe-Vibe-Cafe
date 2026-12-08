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
                <form method="post" action="${pageContext.request.contextPath}/admin/products" enctype="multipart/form-data">
                    <div class="form-grid" style="grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px; align-items: center;">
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

                    <br>
                    <div style="display:flex; align-items:center; gap:10px; margin-bottom:12px;">
                        <label for="addProdImageFile" style="font-size:13px; font-weight:600; color:#3e2723;">Hình ảnh sản phẩm:</label>
                        <input type="file" id="addProdImageFile" name="imageFile" accept="image/*"
                               onchange="previewProdImg(this, 'addProdPreview')">
                        <img id="addProdPreview" src="" alt="Preview"
                             style="display:none; width:44px; height:44px; object-fit:cover; border-radius:6px; border:1px solid #d7ccc8;">
                    </div>

                    <textarea name="description" rows="3" placeholder="Mô tả sản phẩm..."></textarea>
                    <br><label><input type="checkbox" name="featured"> Sản phẩm nổi bật</label><br><br>
                    <button type="submit" class="btn btn-success">Lưu Sản Phẩm</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Hình ảnh</th>
                        <th>Sản phẩm</th>
                        <th>Danh mục</th>
                        <th>Thương hiệu</th>
                        <th>Xuất xứ</th>
                        <th>Mô tả</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td>${p.id}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty p.imageUrl}">
                                        <c:set var="pImgSrc" value="${p.imageUrl}" />
                                        <c:if test="${not pImgSrc.startsWith('http')}">
                                            <c:set var="pImgSrc" value="${pageContext.request.contextPath}${p.imageUrl}" />
                                        </c:if>
                                        <img src="${pImgSrc}" alt="<c:out value='${p.name}'/>"
                                             style="width:52px; height:52px; object-fit:cover; border-radius:6px; border:1px solid #e0d6d0; display:block;">
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#8d6e63; font-size:12px;">Chưa có ảnh</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td><strong><c:out value="${p.name}"/></strong></td>
                            <td><c:out value="${p.categoryName}"/></td>
                            <td><c:out value="${p.brandName}"/></td>
                            <td><c:out value="${p.origin}"/></td>
                            <td style="max-width:240px; color:#5d4037;">
                                <c:choose>
                                    <c:when test="${not empty p.description}">
                                        <c:out value="${p.description}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color:#9e9e9e; font-style:italic;">Chưa có mô tả</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="badge ${p.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                    ${p.status}
                                </span>
                            </td>
                            <td class="action-cell">
                                <a class="btn btn-warning btn-sm"
                                   href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}">Sửa</a>
                                <a class="btn btn-danger btn-sm"
                                   href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                                   onclick="return confirm('Xóa sản phẩm này?');">Xóa</a>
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

        <script>
            function previewProdImg(input, previewId) {
                const img = document.getElementById(previewId);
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