<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${not empty pageTitle ? pageTitle : 'Quản Lý Đơn Hàng - Vibe Cafe Staff'}</title>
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
            .order-filter-grid {
                display: flex;
                flex-wrap: wrap;
                gap: 10px;
                align-items: center;
                margin-bottom: 18px;
            }
            .order-filter-grid input,
            .order-filter-grid select {
                padding: 8px 12px;
                border: 1px solid #d7ccc8;
                border-radius: 6px;
                font-size: 13px;
                color: #2c1e18;
                background-color: #ffffff;
            }
            .order-action-stack {
                display: flex;
                flex-direction: column;
                gap: 6px;
                min-width: 170px;
            }
            .order-action-links {
                display: flex;
                gap: 8px;
                align-items: center;
                font-size: 12px;
            }
            .order-action-links a {
                color: #6f4e37;
                font-weight: 600;
                text-decoration: none;
            }
            .order-action-links a:hover {
                text-decoration: underline;
            }
            .order-inline-form {
                display: flex;
                gap: 5px;
                align-items: center;
                margin: 0;
            }
            .order-inline-form select,
            .order-inline-form input {
                padding: 5px 8px;
                border: 1px solid #d7ccc8;
                border-radius: 6px;
                font-size: 12px;
                color: #2c1e18;
                background-color: #ffffff;
            }
            .sub-text {
                display: block;
                font-size: 12px;
                color: #795548;
                margin-top: 2px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/staff-sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/staff-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/staff-alert.jsp" />

            <h1 class="staff-heading">Quản lý đơn hàng</h1>
            <p class="staff-subtitle">Tra cứu đơn hàng, xác nhận đơn, cập nhật trạng thái và xác nhận thanh toán.</p>

            <div class="panel-box">
                <div class="panel-header">
                    <h3>Danh sách đơn hàng</h3>
                    <div class="quick-actions">
                        <a href="${ctx}/staff/dashboard" class="btn btn-warning btn-sm">Dashboard</a>
                        <a href="${ctx}/staff/customers" class="btn btn-primary btn-sm">Khách hàng &amp; Hỗ trợ</a>
                    </div>
                </div>

                <form method="get" action="${ctx}/staff/orders" class="order-filter-grid">
                    <input type="text"
                           name="keyword"
                           value="<c:out value='${param.keyword}'/>"
                           placeholder="Mã đơn, tên khách/nhận, SĐT..."
                           style="min-width: 220px;">

                    <select name="status">
                        <option value="">-- Tất cả trạng thái --</option>
                        <option value="pending" ${param.status == 'pending' ? 'selected' : ''}>pending</option>
                        <option value="confirmed" ${param.status == 'confirmed' ? 'selected' : ''}>confirmed</option>
                        <option value="preparing" ${param.status == 'preparing' ? 'selected' : ''}>preparing</option>
                        <option value="shipping" ${param.status == 'shipping' ? 'selected' : ''}>shipping</option>
                        <option value="completed" ${param.status == 'completed' ? 'selected' : ''}>completed</option>
                        <option value="cancelled" ${param.status == 'cancelled' ? 'selected' : ''}>cancelled</option>
                        <option value="rejected" ${param.status == 'rejected' ? 'selected' : ''}>rejected</option>
                    </select>

                    <input type="date"
                           name="date"
                           value="<c:out value='${param.date}'/>">

                    <select name="paymentMethod">
                        <option value="">-- Thanh toán --</option>
                        <option value="COD" ${param.paymentMethod == 'COD' ? 'selected' : ''}>COD</option>
                        <option value="BANKING" ${param.paymentMethod == 'BANKING' ? 'selected' : ''}>BANKING</option>
                        <option value="MOMO" ${param.paymentMethod == 'MOMO' ? 'selected' : ''}>MOMO</option>
                        <option value="VNPAY" ${param.paymentMethod == 'VNPAY' ? 'selected' : ''}>VNPAY</option>
                        <option value="ZALOPAY" ${param.paymentMethod == 'VNPAY' ? 'selected' : ''}>VNPAY</option>
                    </select>

                    <button type="submit" class="btn btn-primary btn-sm">Lọc</button>
                    <c:if test="${not empty param.keyword or not empty param.status or not empty param.date or not empty param.paymentMethod}">
                        <a href="${ctx}/staff/orders" class="btn btn-warning btn-sm">Đặt lại</a>
                    </c:if>
                </form>

                <div class="table-responsive">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Mã đơn</th>
                                <th>Khách hàng / Người nhận</th>
                                <th>SĐT</th>
                                <th>Tổng tiền</th>
                                <th>Thanh toán</th>
                                <th>Trạng thái</th>
                                <th>Ngày tạo</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty orders}">
                                    <c:forEach var="o" items="${orders}">
                                        <tr>
                                            <td>
                                                <strong><c:out value="${o.orderCode}"/></strong>
                                                <span class="sub-text">#${o.id}</span>
                                            </td>
                                            <td>
                                                <strong><c:out value="${o.customerName}"/></strong>
                                                <c:if test="${not empty o.recipientName}">
                                                    <span class="sub-text">Nhận: <c:out value="${o.recipientName}"/></span>
                                                </c:if>
                                            </td>
                                            <td>
                                                <c:out value="${not empty o.recipientPhone ? o.recipientPhone : o.customerPhone}"/>
                                            </td>
                                            <td>
                                                <strong>
                                                    <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                                </strong>
                                            </td>
                                            <td>
                                                <span class="badge ${o.paymentStatus == 'paid' ? 'badge-paid' : 'badge-unpaid'}">
                                                    <c:out value="${o.paymentMethod}"/> - <c:out value="${o.paymentStatus}"/>
                                                </span>
                                                <c:if test="${o.paymentStatus != 'paid'}">
                                                    <form method="post" action="${ctx}/staff/orders" class="order-inline-form" style="margin-top: 6px;">
                                                        <input type="hidden" name="action" value="confirmPayment">
                                                        <input type="hidden" name="orderId" value="${o.id}">
                                                        <input type="text" name="transactionCode" placeholder="Mã GD (tuỳ chọn)" style="width: 110px;">
                                                        <button type="submit" class="btn btn-success btn-sm">Xác nhận TT</button>
                                                    </form>
                                                </c:if>
                                            </td>
                                            <td>
                                                <span class="badge ${o.orderStatus == 'pending' ? 'badge-pending' : (o.orderStatus == 'cancelled' or o.orderStatus == 'rejected' ? 'badge-cancelled' : 'badge-active')}">
                                                    <c:out value="${o.orderStatus}"/>
                                                </span>
                                            </td>
                                            <td>
                                                <fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                            </td>
                                            <td class="action-cell">
                                                <div class="order-action-stack">
                                                    <div class="order-action-links">
                                                        <a href="${ctx}/staff/orders?view=detail&id=${o.id}">Chi tiết</a>
                                                        <span>|</span>
                                                        <a href="${ctx}/staff/orders?view=invoice&id=${o.id}">Hóa đơn</a>
                                                    </div>

                                                    <form method="post" action="${ctx}/staff/orders" class="order-inline-form">
                                                        <input type="hidden" name="action" value="status">
                                                        <input type="hidden" name="orderId" value="${o.id}">
                                                        <select name="newStatus">
                                                            <option value="pending" ${o.orderStatus == 'pending' ? 'selected' : ''}>pending</option>
                                                            <option value="confirmed" ${o.orderStatus == 'confirmed' ? 'selected' : ''}>confirmed</option>
                                                            <option value="preparing" ${o.orderStatus == 'preparing' ? 'selected' : ''}>preparing</option>
                                                            <option value="shipping" ${o.orderStatus == 'shipping' ? 'selected' : ''}>shipping</option>
                                                            <option value="completed" ${o.orderStatus == 'completed' ? 'selected' : ''}>completed</option>
                                                            <option value="cancelled" ${o.orderStatus == 'cancelled' ? 'selected' : ''}>cancelled</option>
                                                            <option value="rejected" ${o.orderStatus == 'rejected' ? 'selected' : ''}>rejected</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-primary btn-sm">Lưu</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="8" style="text-align:center; color:#8d6e63; padding:18px;">
                                            Không có đơn hàng nào phù hợp.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <jsp:include page="/WEB-INF/views/layout/staff-footer.jsp" />
        </div>
    </body>
</html>