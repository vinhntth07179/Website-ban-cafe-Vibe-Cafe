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
            <jsp:include page="/WEB-INF/views/layout/admin-alert.jsp" />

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
                <h3>Thêm Sản Phẩm</h3>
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

            <style>
                .product-table-card {
                    background: #ffffff;
                    border: 1px solid #e8ded6;
                    border-radius: 10px;
                    padding: 14px 16px;
                    box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                    overflow-x: auto;
                }

                .product-list-table {
                    width: 100%;
                    border-collapse: collapse;
                    min-width: 860px;
                }

                .product-list-table th,
                .product-list-table td {
                    padding: 10px 12px;
                    vertical-align: middle;
                    border-bottom: 1px solid #efe7e1;
                    font-size: 13px;
                }

                .product-list-table th {
                    white-space: nowrap;
                    font-weight: 700;
                    text-align: left;
                }

                .col-id {
                    width: 64px;
                    text-align: center !important;
                    font-weight: 600;
                    color: #5d4037;
                }

                .col-img {
                    width: 78px;
                    text-align: center !important;
                }

                .col-status {
                    width: 105px;
                    text-align: center !important;
                    white-space: nowrap;
                }

                .col-actions {
                    width: 124px;
                    text-align: center !important;
                    white-space: nowrap;
                }

                .prod-thumb {
                    width: 50px;
                    height: 50px;
                    object-fit: cover;
                    border-radius: 7px;
                    border: 1px solid #dfd3ca;
                    background: #faf6f2;
                    display: inline-block;
                }

                .prod-no-img {
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    width: 50px;
                    height: 50px;
                    border-radius: 7px;
                    border: 1px dashed #d7ccc8;
                    background: #faf6f2;
                    color: #8d6e63;
                    font-size: 11px;
                    text-align: center;
                    line-height: 1.2;
                }

                .prod-desc-text {
                    display: -webkit-box;
                    -webkit-line-clamp: 2;
                    -webkit-box-orient: vertical;
                    overflow: hidden;
                    max-width: 260px;
                    color: #5d4037;
                    line-height: 1.45;
                }

                .action-btns-row {
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    gap: 6px;
                    white-space: nowrap;
                }

                .action-btns-row .btn {
                    white-space: nowrap;
                    margin: 0;
                }
            </style>

            <div class="product-table-card">
                <table class="data-table product-list-table">
                    <thead>
                        <tr>
                            <th class="col-id">ID</th>
                            <th class="col-img">Hình ảnh</th>
                            <th>Sản phẩm</th>
                            <th>Danh mục</th>
                            <th>Thương hiệu</th>
                            <th>Xuất xứ</th>
                            <th>Mô tả</th>
                            <th class="col-status">Trạng thái</th>
                            <th class="col-actions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty products}">
                                <c:forEach var="p" items="${products}">
                                    <tr>
                                        <td class="col-id">${p.id}</td>
                                        <td class="col-img">
                                            <c:choose>
                                                <c:when test="${not empty p.imageUrl}">
                                                    <c:set var="pImgSrc" value="${p.imageUrl}" />
                                                    <c:if test="${not pImgSrc.startsWith('http') and not pImgSrc.startsWith(pageContext.request.contextPath)}">
                                                        <c:set var="pImgSrc" value="${pageContext.request.contextPath}${p.imageUrl}" />
                                                    </c:if>
                                                    <img src="${pImgSrc}"
                                                         alt="<c:out value='${p.name}'/>"
                                                         class="prod-thumb"
                                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='inline-flex';">
                                                    <span class="prod-no-img" style="display:none;">Không có ảnh</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="prod-no-img">Chưa có ảnh</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><strong><c:out value="${p.name}"/></strong></td>
                                        <td><c:out value="${p.categoryName}"/></td>
                                        <td><c:out value="${p.brandName}"/></td>
                                        <td><c:out value="${p.origin}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty p.description}">
                                                    <div class="prod-desc-text" title="<c:out value='${p.description}'/>">
                                                        <c:out value="${p.description}"/>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color:#9e9e9e; font-style:italic;">Chưa có mô tả</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="col-status">
                                            <span class="badge ${p.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                                                ${p.status}
                                            </span>
                                        </td>
                                        <td class="col-actions">
                                            <div class="action-btns-row">
                                                <a class="btn btn-warning btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}">Sửa</a>
                                                <a class="btn btn-danger btn-sm"
                                                   href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                                                   onclick="return confirm('Xóa sản phẩm này?');">Xóa</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="9" style="text-align:center; color:#8d6e63; padding:20px;">
                                        Chưa có sản phẩm nào phù hợp với bộ lọc.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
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