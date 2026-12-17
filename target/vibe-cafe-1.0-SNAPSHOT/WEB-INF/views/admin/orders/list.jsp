<%-- 
    Document   : list
    Created on : Dec 4, 2026, 1:19:21 PM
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
            .btn-invoice {
                background-color: #efebe9;
                color: #3e2723;
                border: 1px solid #cbb9ac;
                font-weight: 600;
            }

            .btn-invoice:hover {
                background-color: #e0d4cb;
                color: #2c1e16;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/admin-alert.jsp" />

            <div class="toolbar">
                <form method="get" action="${pageContext.request.contextPath}/admin/orders">
                    <input type="text" name="q" value="<c:out value='${param.q}'/>" placeholder="Mã đơn, tên, SĐT...">
                    <select name="orderStatus">
                        <option value="all">Trạng thái đơn</option>
                        <option value="pending" ${param.orderStatus == 'pending' ? 'selected' : ''}>pending</option>
                        <option value="confirmed" ${param.orderStatus == 'confirmed' ? 'selected' : ''}>confirmed</option>
                        <option value="shipping" ${param.orderStatus == 'shipping' ? 'selected' : ''}>shipping</option>
                        <option value="rejected" ${o.orderStatus == 'rejected' ? 'selected' : ''}>rejected</option>
                        <option value="preparing" ${o.orderStatus == 'preparing' ? 'selected' : ''}>preparing</option>
                        <option value="completed" ${param.orderStatus == 'completed' ? 'selected' : ''}>completed</option>
                        <option value="cancelled" ${param.orderStatus == 'cancelled' ? 'selected' : ''}>cancelled</option>
                    </select>
                    <select name="paymentStatus">
                        <option value="all">Thanh toán</option>
                        <option value="unpaid" ${param.paymentStatus == 'unpaid' ? 'selected' : ''}>unpaid</option>
                        <option value="paid" ${param.paymentStatus == 'paid' ? 'selected' : ''}>paid</option>
                    </select>
                    <button type="submit" class="btn btn-primary">Lọc</button>
                </form>
            </div>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Mã đơn</th>
                        <th>Khách hàng</th>
                        <th>Tổng tiền</th>
                        <th>Thanh toán</th>
                        <th>Trạng thái</th>
                        <th>Cập nhật</th>
                        <th style="text-align: center;">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty orders}">
                            <tr>
                                <td colspan="7" style="text-align: center; color: #777;">Không tìm thấy đơn hàng phù hợp.</td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="o" items="${orders}">
                                <c:choose>
                                    <c:when test="${o.orderStatus == 'pending' or o.orderStatus == 'shipping'}">
                                        <c:set var="orderBadgeClass" value="badge-pending-shipping" />
                                    </c:when>
                                    <c:when test="${o.orderStatus == 'cancelled' or o.orderStatus == 'rejected'}">
                                        <c:set var="orderBadgeClass" value="badge-cancelled-rejected" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="orderBadgeClass" value="badge-active" />
                                    </c:otherwise>
                                </c:choose>
                                <tr>
                                    <td><strong><c:out value="${o.orderCode}"/></strong></td>
                                    <td>
                                        <strong><c:out value="${o.recipientName}"/></strong> (<c:out value="${o.recipientPhone}"/>)<br>
                                        <small style="color: #6d5d53;"><c:out value="${o.shippingAddress}"/></small>
                                    </td>
                                    <td>
                                        <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                    </td>
                                    <td>
                                        <span class="badge ${o.paymentStatus == 'paid' ? 'badge-active' : 'badge-low'}">
                                            ${o.paymentStatus}
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge ${orderBadgeClass}">${o.orderStatus}</span>
                                    </td>
                                    <td>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/orders" style="display:flex; gap:6px; align-items:center;">
                                            <input type="hidden" name="id" value="${o.id}">
                                            <select name="orderStatus">
                                                <option value="pending" ${o.orderStatus == 'pending' ? 'selected' : ''}>pending</option>
                                                <option value="confirmed" ${o.orderStatus == 'confirmed' ? 'selected' : ''}>confirmed</option>
                                                <option value="shipping" ${o.orderStatus == 'shipping' ? 'selected' : ''}>shipping</option>
                                                <option value="rejected" ${o.orderStatus == 'rejected' ? 'selected' : ''}>rejected</option>
                                                <option value="preparing" ${o.orderStatus == 'preparing' ? 'selected' : ''}>preparing</option>
                                                <option value="completed" ${o.orderStatus == 'completed' ? 'selected' : ''}>completed</option>
                                                <option value="cancelled" ${o.orderStatus == 'cancelled' ? 'selected' : ''}>cancelled</option>
                                            </select>
                                            <select name="paymentStatus">
                                                <option value="unpaid" ${o.paymentStatus == 'unpaid' ? 'selected' : ''}>unpaid</option>
                                                <option value="paid" ${o.paymentStatus == 'paid' ? 'selected' : ''}>paid</option>
                                            </select>
                                            <button type="submit" class="btn btn-success btn-sm">Lưu</button>
                                        </form>
                                    </td>
                                    <td style="text-align: center; white-space: nowrap;">
                                        <a class="btn btn-warning btn-sm"
                                           href="${pageContext.request.contextPath}/admin/orders?action=edit&id=${o.id}">Sửa</a>
                                        <a class="btn btn-primary btn-sm"
                                           href="${pageContext.request.contextPath}/admin/orders?action=detail&id=${o.id}">
                                            Chi tiết
                                        </a>
                                        <a class="btn btn-invoice btn-sm"
                                           href="${pageContext.request.contextPath}/admin/orders?action=print&id=${o.id}">
                                            In hóa đơn
                                        </a>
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
            function focusOrderEdit(btn) {
                const row = btn.closest('tr');
                const orderSelect = row.querySelector('select[name="orderStatus"]');
                if (orderSelect)
                    orderSelect.focus();
            }
        </script>
    </body>
</html>