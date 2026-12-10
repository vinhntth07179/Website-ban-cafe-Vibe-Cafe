<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${not empty pageTitle ? pageTitle : 'Chi Tiết Đơn Hàng - Vibe Cafe Staff'}</title>
        <link rel="stylesheet" href="${ctx}/assets/css/staff.css">
        <link rel="stylesheet" href="${ctx}/assets/css/staff/staff-modules.css">
        <style>
            .main-content {
                margin-left: 245px !important;
            }
            @media (max-width: 900px) {
                .main-content {
                    margin-left: 0 !important;
                }
            }
            .detail-top-meta {
                display: flex;
                flex-wrap: wrap;
                justify-content: space-between;
                align-items: center;
                gap: 12px;
                margin-bottom: 16px;
            }
            .detail-badges {
                display: flex;
                flex-wrap: wrap;
                gap: 8px;
                align-items: center;
            }
            .order-info-grid {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 14px 24px;
                padding: 14px 16px;
                background-color: #faf6f2;
                border: 1px solid #e6ddd6;
                border-radius: 8px;
                margin-bottom: 18px;
                font-size: 14px;
            }
            .order-info-label {
                font-size: 12px;
                font-weight: 600;
                color: #6d5d53;
                margin-bottom: 3px;
            }
            .order-info-value {
                color: #2c1e18;
                font-weight: 600;
            }
            .action-toolbar-box {
                display: flex;
                flex-direction: column;
                gap: 12px;
                padding: 14px 16px;
                background-color: #fffdfb;
                border: 1px solid #e0d4cb;
                border-radius: 8px;
                margin-bottom: 10px;
            }
            .action-row {
                display: flex;
                flex-wrap: wrap;
                gap: 8px;
                align-items: center;
            }
            .action-row input[type="text"],
            .action-row select {
                padding: 7px 10px;
                border: 1px solid #d7ccc8;
                border-radius: 6px;
                font-size: 13px;
                color: #2c1e18;
                background-color: #ffffff;
            }
            .summary-box {
                margin-top: 14px;
                display: flex;
                justify-content: flex-end;
            }
            .summary-table {
                width: 340px;
                max-width: 100%;
                border-collapse: collapse;
                font-size: 14px;
            }
            .summary-table td {
                padding: 6px 10px;
                border-bottom: 1px dashed #e6ddd6;
            }
            .summary-table tr.total-row td {
                border-bottom: none;
                border-top: 2px solid #6f4e37;
                font-size: 15px;
                font-weight: 700;
                color: #3e2723;
                padding-top: 10px;
            }
            @media (max-width: 768px) {
                .order-info-grid {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/staff-sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/staff-header.jsp" />

            <h1 class="staff-heading">Chi tiết đơn hàng</h1>
            <p class="staff-subtitle">Xem thông tin giao hàng, danh sách món, lịch sử trạng thái và xử lý đơn.</p>

            <c:choose>
                <c:when test="${not empty order}">
                    <div class="panel-box">
                        <div class="panel-header">
                            <h3>Mã đơn: <c:out value="${order.orderCode}"/> (#${order.id})</h3>
                            <div class="quick-actions">
                                <a href="${ctx}/staff/orders" class="btn btn-warning btn-sm">Quay lại danh sách</a>
                                <a href="${ctx}/staff/orders?view=invoice&id=${order.id}" class="btn btn-primary btn-sm">Xem hóa đơn</a>
                            </div>
                        </div>

                        <div class="detail-top-meta">
                            <div class="detail-badges">
                                <span class="badge ${order.orderStatus == 'pending' ? 'badge-pending' : (order.orderStatus == 'cancelled' or order.orderStatus == 'rejected' ? 'badge-cancelled' : 'badge-active')}">
                                    Trạng thái đơn: <c:out value="${order.orderStatus}"/>
                                </span>
                                <span class="badge ${order.paymentStatus == 'paid' ? 'badge-paid' : 'badge-unpaid'}">
                                    Thanh toán: <c:out value="${order.paymentMethod}"/> (<c:out value="${order.paymentStatus}"/>)
                                </span>
                            </div>
                            <div style="font-size: 13px; color: #6d5d53;">
                                Ngày tạo: <strong><fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm" /></strong>
                            </div>
                        </div>

                        <div class="order-info-grid">
                            <div>
                                <div class="order-info-label">Khách hàng</div>
                                <div class="order-info-value">
                                    <c:out value="${order.customerName}"/>
                                    <c:if test="${not empty order.customerPhone}"> (<c:out value="${order.customerPhone}"/>)</c:if>
                                    </div>
                                </div>
                                <div>
                                    <div class="order-info-label">Người nhận hàng</div>
                                    <div class="order-info-value">
                                    <c:out value="${not empty order.recipientName ? order.recipientName : order.customerName}"/>
                                    <c:if test="${not empty order.recipientPhone}"> — <c:out value="${order.recipientPhone}"/></c:if>
                                    </div>
                                </div>
                                <div>
                                    <div class="order-info-label">Email khách hàng</div>
                                    <div class="order-info-value">
                                    <c:out value="${not empty order.customerEmail ? order.customerEmail : '—'}"/>
                                </div>
                            </div>
                            <div>
                                <div class="order-info-label">Mã giao dịch / Thời gian thanh toán</div>
                                <div class="order-info-value">
                                    <c:out value="${not empty order.transactionCode ? order.transactionCode : 'Chưa có mã GD'}"/>
                                    <c:if test="${not empty order.paidAt}">
                                        — <fmt:formatDate value="${order.paidAt}" pattern="dd/MM/yyyy HH:mm" />
                                    </c:if>
                                </div>
                            </div>
                            <div style="grid-column: 1 / -1;">
                                <div class="order-info-label">Địa chỉ giao hàng</div>
                                <div class="order-info-value">
                                    <c:out value="${not empty order.shippingAddress ? order.shippingAddress : '—'}"/>
                                </div>
                            </div>
                            <c:if test="${not empty order.note}">
                                <div style="grid-column: 1 / -1;">
                                    <div class="order-info-label">Ghi chú đơn hàng</div>
                                    <div class="order-info-value"><c:out value="${order.note}"/></div>
                                </div>
                            </c:if>
                        </div>

                        <div class="action-toolbar-box">
                            <div class="action-row">
                                <c:if test="${order.orderStatus == 'pending'}">
                                    <form method="post" action="${ctx}/staff/orders" style="margin:0;">
                                        <input type="hidden" name="action" value="confirm">
                                        <input type="hidden" name="orderId" value="${order.id}">
                                        <button type="submit" class="btn btn-success btn-sm">Xác nhận đơn</button>
                                    </form>
                                </c:if>

                                <form method="post" action="${ctx}/staff/orders" class="action-row" style="margin:0;">
                                    <input type="hidden" name="action" value="status">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <select name="newStatus">
                                        <option value="pending" ${order.orderStatus == 'pending' ? 'selected' : ''}>pending</option>
                                        <option value="confirmed" ${order.orderStatus == 'confirmed' ? 'selected' : ''}>confirmed</option>
                                        <option value="preparing" ${order.orderStatus == 'preparing' ? 'selected' : ''}>preparing</option>
                                        <option value="shipping" ${order.orderStatus == 'shipping' ? 'selected' : ''}>shipping</option>
                                        <option value="completed" ${order.orderStatus == 'completed' ? 'selected' : ''}>completed</option>
                                        <option value="cancelled" ${order.orderStatus == 'cancelled' ? 'selected' : ''}>cancelled</option>
                                        <option value="rejected" ${order.orderStatus == 'rejected' ? 'selected' : ''}>rejected</option>
                                    </select>
                                    <button type="submit" class="btn btn-primary btn-sm">Đổi trạng thái</button>
                                </form>

                                <c:if test="${order.paymentStatus != 'paid'}">
                                    <form method="post" action="${ctx}/staff/orders" class="action-row" style="margin:0;">
                                        <input type="hidden" name="action" value="confirmPayment">
                                        <input type="hidden" name="orderId" value="${order.id}">
                                        <input type="text" name="transactionCode" placeholder="Mã giao dịch..." style="width: 150px;">
                                        <button type="submit" class="btn btn-success btn-sm">Xác nhận đã thanh toán</button>
                                    </form>
                                </c:if>
                            </div>

                            <form method="post" action="${ctx}/staff/orders" class="action-row" style="margin:0;">
                                <input type="hidden" name="orderId" value="${order.id}">
                                <input type="text" name="reason" placeholder="Lý do từ chối hoặc hủy đơn..." style="min-width: 240px;">
                                <button type="submit" name="action" value="reject" class="btn btn-warning btn-sm">Từ chối</button>
                                <button type="submit" name="action" value="cancel" class="btn btn-danger btn-sm">Hủy đơn</button>
                            </form>
                        </div>
                    </div>

                    <div class="panel-box">
                        <div class="panel-header">
                            <h3>Danh sách sản phẩm trong đơn</h3>
                        </div>
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Sản phẩm</th>
                                        <th>Biến thể / SKU</th>
                                        <th>Đơn giá</th>
                                        <th>SL</th>
                                        <th>Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty order.items}">
                                            <c:forEach var="item" items="${order.items}">
                                                <tr>
                                                    <td><strong><c:out value="${item.productName}"/></strong></td>
                                                    <td>
                                                        <c:out value="${not empty item.variantName ? item.variantName : '—'}"/>
                                                        <c:if test="${not empty item.sku}"> (<c:out value="${item.sku}"/>)</c:if>
                                                        </td>
                                                        <td><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                                    <td>${item.quantity}</td>
                                                    <td><strong><fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong></td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="5" style="text-align:center; color:#8d6e63; padding:16px;">
                                                    Không có chi tiết sản phẩm.
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>

                        <div class="summary-box">
                            <table class="summary-table">
                                <c:if test="${not empty order.subtotal}">
                                    <tr>
                                        <td>Tạm tính</td>
                                        <td style="text-align:right;"><fmt:formatNumber value="${order.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                    </tr>
                                </c:if>
                                <c:if test="${not empty order.discountAmount}">
                                    <tr>
                                        <td>Giảm giá</td>
                                        <td style="text-align:right;">-<fmt:formatNumber value="${order.discountAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                    </tr>
                                </c:if>
                                <c:if test="${not empty order.shippingFee}">
                                    <tr>
                                        <td>Phí vận chuyển</td>
                                        <td style="text-align:right;"><fmt:formatNumber value="${order.shippingFee}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                    </tr>
                                </c:if>
                                <tr class="total-row">
                                    <td>Tổng thanh toán</td>
                                    <td style="text-align:right;"><fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                </tr>
                            </table>
                        </div>
                    </div>

                    <div class="panel-box">
                        <div class="panel-header">
                            <h3>Lịch sử xử lý đơn hàng</h3>
                        </div>
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Thời gian</th>
                                        <th>Từ</th>
                                        <th>Sang</th>
                                        <th>Nhân viên</th>
                                        <th>Ghi chú</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty order.logs}">
                                            <c:forEach var="log" items="${order.logs}">
                                                <tr>
                                                    <td><fmt:formatDate value="${log.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>
                                                    <td><c:out value="${not empty log.oldStatus ? log.oldStatus : '—'}"/></td>
                                                    <td><strong><c:out value="${log.newStatus}"/></strong></td>
                                                    <td><c:out value="${not empty log.staffName ? log.staffName : 'Hệ thống'}"/></td>
                                                    <td><c:out value="${not empty log.note ? log.note : '—'}"/></td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="5" style="text-align:center; color:#8d6e63; padding:16px;">
                                                    Chưa có lịch sử cập nhật trạng thái.
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="panel-box">
                        <div class="panel-header">
                            <h3>Không tìm thấy đơn hàng</h3>
                            <a href="${ctx}/staff/orders" class="btn btn-primary btn-sm">Quay lại danh sách</a>
                        </div>
                        <p style="margin:0; color:#6d5d53;">Đơn hàng không tồn tại hoặc đã bị xóa.</p>
                    </div>
                </c:otherwise>
            </c:choose>

            <jsp:include page="/WEB-INF/views/layout/staff-footer.jsp" />
        </div>
    </body>
</html>