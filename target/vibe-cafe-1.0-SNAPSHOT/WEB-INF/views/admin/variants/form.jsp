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

            <div class="panel-box" style="margin-top: 18px;">
                <h3 style="margin-top:0;">Giá Trị Thuộc Tính Biến Thể (variant_attribute_values)</h3>

                <%-- Form gán nhanh thêm 1 giá trị thuộc tính --%>
                <form method="post" action="${pageContext.request.contextPath}/admin/variants"
                      style="display:flex; flex-wrap:wrap; gap:10px; align-items:center; margin-bottom:14px;">
                    <input type="hidden" name="action" value="addAttrValue">
                    <input type="hidden" name="variantId" value="${variant.id}">

                    <select name="attributeValueId" required style="min-width: 260px;">
                        <option value="">-- Chọn Thuộc tính : Giá trị --</option>
                        <c:forEach var="opt" items="${allAttrOptions}">
                            <option value="${opt.attributeValueId}">
                                <c:out value="${opt.attributeName}"/> : <c:out value="${opt.valueName}"/>
                            </option>
                        </c:forEach>
                    </select>

                    <button type="submit" class="btn btn-success btn-sm">+ Thêm giá trị thuộc tính</button>
                </form>

                <%-- Bảng các giá trị thuộc tính hiện có của biến thể --%>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Thuộc tính</th>
                            <th>Giá trị</th>
                            <th style="text-align:center; width:120px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty variantAttrValues}">
                                <tr>
                                    <td colspan="4" style="text-align:center; color:#777;">
                                        Biến thể này chưa có giá trị thuộc tính nào.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="item" items="${variantAttrValues}" varStatus="st">
                                    <tr>
                                        <td>${st.index + 1}</td>
                                        <td><strong><c:out value="${item.attributeName}"/></strong></td>
                                        <td><span class="badge badge-active"><c:out value="${item.valueName}"/></span></td>
                                        <td style="text-align:center;">
                                            <form method="post" action="${pageContext.request.contextPath}/admin/variants"
                                                  style="margin:0; display:inline;"
                                                  onsubmit="return confirm('Xóa thuộc tính ${item.attributeName}: ${item.valueName} khỏi biến thể này?');">
                                                <input type="hidden" name="action" value="removeAttrValue">
                                                <input type="hidden" name="variantId" value="${variant.id}">
                                                <input type="hidden" name="attributeValueId" value="${item.attributeValueId}">
                                                <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>