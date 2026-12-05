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
        <style>
            .page-heading {
                margin: 0 0 6px 0;
                font-size: 28px;
                font-weight: 700;
                color: #2c1e18;
            }

            .page-subtitle {
                margin: 0 0 22px 0;
                font-size: 14px;
                color: #6d5d53;
            }

            .stats-grid {
                display: grid;
                grid-template-columns: repeat(4, minmax(0, 1fr));
                gap: 18px;
                margin-bottom: 24px;
            }

            .stat-card {
                background: #ffffff;
                padding: 20px 22px;
                border-radius: 10px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
                border-left: 4px solid #6F4E37;
                display: flex;
                flex-direction: column;
                gap: 10px;
            }

            .stat-label {
                font-size: 14px;
                font-weight: 600;
                color: #5d4037;
            }

            .stat-value {
                font-size: 26px;
                font-weight: 700;
                color: #2c1e18;
                line-height: 1.2;
            }

            .stat-value.text-green {
                color: #2e7d32;
            }

            .stat-value.text-blue {
                color: #1565c0;
            }

            .stat-value.text-orange {
                color: #ef6c00;
            }

            .charts-grid {
                display: grid;
                grid-template-columns: 1.6fr 1fr;
                gap: 20px;
                margin-bottom: 24px;
            }

            .chart-card {
                background: #ffffff;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
            }

            .chart-card h3 {
                margin: 0 0 14px 0;
                font-size: 16px;
                color: #2c1e18;
            }

            .chart-canvas-wrap {
                position: relative;
                height: 270px;
                width: 100%;
            }

            .panel-box {
                background: #ffffff;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
                margin-bottom: 24px;
            }

            .panel-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 14px;
            }

            .panel-header h3 {
                margin: 0;
                font-size: 16px;
                color: #2c1e18;
            }

            .data-table {
                width: 100%;
                border-collapse: collapse;
            }

            .data-table th {
                background-color: #4e342e;
                color: #ffffff;
                text-align: left;
                padding: 12px 14px;
                font-size: 13px;
                font-weight: 600;
            }

            .data-table td {
                padding: 12px 14px;
                border-bottom: 1px solid #eee6e2;
                font-size: 14px;
                color: #3e2723;
            }

            .badge {
                display: inline-block;
                padding: 3px 10px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 600;
            }

            .badge-active {
                background-color: #e8f5e9;
                color: #2e7d32;
            }

            .btn {
                display: inline-block;
                padding: 7px 14px;
                border-radius: 6px;
                text-decoration: none;
                font-size: 13px;
                font-weight: 600;
                border: none;
                cursor: pointer;
            }

            .btn-primary {
                background-color: #6F4E37;
                color: #ffffff;
            }

            .btn-sm {
                padding: 5px 12px;
                font-size: 12px;
            }

            @media (max-width: 1100px) {
                .stats-grid {
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                }
                .charts-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 600px) {
                .stats-grid {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />

            <h1 class="page-heading">Dashboard Thống Kê</h1>
            <p class="page-subtitle">Chào mừng bạn trở lại với trang quản trị Vibe Cafe!</p>

            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-label">Đơn Hàng Mới (Pending)</div>
                    <div class="stat-value">${pendingOrdersCount}</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Doanh Thu Hôm Nay</div>
                    <div class="stat-value text-green">
                        <fmt:formatNumber value="${todayRevenue}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Sản Phẩm Khả Dụng</div>
                    <div class="stat-value text-blue">${activeProductsCount}</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Tồn Kho Thấp (&le; 10)</div>
                    <div class="stat-value text-orange">${lowStockCount}</div>
                </div>
            </div>

            <div class="charts-grid">
                <div class="chart-card">
                    <h3>Doanh Thu 7 Ngày Gần Nhất (VNĐ)</h3>
                    <div class="chart-canvas-wrap">
                        <canvas id="revenue7DaysChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <h3>Số Lượng Bán Theo Danh Mục</h3>
                    <div class="chart-canvas-wrap">
                        <canvas id="categoryQtyChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="panel-box">
                <div class="panel-header">
                    <h3>Đơn Hàng Gần Đây</h3>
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
                        <c:forEach var="o" items="${recentOrders}">
                            <tr>
                                <td><strong>${o.orderCode}</strong></td>
                                <td>${o.recipientName}</td>
                                <td><fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                <td>${o.paymentStatus}</td>
                                <td><span class="badge badge-active">${o.orderStatus}</span></td>
                                <td>${o.createdAt}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
        <script>
            const revLabels = [
            <c:forEach var="entry" items="${revenue7DaysMap}" varStatus="st">
    "<c:out value='${entry.key}'/>"<c:if test="${!st.last}">,</c:if>
            </c:forEach>
            ];
            const revValues = [
            <c:forEach var="entry" items="${revenue7DaysMap}" varStatus="st">
                ${entry.value}<c:if test="${!st.last}">,</c:if>
            </c:forEach>
            ];

            const catLabels = [
            <c:forEach var="entry" items="${categoryQtyMap}" varStatus="st">
    "<c:out value='${entry.key}'/>"<c:if test="${!st.last}">,</c:if>
            </c:forEach>
            ];
            const catValues = [
            <c:forEach var="entry" items="${categoryQtyMap}" varStatus="st">
                ${entry.value}<c:if test="${!st.last}">,</c:if>
            </c:forEach>
            ];

            new Chart(document.getElementById('revenue7DaysChart'), {
                type: 'bar',
                data: {
                    labels: revLabels,
                    datasets: [{
                            label: 'Doanh thu (VNĐ)',
                            data: revValues,
                            backgroundColor: '#6F4E37',
                            borderRadius: 6
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {display: false},
                        tooltip: {
                            callbacks: {
                                label: (ctx) => Number(ctx.raw).toLocaleString('vi-VN') + ' VNĐ'
                            }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: (val) => Number(val).toLocaleString('vi-VN')
                            }
                        }
                    }
                }
            });

            new Chart(document.getElementById('categoryQtyChart'), {
                type: 'doughnut',
                data: {
                    labels: catLabels,
                    datasets: [{
                            data: catValues,
                            backgroundColor: ['#6F4E37', '#A67B5B', '#D4A373', '#3E2723', '#8D6E63'],
                            borderWidth: 2,
                            borderColor: '#ffffff'
                        }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {position: 'bottom'}
                    }
                }
            });
        </script>
    </body>
</html>