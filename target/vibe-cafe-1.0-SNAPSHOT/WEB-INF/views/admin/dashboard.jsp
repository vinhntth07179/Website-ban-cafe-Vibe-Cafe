<%-- 
    Document   : dashboard
    Created on : Dec 4, 2026, 11:14:23 AM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${not empty pageTitle ? pageTitle : 'Dashboard Thống Kê - Vibe Cafe Admin'}</title>
        <link rel="stylesheet" href="${ctx}/assets/css/admin.css">
        <link rel="stylesheet" href="${ctx}/assets/css/admin/admin-modules.css">
        <style>
            .main-content {
                margin-left: 245px;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            .dashboard-page-head {
                margin-bottom: 16px;
            }

            .dashboard-page-head h1 {
                margin: 0 0 4px;
                font-size: 24px;
                color: #2c1e18;
            }

            .dashboard-page-head p {
                margin: 0;
                font-size: 13.5px;
                color: #7a685d;
            }

            /* 1. Thanh bộ lọc ngang */
            .admin-filter-card {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 16px 18px;
                margin-bottom: 18px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
            }

            .filter-top-bar {
                display: flex;
                flex-wrap: wrap;
                justify-content: space-between;
                align-items: center;
                gap: 10px;
                margin-bottom: 14px;
                padding-bottom: 10px;
                border-bottom: 1px dashed #ece3dc;
            }

            .filter-title {
                margin: 0;
                font-size: 14px;
                font-weight: 700;
                color: #3e2723;
            }

            .quick-presets {
                display: flex;
                flex-wrap: wrap;
                gap: 6px;
            }

            .preset-chip {
                border: 1px solid #d7ccc8;
                background: #faf6f2;
                color: #4e342e;
                border-radius: 999px;
                padding: 4px 11px;
                font-size: 12px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.15s ease;
            }

            .preset-chip:hover {
                background: #6f4e37;
                color: #ffffff;
                border-color: #6f4e37;
            }

            .admin-filter-grid {
                display: grid;
                grid-template-columns: repeat(5, minmax(0, 1fr)) auto;
                gap: 12px;
                align-items: end;
            }

            .filter-field {
                display: flex;
                flex-direction: column;
                gap: 5px;
                min-width: 0;
            }

            .filter-field label {
                font-size: 12px;
                font-weight: 700;
                color: #3e2723;
                white-space: nowrap;
            }

            .filter-field select,
            .filter-field input[type="date"] {
                height: 36px;
                padding: 6px 8px;
                border: 1px solid #d7ccc8;
                border-radius: 7px;
                background: #ffffff;
                color: #2c1e18;
                font-size: 12.5px;
                width: 100%;
                min-width: 0;
            }

            .filter-field.is-dimmed {
                opacity: 0.55;
            }

            .filter-btn-group {
                display: flex;
                gap: 8px;
                align-items: center;
                white-space: nowrap;
            }

            @media (max-width: 1200px) {
                .admin-filter-grid {
                    grid-template-columns: repeat(3, minmax(0, 1fr));
                }
                .filter-btn-group {
                    grid-column: 1 / -1;
                    justify-content: flex-end;
                }
            }

            @media (max-width: 680px) {
                .admin-filter-grid {
                    grid-template-columns: 1fr;
                }
            }
            .admin-filter-card .admin-filter-grid {
                display: flex !important;
                flex-wrap: wrap !important;
                align-items: flex-end !important;
                gap: 12px 14px !important;
                width: 100% !important;
            }

            .admin-filter-card .filter-field {
                display: flex !important;
                flex-direction: column !important;
                gap: 5px !important;
                flex: 1 1 175px !important;
                min-width: 155px !important;
                max-width: 240px !important;
                margin: 0 !important;
            }

            .admin-filter-card .filter-field label {
                font-size: 12px !important;
                font-weight: 700 !important;
                color: #3e2723 !important;
                white-space: nowrap !important;
                margin: 0 !important;
            }

            .admin-filter-card .filter-field select,
            .admin-filter-card .filter-field input[type="date"] {
                width: 100% !important;
                max-width: 100% !important;
                min-width: 0 !important;
                height: 36px !important;
                padding: 6px 8px !important;
                margin: 0 !important;
                border: 1px solid #d7ccc8 !important;
                border-radius: 7px !important;
                background: #ffffff !important;
                color: #2c1e18 !important;
                font-size: 12px !important;
                box-sizing: border-box !important;
            }

            .admin-filter-card .filter-field.is-hidden-mode {
                display: none !important;
            }

            .admin-filter-card .filter-btn-group {
                display: flex !important;
                gap: 8px !important;
                align-items: center !important;
                margin-left: auto !important;
                flex-shrink: 0 !important;
            }

            /* 2. Hàng 3 thẻ KPI */
            .kpi-row {
                display: grid;
                grid-template-columns: repeat(3, minmax(0, 1fr));
                gap: 18px;
                margin-bottom: 18px;
            }

            .kpi-box {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 18px 20px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                min-height: 112px;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
            }

            .kpi-title {
                font-size: 13.5px;
                font-weight: 600;
                color: #5d4037;
                margin: 0;
            }

            .kpi-number {
                font-size: 28px;
                font-weight: 800;
                line-height: 1.2;
                margin-top: 10px;
            }

            .kpi-number.amber {
                color: #d97706;
            }
            .kpi-number.green {
                color: #15803d;
            }
            .kpi-number.blue  {
                color: #1d4ed8;
            }

            /* 3. Hàng 2 biểu đồ */
            .charts-row {
                display: grid;
                grid-template-columns: 1.45fr 1fr;
                gap: 18px;
                margin-bottom: 18px;
            }

            .chart-card {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 16px 20px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
                min-width: 0;
            }

            .chart-card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 8px;
                margin-bottom: 12px;
            }

            .chart-card-header h3 {
                margin: 0;
                font-size: 15.5px;
                font-weight: 700;
                color: #2c1e18;
            }

            .chart-box {
                position: relative;
                height: 270px;
                width: 100%;
            }

            /* 4. Bảng đơn hàng gần đây */
            .recent-orders-card {
                background: #ffffff;
                border: 1px solid #e8ded6;
                border-radius: 10px;
                padding: 18px 20px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(62, 39, 35, 0.05);
            }

            .recent-orders-head {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 12px;
                margin-bottom: 14px;
            }

            .recent-orders-head h3 {
                margin: 0;
                font-size: 16px;
                font-weight: 700;
                color: #2c1e18;
            }

            .table-wrap {
                width: 100%;
                overflow-x: auto;
            }

            .recent-orders-card .data-table {
                width: 100%;
                border-collapse: collapse;
            }

            .recent-orders-card .data-table th,
            .recent-orders-card .data-table td {
                white-space: nowrap;
                padding: 11px 14px;
                text-align: left;
            }

            @media (max-width: 1024px) {
                .kpi-row {
                    grid-template-columns: 1fr;
                }
                .charts-row {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 900px) {
                .main-content {
                    margin-left: 0;
                }
            }

            .badge-shipping {
                background-color: #fff3cd;
                color: #9a5b00;
            }

            .badge-rejected {
                background-color: #fdecea;
                color: #b71c1c;
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/admin-sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/admin-header.jsp" />

            <div class="dashboard-page-head">
                <h1>Dashboard Thống Kê</h1>
                <p>Chào mừng bạn trở lại với trang quản trị Vibe Cafe!</p>
            </div>

            <!-- 1. Bộ lọc thời gian / tháng / năm -->
            <div class="admin-filter-card">
                <div class="filter-top-bar">
                    <p class="filter-title">Bộ lọc thống kê</p>
                    <div class="quick-presets">
                        <button type="button" class="preset-chip" onclick="applyQuickRange(7)">7 ngày qua</button>
                        <button type="button" class="preset-chip" onclick="applyQuickRange(30)">30 ngày qua</button>
                        <button type="button" class="preset-chip" onclick="applyCurrentMonth()">Tháng này</button>
                        <button type="button" class="preset-chip" onclick="applyCurrentYear()">Năm nay</button>
                    </div>
                </div>

                <form method="get" action="${ctx}/admin/dashboard" class="admin-filter-grid" id="dashboardFilterForm">
                    <div class="filter-field" id="grpPeriod">
                        <label for="filterPeriod">Kiểu lọc</label>
                        <select id="filterPeriod" name="period">
                            <option value="range" ${param.period == 'range' or empty param.period ? 'selected' : ''}>Khoảng thời gian</option>
                            <option value="month" ${param.period == 'month' ? 'selected' : ''}>Theo tháng</option>
                            <option value="year" ${param.period == 'year' ? 'selected' : ''}>Theo năm</option>
                        </select>
                    </div>

                    <div class="filter-field" id="grpFrom">
                        <label for="fromDate">Từ ngày</label>
                        <input type="date" id="fromDate" name="fromDate" value="<c:out value='${param.fromDate}'/>">
                    </div>

                    <div class="filter-field" id="grpTo">
                        <label for="toDate">Đến ngày</label>
                        <input type="date" id="toDate" name="toDate" value="<c:out value='${param.toDate}'/>">
                    </div>

                    <div class="filter-field" id="grpMonth">
                        <label for="filterMonth">Tháng</label>
                        <select id="filterMonth" name="month">
                            <option value="">-- Tất cả tháng --</option>
                            <c:forEach var="m" begin="1" end="12">
                                <option value="${m}" ${param.month == m ? 'selected' : ''}>Tháng ${m}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="filter-field" id="grpYear">
                        <label for="filterYear">Năm</label>
                        <select id="filterYear" name="year">
                            <option value="">-- Tất cả năm --</option>
                            <c:forEach var="y" begin="1900" end="2026">
                                <option value="${y}" ${param.year == y ? 'selected' : ''}>${y}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="filter-btn-group">
                        <button type="submit" class="btn btn-primary btn-sm">Lọc thống kê</button>
                        <a href="${ctx}/admin/dashboard" class="btn btn-warning btn-sm">Đặt lại</a>
                    </div>
                </form>
            </div>

            <!-- 2. Ba thẻ KPI -->
            <div class="kpi-row">
                <div class="kpi-box">
                    <p class="kpi-title">Đơn Hàng Mới (Pending)</p>
                    <div class="kpi-number amber"><c:out value="${pendingOrdersCount != null ? pendingOrdersCount : 0}"/></div>
                </div>

                <div class="kpi-box">
                    <p class="kpi-title">Doanh Thu Hôm Nay</p>
                    <div class="kpi-number green">
                        <fmt:formatNumber value="${todayRevenue != null ? todayRevenue : 0}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                    </div>
                </div>

                <div class="kpi-box">
                    <p class="kpi-title">Sản Phẩm Khả Dụng</p>
                    <div class="kpi-number blue"><c:out value="${availableProductsCount != null ? availableProductsCount : 0}"/></div>
                </div>
            </div>

            <!-- 3. Hai biểu đồ -->
            <div class="charts-row">
                <div class="chart-card">
                    <div class="chart-card-header">
                        <h3>Doanh Thu 7 Ngày Gần Nhất (VNĐ)</h3>
                    </div>
                    <div class="chart-box">
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>

                <div class="chart-card">
                    <div class="chart-card-header">
                        <h3>Số Lượng Bán Theo Danh Mục</h3>
                    </div>
                    <div class="chart-box">
                        <canvas id="categoryChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- 4. Đơn hàng gần đây -->
            <div class="recent-orders-card">
                <div class="recent-orders-head">
                    <h3>Đơn Hàng Gần Đây</h3>
                    <a href="${ctx}/admin/orders" class="btn btn-primary btn-sm">Xem tất cả</a>
                </div>

                <div class="table-wrap">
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
                                <c:when test="${not empty recentOrders}">
                                    <c:forEach var="o" items="${recentOrders}">
                                        <tr>
                                            <td><strong><c:out value="${o.orderCode}"/></strong></td>
                                            <td><c:out value="${o.recipientName}"/></td>
                                            <td><fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</td>
                                            <td><c:out value="${o.paymentStatus}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${o.orderStatus == 'rejected' or o.orderStatus == 'cancelled'}">
                                                        <c:set var="recentOrderBadge" value="badge-rejected" />
                                                    </c:when>
                                                    <c:when test="${o.orderStatus == 'shipping' or o.orderStatus == 'pending'}">
                                                        <c:set var="recentOrderBadge" value="badge-shipping" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:set var="recentOrderBadge" value="badge-active" />
                                                    </c:otherwise>
                                                </c:choose>
                                                <span class="badge ${recentOrderBadge}">
                                                    <c:out value="${o.orderStatus}"/>
                                                </span>
                                            </td>
                                            <td><c:out value="${o.createdAt}"/></td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" style="text-align:center; color:#8d6e63; padding:16px;">
                                            Không có đơn hàng nào trong khoảng thời gian đã chọn.
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <jsp:include page="/WEB-INF/views/layout/admin-footer.jsp" />
        </div>

        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
        <script>
                            (function () {
                                const periodSelect = document.getElementById('filterPeriod');
                                const fromInput = document.getElementById('fromDate');
                                const toInput = document.getElementById('toDate');
                                const monthSelect = document.getElementById('filterMonth');
                                const yearSelect = document.getElementById('filterYear');

                                function syncFilterControls() {
                                    const mode = periodSelect ? periodSelect.value : 'range';
                                    const isRange = mode === 'range';
                                    const isMonth = mode === 'month';
                                    const isYear = mode === 'year';

                                    if (fromInput)
                                        fromInput.disabled = !isRange;
                                    if (toInput)
                                        toInput.disabled = !isRange;
                                    if (monthSelect)
                                        monthSelect.disabled = !isMonth;
                                    if (yearSelect)
                                        yearSelect.disabled = !(isMonth || isYear);
                                }

                                if (periodSelect) {
                                    periodSelect.addEventListener('change', syncFilterControls);
                                    syncFilterControls();
                                }

                                const revLabels = [
            <c:forEach var="lbl" items="${revenueLabels}" varStatus="st">
                                "<c:out value='${lbl}'/>"<c:if test="${!st.last}">,</c:if>
            </c:forEach>
                                ];
                                const revValues = [
            <c:forEach var="val" items="${revenueValues}" varStatus="st">
                ${val != null ? val : 0}<c:if test="${!st.last}">,</c:if>
            </c:forEach>
                                ];

                                const revCanvas = document.getElementById('revenueChart');
                                if (revCanvas) {
                                    new Chart(revCanvas, {
                                        type: 'bar',
                                        data: {
                                            labels: revLabels.length ? revLabels : ['Hôm nay'],
                                            datasets: [{
                                                    label: 'Doanh thu (VNĐ)',
                                                    data: revValues.length ? revValues : [0],
                                                    backgroundColor: '#6F4E37',
                                                    hoverBackgroundColor: '#3E2723',
                                                    borderRadius: 5,
                                                    maxBarThickness: 38
                                                }]
                                        },
                                        options: {
                                            responsive: true,
                                            maintainAspectRatio: false,
                                            plugins: {
                                                legend: {display: false},
                                                tooltip: {
                                                    callbacks: {
                                                        label: (ctx) => Number(ctx.raw || 0).toLocaleString('vi-VN') + ' VNĐ'
                                                    }
                                                }
                                            },
                                            scales: {
                                                y: {
                                                    beginAtZero: true,
                                                    ticks: {
                                                        callback: (v) => Number(v).toLocaleString('vi-VN')
                                                    },
                                                    grid: {color: '#EFE6DF'}
                                                },
                                                x: {
                                                    grid: {display: false}
                                                }
                                            }
                                        }
                                    });
                                }

                                const catLabels = [
            <c:forEach var="cLbl" items="${categoryLabels}" varStatus="st">
                                "<c:out value='${cLbl}'/>"<c:if test="${!st.last}">,</c:if>
            </c:forEach>
                                ];
                                const catValues = [
            <c:forEach var="cVal" items="${categoryValues}" varStatus="st">
                ${cVal != null ? cVal : 0}<c:if test="${!st.last}">,</c:if>
            </c:forEach>
                                ];

                                const catCanvas = document.getElementById('categoryChart');
                                if (catCanvas) {
                                    new Chart(catCanvas, {
                                        type: 'doughnut',
                                        data: {
                                            labels: catLabels.length ? catLabels : ['Chưa có dữ liệu'],
                                            datasets: [{
                                                    data: catValues.length ? catValues : [1],
                                                    backgroundColor: ['#6F4E37', '#C08261', '#3E2723', '#8D6E63', '#A1887F'],
                                                    borderWidth: 2,
                                                    borderColor: '#FFFFFF'
                                                }]
                                        },
                                        options: {
                                            responsive: true,
                                            maintainAspectRatio: false,
                                            cutout: '58%',
                                            plugins: {
                                                legend: {
                                                    position: 'bottom',
                                                    labels: {boxWidth: 12, padding: 10, font: {size: 11.5}}
                                                }
                                            }
                                        }
                                    });
                                }
                            })();
        </script>

        <script>
            (function () {
                const form = document.getElementById('dashboardFilterForm');
                const periodSelect = document.getElementById('filterPeriod');
                const fromInput = document.getElementById('fromDate');
                const toInput = document.getElementById('toDate');
                const monthSelect = document.getElementById('filterMonth');
                const yearSelect = document.getElementById('filterYear');

                const grpFrom = document.getElementById('grpFrom');
                const grpTo = document.getElementById('grpTo');
                const grpMonth = document.getElementById('grpMonth');
                const grpYear = document.getElementById('grpYear');

                function syncFilterState() {
                    const mode = periodSelect ? periodSelect.value : 'range';
                    const isRange = mode === 'range';
                    const isMonth = mode === 'month';
                    const isYear = mode === 'year';

                    if (fromInput)
                        fromInput.disabled = !isRange;
                    if (toInput)
                        toInput.disabled = !isRange;
                    if (monthSelect)
                        monthSelect.disabled = !isMonth;
                    if (yearSelect)
                        yearSelect.disabled = !(isMonth || isYear);

                    if (grpFrom)
                        grpFrom.classList.toggle('is-hidden-mode', !isRange);
                    if (grpTo)
                        grpTo.classList.toggle('is-hidden-mode', !isRange);
                    if (grpMonth)
                        grpMonth.classList.toggle('is-hidden-mode', !isMonth);
                    if (grpYear)
                        grpYear.classList.toggle('is-hidden-mode', !(isMonth || isYear));
                }

                function formatIsoDate(d) {
                    const yyyy = d.getFullYear();
                    const mm = String(d.getMonth() + 1).padStart(2, '0');
                    const dd = String(d.getDate()).padStart(2, '0');
                    return yyyy + '-' + mm + '-' + dd;
                }

                window.applyQuickRange = function (days) {
                    const end = new Date();
                    const start = new Date();
                    start.setDate(end.getDate() - (days - 1));

                    if (periodSelect)
                        periodSelect.value = 'range';
                    if (fromInput)
                        fromInput.value = formatIsoDate(start);
                    if (toInput)
                        toInput.value = formatIsoDate(end);
                    syncFilterState();
                    if (form)
                        form.submit();
                };

                window.applyCurrentMonth = function () {
                    const now = new Date();
                    if (periodSelect)
                        periodSelect.value = 'month';
                    if (monthSelect)
                        monthSelect.value = String(now.getMonth() + 1);
                    if (yearSelect)
                        yearSelect.value = String(now.getFullYear());
                    syncFilterState();
                    if (form)
                        form.submit();
                };

                window.applyCurrentYear = function () {
                    const now = new Date();
                    if (periodSelect)
                        periodSelect.value = 'year';
                    if (yearSelect)
                        yearSelect.value = String(now.getFullYear());
                    syncFilterState();
                    if (form)
                        form.submit();
                };

                if (periodSelect) {
                    periodSelect.addEventListener('change', syncFilterState);
                    syncFilterState();
                }
            })();
        </script>

    </body>
</html>