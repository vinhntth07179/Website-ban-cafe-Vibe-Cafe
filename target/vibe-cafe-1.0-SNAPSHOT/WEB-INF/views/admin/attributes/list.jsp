<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:13:05 PM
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
                <form method="get" action="${pageContext.request.contextPath}/admin/attributes">
                    <input type="text" name="q" value="${param.q}" placeholder="Tìm thuộc tính...">
                    <button type="submit" class="btn btn-primary">Tìm</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Thuộc Tính Mới (Khối lượng, Mức độ rang, Đóng gói...)</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/attributes">
                    <input type="hidden" name="formType" value="addAttr">
                    <div class="form-grid">
                        <input type="text" name="name" placeholder="Tên thuộc tính" required>
                        <input type="text" name="description" placeholder="Mô tả">
                    </div>
                    <button type="submit" class="btn btn-success">Thêm Thuộc Tính</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Thêm Giá Trị Cho Thuộc Tính</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/attributes">
                    <input type="hidden" name="formType" value="addValue">
                    <div class="form-grid">
                        <select name="attributeId" required>
                            <c:forEach var="a" items="${attributes}">
                                <option value="${a.id}">${a.name}</option>
                            </c:forEach>
                        </select>
                        <input type="text" name="value" placeholder="Giá trị (VD: 250g, Medium Roast, Túi zip)" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Thêm Giá Trị</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr><th>ID</th><th>Tên thuộc tính</th><th>Giá trị thuộc tính</th><th>Mô tả</th><th>Thao tác</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="a" items="${attributes}">
                        <tr>
                            <td>${a.id}</td>
                            <td><strong>${a.name}</strong></td>
                            <td>${a.valuesSummary}</td>
                            <td>${a.description}</td>
                            <td>
                                <button type="button" class="btn btn-warning btn-sm"
                                        data-id="${pageContext.request.contextPath}/admin/attributes?action=edit&id=${a.id}"
                                        data-name="<c:out value='${a.name}'/>"
                                        data-desc="<c:out value='${a.description}'/>"
                                        onclick="editAttribute(this)">Sửa</button>
                                <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/admin/attributes?action=delete&id=${a.id}">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
        <script>
            function editAttribute(btn) {
                document.getElementById('attrId').value = btn.dataset.id;
                document.getElementById('attrName').value = btn.dataset.name;
                document.getElementById('attrDesc').value = btn.dataset.desc;
                document.getElementById('attrName').scrollIntoView({behavior: 'smooth'});
            }
        </script>
    </body>
</html>