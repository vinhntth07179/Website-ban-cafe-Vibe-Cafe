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
            .main-content .page-heading {
                margin: 0 0 6px 0 !important;
                font-size: 28px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
            }

            .main-content .page-subtitle {
                margin: 0 0 22px 0 !important;
                font-size: 14px !important;
                color: #6d5d53 !important;
            }

            .main-content .stats-grid {
                display: grid !important;
                grid-template-columns: repeat(4, minmax(0, 1fr)) !important;
                gap: 18px !important;
                margin-bottom: 24px !important;
            }

            .main-content .stat-card {
                background: #ffffff !important;
                padding: 20px 22px !important;
                border-radius: 10px !important;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06) !important;
                border-left: 4px solid #6F4E37 !important;
                display: flex !important;
                flex-direction: column !important;
                justify-content: space-between !important;
                gap: 10px !important;
                min-width: 0 !important;
            }

            .main-content .stat-label {
                font-size: 14px !important;
                font-weight: 600 !important;
                color: #5d4037 !important;
                line-height: 1.4 !important;
            }

            .main-content .stat-value {
                font-size: 26px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
                line-height: 1.2 !important;
            }

            .main-content .stat-value.text-green {
                color: #2e7d32 !important;
            }

            .main-content .stat-value.text-blue {
                color: #1565c0 !important;
            }

            .main-content .stat-value.text-orange {
                color: #ef6c00 !important;
            }

            .main-content .charts-grid {
                display: grid !important;
                grid-template-columns: 1.6fr 1fr !important;
                gap: 20px !important;
                margin-bottom: 24px !important;
            }

            .main-content .chart-card {
                background: #ffffff !important;
                padding: 20px !important;
                border-radius: 10px !important;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06) !important;
                min-width: 0 !important;
            }

            .main-content .chart-card h3 {
                margin: 0 0 14px 0 !important;
                font-size: 16px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
            }

            .main-content .chart-canvas-wrap {
                position: relative !important;
                height: 270px !important;
                width: 100% !important;
            }

            .main-content .panel-box {
                background: #ffffff !important;
                padding: 20px !important;
                border-radius: 10px !important;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06) !important;
                margin-bottom: 24px !important;
            }

            .main-content .panel-header {
                display: flex !important;
                flex-direction: row !important;
                justify-content: space-between !important;
                align-items: center !important;
                margin-bottom: 16px !important;
                gap: 12px !important;
            }

            .main-content .panel-header h3 {
                margin: 0 !important;
                font-size: 17px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
            }

            .main-content .data-table {
                width: 100% !important;
                border-collapse: collapse !important;
            }

            .main-content .data-table th {
                background-color: #4e342e !important;
                color: #ffffff !important;
                text-align: left !important;
                padding: 12px 14px !important;
                font-size: 13px !important;
                font-weight: 600 !important;
            }

            .main-content .data-table td {
                padding: 12px 14px !important;
                border-bottom: 1px solid #eee6e2 !important;
                font-size: 14px !important;
                color: #3e2723 !important;
            }

            .main-content .badge {
                display: inline-block !important;
                padding: 3px 10px !important;
                border-radius: 12px !important;
                font-size: 12px !important;
                font-weight: 600 !important;
            }

            .main-content .badge-active {
                background-color: #e8f5e9 !important;
                color: #2e7d32 !important;
            }

            .main-content .btn {
                display: inline-block !important;
                padding: 7px 14px !important;
                border-radius: 6px !important;
                text-decoration: none !important;
                font-size: 13px !important;
                font-weight: 600 !important;
                border: none !important;
                cursor: pointer !important;
                white-space: nowrap !important;
            }

            .main-content .btn-primary {
                background-color: #6F4E37 !important;
                color: #ffffff !important;
            }

            .main-content .btn-sm {
                padding: 6px 12px !important;
                font-size: 12px !important;
            }

            @media (max-width: 1100px) {
                .main-content .stats-grid {
                    grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
                }
                .main-content .charts-grid {
                    grid-template-columns: 1fr !important;
                }
            }

            @media (max-width: 600px) {
                .main-content .stats-grid {
                    grid-template-columns: 1fr !important;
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

            <style>
                .admin-filter-bar {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 10px 12px;
                    align-items: flex-end;
                    padding: 14px 16px;
                    margin-bottom: 18px;
                    background: #ffffff;
                    border: 1px solid #e8ded6;
                    border-radius: 10px;
                    box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                }
                .filter-group {
                    display: flex;
                    flex-direction: column;
                    gap: 4px;
                }
                .filter-group label {
                    font-size: 12px;
                    font-weight: 700;
                    color: #4e342e;
                }
                .filter-group input,
                .filter-group select {
                    padding: 7px 11px;
                    border: 1px solid #d7ccc8;
                    border-radius: 6px;
                    font-size: 13px;
                    color: #2c1e18;
                    background: #faf6f2;
                }
                .filter-actions {
                    display: flex;
                    gap: 8px;
                    align-items: center;
                }
            </style>

            <form method="get" action="${pageContext.request.contextPath}/admin/dashboard" class="admin-filter-bar">
                <div class="filter-group">
                    <label for="filterMode">Kiểu lọc</label>
                    <select id="filterMode" name="period">
                        <option value="range" ${param.period == 'range' ? 'selected' : ''}>Khoảng thời gian</option>
                        <option value="month" ${param.period == 'month' ? 'selected' : ''}>Theo tháng</option>
                        <option value="year" ${param.period == 'year' ? 'selected' : ''}>Theo năm</option>
                    </select>
                </div>

                <div class="filter-group">
                    <label for="fromDate">Từ ngày</label>
                    <input type="date" id="fromDate" name="fromDate" value="<c:out value='${param.fromDate}'/>">
                </div>

                <div class="filter-group">
                    <label for="toDate">Đến ngày</label>
                    <input type="date" id="toDate" name="toDate" value="<c:out value='${param.toDate}'/>">
                </div>

                <div class="filter-group">
                    <label for="filterMonth">Tháng</label>
                    <select id="filterMonth" name="month">
                        <option value="">-- Tất cả tháng --</option>
                        <c:forEach var="m" begin="1" end="12">
                            <option value="${m}" ${param.month == m ? 'selected' : ''}>Tháng ${m}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="filter-group">
                    <label for="filterYear">Năm</label>
                    <select id="filterYear" name="year">
                        <option value="">-- Tất cả năm --</option>
                        <c:forEach var="y" begin="2026" end="2036">
                            <option value="${y}" ${param.year == y ? 'selected' : ''}>${y}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="filter-actions">
                    <button type="submit" class="btn btn-primary btn-sm">Lọc thống kê</button>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-warning btn-sm">Đặt lại</a>
                </div>
            </form>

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

        <script>
            (function () {
                const periodSelect = document.getElementById('filterMode');
                const fromInput = document.getElementById('fromDate');
                const toInput = document.getElementById('toDate');
                const monthSelect = document.getElementById('filterMonth');
                const yearSelect = document.getElementById('filterYear');

                function syncFilterInputs() {
                    const mode = periodSelect ? periodSelect.value : 'range';
                    if (fromInput && toInput && monthSelect && yearSelect) {
                        const isRange = mode === 'range';
                        const isMonth = mode === 'month';
                        const isYear = mode === 'year';

                        fromInput.disabled = !isRange;
                        toInput.disabled = !isRange;
                        monthSelect.disabled = !isMonth;
                        yearSelect.disabled = !(isMonth || isYear);
                    }
                }

                if (periodSelect) {
                    periodSelect.addEventListener('change', syncFilterInputs);
                    syncFilterInputs();
                }
            })();
        </script>

    </body>
</html>