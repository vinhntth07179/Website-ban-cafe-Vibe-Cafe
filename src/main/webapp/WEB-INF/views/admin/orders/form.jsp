<%-- 
    Document   : form
    Created on : Dec 4, 2026, 8:01:52 PM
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
                <h2 style="margin:0;">Cập Nhật Đơn Hàng — ${order.orderCode}</h2>
                <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <p><strong>Người nhận:</strong> ${order.recipientName} (${order.recipientPhone}) | <strong>Địa chỉ:</strong> ${order.shippingAddress}</p>
                <form method="post" action="${pageContext.request.contextPath}/admin/orders">
                    <input type="hidden" name="id" value="${order.id}">
                    <div class="form-grid">
                        <select name="orderStatus">
                            <option value="pending" ${order.orderStatus == 'pending' ? 'selected' : ''}>pending</option>
                            <option value="confirmed" ${order.orderStatus == 'confirmed' ? 'selected' : ''}>confirmed</option>
                            <option value="shipping" ${order.orderStatus == 'shipping' ? 'selected' : ''}>shipping</option>
                            <option value="rejected" ${o.orderStatus == 'rejected' ? 'selected' : ''}>rejected</option>
                            <option value="preparing" ${o.orderStatus == 'preparing' ? 'selected' : ''}>preparing</option>
                            <option value="completed" ${order.orderStatus == 'completed' ? 'selected' : ''}>completed</option>
                            <option value="cancelled" ${order.orderStatus == 'cancelled' ? 'selected' : ''}>cancelled</option>
                        </select>
                        <select name="paymentStatus">
                            <option value="unpaid" ${order.paymentStatus == 'unpaid' ? 'selected' : ''}>unpaid</option>
                            <option value="paid" ${order.paymentStatus == 'paid' ? 'selected' : ''}>paid</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Lưu Trạng Thái Đơn</button>
                </form>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>
    </body>
</html>