<%-- 
    Document   : detail
    Created on : Dec 4, 2026, 4:19:43 PM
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
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />

            <c:choose>
                <c:when test="${order.orderStatus == 'pending' or order.orderStatus == 'shipping'}">
                    <c:set var="detailOrderBadgeClass" value="badge-pending-shipping" />
                </c:when>
                <c:when test="${order.orderStatus == 'cancelled' or order.orderStatus == 'rejected'}">
                    <c:set var="detailOrderBadgeClass" value="badge-cancelled-rejected" />
                </c:when>
                <c:otherwise>
                    <c:set var="detailOrderBadgeClass" value="badge-active" />
                </c:otherwise>
            </c:choose>

            <div class="toolbar">
                <div>
                    <h2 style="margin:0;">Đơn hàng: <c:out value="${order.orderCode}"/></h2>
                    <small style="color:#6d5d53;">Ngày đặt: ${order.createdAt}</small>
                </div>
                <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-primary">Quay lại danh sách</a>
            </div>

            <div class="panel-box">
                <h3>Thông Tin Nhận Hàng &amp; Trạng Thái</h3>
                <div class="form-grid" style="margin-bottom:14px;">
                    <div><strong>Người nhận:</strong> <c:out value="${order.recipientName}"/></div>
                    <div><strong>Số điện thoại:</strong> <c:out value="${order.recipientPhone}"/></div>
                    <div><strong>Trạng thái đơn:</strong> <span class="badge ${detailOrderBadgeClass}">${order.orderStatus}</span></div>
                    <div>
                        <strong>Thanh toán:</strong>
                        <span class="badge ${order.paymentStatus == 'paid' ? 'badge-active' : 'badge-low'}">${order.paymentStatus}</span>
                    </div>
                </div>
                <div style="margin-bottom:10px;"><strong>Địa chỉ giao hàng:</strong> <c:out value="${order.shippingAddress}"/></div>
                <c:if test="${not empty order.note}">
                    <div style="margin-bottom:14px;"><strong>Ghi chú:</strong> <c:out value="${order.note}"/></div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/admin/orders" style="display:flex; flex-wrap:wrap; gap:8px; align-items:center;">
                    <input type="hidden" name="id" value="${order.id}">
                    <input type="hidden" name="redirectTo" value="detail">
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
                    <button type="submit" class="btn btn-success btn-sm">Cập nhật trạng thái</button>
                </form>
            </div>

            <div class="panel-box">
                <h3>Danh Sách Sản Phẩm Trong Đơn Hàng</h3>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>SKU</th>
                            <th>Tên sản phẩm</th>
                            <th>Biến thể</th>
                            <th>Đơn giá</th>
                            <th>Số lượng</th>
                            <th>Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty orderItems}">
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#777;">Đơn hàng chưa có chi tiết sản phẩm.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="item" items="${orderItems}" varStatus="st">
                                    <tr>
                                        <td>${st.index + 1}</td>
                                        <td><strong><c:out value="${item.sku}"/></strong></td>
                                        <td><c:out value="${item.productName}"/></td>
                                        <td><c:out value="${item.variantName}"/></td>
                                        <td><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                        <td>${item.quantity}</td>
                                        <td><strong><fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>

                <div style="margin-top:16px; text-align:right; font-size:14px; line-height:1.8;">
                    <div>Tạm tính: <strong><fmt:formatNumber value="${order.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></div>
                    <div>Giảm giá: <strong><fmt:formatNumber value="${order.discountAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></div>
                    <div>Phí vận chuyển: <strong><fmt:formatNumber value="${order.shippingFee}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></div>
                    <div style="font-size:16px; color:#6F4E37;">
                        Tổng thanh toán: <strong><fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong>
                    </div>
                </div>
            </div>
            <div class="panel-box">
                <h3>Thông Tin Thanh Toán</h3>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Phương thức</th>
                            <th>Mã giao dịch</th>
                            <th>Số tiền</th>
                            <th>Trạng thái</th>
                            <th>Thời gian thanh toán</th>
                            <th>Ngày tạo</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty payments}">
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#777;">Chưa có bản ghi thanh toán nào cho đơn hàng này.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="p" items="${payments}" varStatus="st">
                                    <tr>
                                        <td>${st.index + 1}</td>
                                        <td><strong><c:out value="${p.paymentMethod}"/></strong></td>
                                        <td>${not empty p.transactionCode ? p.transactionCode : '-'}</td>
                                        <td><strong><fmt:formatNumber value="${p.amount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></td>
                                        <td>
                                            <span class="badge ${p.paymentStatus == 'paid' ? 'badge-active' : 'badge-low'}">
                                                ${p.paymentStatus}
                                            </span>
                                        </td>
                                        <td>${not empty p.paidAt ? p.paidAt : 'Chưa thanh toán'}</td>
                                        <td>${p.createdAt}</td>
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