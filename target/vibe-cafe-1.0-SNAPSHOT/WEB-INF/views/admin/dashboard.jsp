<%-- 
    Document   : dashboard
    Created on : Dec 4, 2026, 11:14:23 AM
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

            <h1>Dashboard Thống Kê</h1>
            <p>Chào mừng bạn trở lại với trang quản trị Vibe Cafe!</p>

            <c:if test="${not empty dbError}">
                <div class="error-msg" style="background:#FFEBEE; color:#C62828; padding:12px; border-radius:6px; margin-bottom:16px;">
                    ${dbError}
                </div>
            </c:if>

            <div class="card-grid">
                <div class="card">
                    <h3>Đơn Hàng Mới (Pending)</h3>
                    <p style="font-size: 24px; font-weight: bold; color: #6F4E37; margin: 8px 0 0;">
                        ${newOrdersCount}
                    </p>
                </div>

                <div class="card">
                    <h3>Doanh Thu Hôm Nay</h3>
                    <p style="font-size: 24px; font-weight: bold; color: #2E7D32; margin: 8px 0 0;">
                        <fmt:formatNumber value="${todayRevenue}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                    </p>
                </div>

                <div class="card">
                    <h3>Sản Phẩm Khả Dụng</h3>
                    <p style="font-size: 24px; font-weight: bold; color: #1976D2; margin: 8px 0 0;">
                        ${activeProductsCount}
                    </p>
                </div>

                <div class="card">
                    <h3>Tồn Kho Thấp (&le; 10)</h3>
                    <p style="font-size: 24px; font-weight: bold; color: #E65100; margin: 8px 0 0;">
                        ${lowStockCount}
                    </p>
                </div>
            </div>

            <div class="panel-box" style="margin-top: 24px;">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                    <h3 style="margin:0;">Đơn Hàng Gần Đây</h3>
                    <a href="${pageContext.request.contextPath}/admin/orders" class="btn btn-primary btn-sm">Xem tất cả</a>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Mã đơn</th>
                            <th>Người nhận</th>
                            <th>Tổng tiền</th>
                            <th>Thanh toán</th>
                            <th>Trạng thái</th>
                            <th>Ngày tạo</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty recentOrders}">
                                <tr>
                                    <td colspan="6" style="text-align:center; color:#777;">Chưa có đơn hàng nào trong cơ sở dữ liệu.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="o" items="${recentOrders}">
                                    <tr>
                                        <td><strong>${o.orderCode}</strong></td>
                                        <td>${o.recipientName}</td>
                                        <td>
                                            <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                        </td>
                                        <td>${o.paymentStatus}</td>
                                        <td><span class="badge badge-active">${o.orderStatus}</span></td>
                                        <td>${o.createdAt}</td>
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