<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${not empty pageTitle ? pageTitle : 'Khách Hàng & Hỗ Trợ - Vibe Cafe Staff'}</title>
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
            .customer-meta-bar {
                display: flex;
                flex-wrap: wrap;
                gap: 14px 24px;
                padding: 12px 16px;
                background-color: #faf6f2;
                border: 1px solid #e6ddd6;
                border-radius: 8px;
                margin-bottom: 18px;
                font-size: 14px;
            }
            .ticket-create-form {
                display: grid;
                grid-template-columns: 160px 1fr 1.5fr auto;
                gap: 10px;
                align-items: center;
                margin-bottom: 18px;
            }
            .ticket-create-form input,
            .ticket-create-form select {
                padding: 8px 12px;
                border: 1px solid #d7ccc8;
                border-radius: 6px;
                font-size: 13px;
                color: #2c1e18;
                background-color: #ffffff;
                width: 100%;
            }
            .ticket-update-form {
                display: flex;
                flex-wrap: wrap;
                gap: 6px;
                align-items: center;
            }
            .ticket-update-form input,
            .ticket-update-form select {
                padding: 6px 10px;
                border: 1px solid #d7ccc8;
                border-radius: 6px;
                font-size: 12px;
                color: #2c1e18;
                background-color: #ffffff;
            }
            .section-divider-title {
                margin: 18px 0 10px 0;
                font-size: 15px;
                font-weight: 700;
                color: #3e2723;
            }
            @media (max-width: 900px) {
                .ticket-create-form {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/staff-sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/staff-header.jsp" />
            <jsp:include page="/WEB-INF/views/layout/staff-alert.jsp" />

            <h1 class="staff-heading">Tra cứu khách hàng &amp; Hỗ trợ / Khiếu nại</h1>
            <p class="staff-subtitle">Tìm kiếm khách hàng, xem lịch sử đơn hàng và tiếp nhận / xử lý phiếu hỗ trợ.</p>

            <div class="panel-box">
                <div class="panel-header">
                    <h3>Danh sách khách hàng</h3>
                    <div class="quick-actions">
                        <a href="${ctx}/staff/orders" class="btn btn-primary btn-sm">Đơn hàng</a>
                        <a href="${ctx}/staff/customers" class="btn btn-warning btn-sm">Khách hàng &amp; Hỗ trợ</a>
                    </div>
                </div>

                <form method="get" action="${ctx}/staff/customers" class="filter-bar">
                    <input type="text"
                           name="keyword"
                           value="<c:out value='${not empty param.keyword ? param.keyword : param.q}'/>"
                           placeholder="Tìm tên, email, SĐT..."
                           style="min-width: 250px;">
                    <button type="submit" class="btn btn-primary btn-sm">Tìm kiếm</button>
                    <c:if test="${not empty param.keyword or not empty param.q or not empty param.customerId}">
                        <a href="${ctx}/staff/customers" class="btn btn-warning btn-sm">Đặt lại</a>
                    </c:if>
                </form>

                <div class="table-responsive">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Họ tên</th>
                                <th>Email</th>
                                <th>SĐT</th>
                                <th>Địa chỉ mặc định</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty customers}">
                                    <c:forEach var="cUser" items="${customers}">
                                        <tr>
                                            <td><strong>${cUser.id}</strong></td>
                                            <td><strong><c:out value="${cUser.fullName}"/></strong></td>
                                            <td><c:out value="${cUser.email}"/></td>
                                            <td><c:out value="${not empty cUser.phone ? cUser.phone : '—'}"/></td>
                                            <td><c:out value="${not empty cUser.defaultAddress ? cUser.defaultAddress : '—'}"/></td>
                                            <td class="action-cell">
                                                <a href="${ctx}/staff/customers?customerId=${cUser.id}"
                                                   class="btn btn-primary btn-sm">Xem hồ sơ</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" style="text-align:center; color:#8d6e63; padding:18px;">
                                            Không tìm thấy khách hàng nào.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <c:if test="${not empty selectedCustomer}">
                <div class="panel-box">
                    <div class="panel-header">
                        <h3>Hồ sơ: <c:out value="${selectedCustomer.fullName}"/> (#${selectedCustomer.id})</h3>
                        <span class="badge ${selectedCustomer.status == 'active' ? 'badge-active' : 'badge-inactive'}">
                            <c:out value="${not empty selectedCustomer.status ? selectedCustomer.status : 'active'}"/>
                        </span>
                    </div>

                    <div class="customer-meta-bar">
                        <div><strong>Email:</strong> <c:out value="${selectedCustomer.email}"/></div>
                        <div><strong>SĐT:</strong> <c:out value="${not empty selectedCustomer.phone ? selectedCustomer.phone : '—'}"/></div>
                        <div><strong>Địa chỉ:</strong> <c:out value="${not empty selectedCustomer.defaultAddress ? selectedCustomer.defaultAddress : 'Chưa cập nhật'}"/></div>
                    </div>

                    <div class="section-divider-title">Lịch sử đơn hàng</div>
                    <div class="table-responsive">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Mã đơn</th>
                                    <th>Địa chỉ giao</th>
                                    <th>Tổng tiền</th>
                                    <th>Thanh toán</th>
                                    <th>Trạng thái</th>
                                    <th>Ngày tạo</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty customerOrders}">
                                        <c:forEach var="o" items="${customerOrders}">
                                            <tr>
                                                <td><strong><c:out value="${o.orderCode}"/></strong></td>
                                                <td><c:out value="${not empty o.shippingAddress ? o.shippingAddress : '—'}"/></td>
                                                <td>
                                                    <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                                </td>
                                                <td>
                                                    <span class="badge ${o.paymentStatus == 'paid' ? 'badge-paid' : 'badge-unpaid'}">
                                                        <c:out value="${o.paymentStatus}"/>
                                                    </span>
                                                </td>
                                                <td>
                                                    <span class="badge ${o.orderStatus == 'pending' ? 'badge-pending' : (o.orderStatus == 'cancelled' ? 'badge-cancelled' : 'badge-active')}">
                                                        <c:out value="${o.orderStatus}"/>
                                                    </span>
                                                </td>
                                                <td>${o.createdAt}</td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" style="text-align:center; color:#8d6e63; padding:14px;">
                                                Khách hàng chưa có đơn hàng nào.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <div class="section-divider-title">Hỗ trợ / Khiếu nại — Tạo phiếu mới</div>
                    <form method="post" action="${ctx}/staff/customers" class="ticket-create-form">
                        <input type="hidden" name="action" value="createSupport">
                        <input type="hidden" name="customerId" value="${selectedCustomer.id}">
                        <select name="type" required>
                            <option value="SUPPORT">Hỗ trợ</option>
                            <option value="COMPLAINT">Khiếu nại</option>
                            <option value="REFUND">Hoàn tiền / Đổi món</option>
                        </select>
                        <input type="text" name="subject" placeholder="Tiêu đề" required>
                        <input type="text" name="content" placeholder="Nội dung" required>
                        <button type="submit" class="btn btn-success btn-sm">Tạo phiếu</button>
                    </form>

                    <div class="section-divider-title">Danh sách phiếu hỗ trợ / khiếu nại</div>
                    <div class="table-responsive">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Loại</th>
                                    <th>Tiêu đề</th>
                                    <th>Nội dung</th>
                                    <th>Trạng thái</th>
                                    <th>Hướng giải quyết &amp; cập nhật</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty supportTickets}">
                                        <c:forEach var="t" items="${supportTickets}">
                                            <tr>
                                                <td><strong>#${t.id}</strong></td>
                                                <td><c:out value="${t.type}"/></td>
                                                <td><strong><c:out value="${t.subject}"/></strong></td>
                                                <td><c:out value="${t.content}"/></td>
                                                <td>
                                                    <span class="badge ${t.status == 'RESOLVED' or t.status == 'CLOSED' ? 'badge-active' : 'badge-pending'}">
                                                        <c:out value="${t.status}"/>
                                                    </span>
                                                </td>
                                                <td>
                                                    <form method="post" action="${ctx}/staff/customers" class="ticket-update-form">
                                                        <input type="hidden" name="action" value="updateSupport">
                                                        <input type="hidden" name="customerId" value="${selectedCustomer.id}">
                                                        <input type="hidden" name="supportId" value="${t.id}">
                                                        <input type="text"
                                                               name="resolution"
                                                               value="<c:out value='${t.resolution}'/>"
                                                               placeholder="Ghi chú xử lý..."
                                                               style="min-width: 160px;">
                                                        <select name="status">
                                                            <option value="OPEN" ${t.status == 'OPEN' ? 'selected' : ''}>OPEN</option>
                                                            <option value="IN_PROGRESS" ${t.status == 'IN_PROGRESS' ? 'selected' : ''}>IN_PROGRESS</option>
                                                            <option value="RESOLVED" ${t.status == 'RESOLVED' ? 'selected' : ''}>RESOLVED</option>
                                                            <option value="CLOSED" ${t.status == 'CLOSED' ? 'selected' : ''}>CLOSED</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-primary btn-sm">Lưu</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" style="text-align:center; color:#8d6e63; padding:14px;">
                                                Chưa có phiếu hỗ trợ hoặc khiếu nại nào cho khách hàng này.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:if>

            <jsp:include page="/WEB-INF/views/layout/staff-footer.jsp" />
        </div>
    </body>
</html>