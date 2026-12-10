<%-- 
    Document   : dashboard.jsp
    Created on : Dec 9, 2026, 1:29:30 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${not empty pageTitle ? pageTitle : 'Khu Vực Nhân Viên - Vibe Cafe'}</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/staff.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/staff/staff-modules.css">
        <style>
            .main-content .staff-heading {
                margin: 0 0 6px 0 !important;
                font-size: 28px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
            }

            .main-content .staff-subtitle {
                margin: 0 0 22px 0 !important;
                font-size: 14px !important;
                color: #6d5d53 !important;
            }

            .main-content .staff-stats-grid {
                display: grid !important;
                grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
                gap: 18px !important;
                margin-bottom: 24px !important;
            }

            .main-content .staff-stat-card {
                background: #ffffff !important;
                padding: 20px 22px !important;
                border-radius: 10px !important;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06) !important;
                border-left: 4px solid #6F4E37 !important;
                display: flex !important;
                flex-direction: column !important;
                gap: 8px !important;
            }

            .main-content .staff-stat-label {
                font-size: 14px !important;
                font-weight: 600 !important;
                color: #5d4037 !important;
            }

            .main-content .staff-stat-value {
                font-size: 26px !important;
                font-weight: 700 !important;
                color: #2c1e18 !important;
            }

            .main-content .staff-stat-value.text-orange {
                color: #ef6c00 !important;
            }

            .main-content .staff-stat-value.text-green {
                color: #2e7d32 !important;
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

            .main-content .quick-actions {
                display: flex !important;
                flex-wrap: wrap !important;
                gap: 10px !important;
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

            .main-content .badge-pending {
                background-color: #fff3e0 !important;
                color: #e65100 !important;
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
            }

            .main-content .btn-primary {
                background-color: #6F4E37 !important;
                color: #ffffff !important;
            }

            .main-content .btn-warning {
                background-color: #ef6c00 !important;
                color: #ffffff !important;
            }

            .main-content .btn-sm {
                padding: 6px 12px !important;
                font-size: 12px !important;
            }

            @media (max-width: 900px) {
                .main-content .staff-stats-grid {
                    grid-template-columns: 1fr !important;
                }
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/staff-sidebar.jsp" />
        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/staff-header.jsp" />

            <h1 class="staff-heading">Khu Vực Nhân Viên</h1>
            <p class="staff-subtitle">Theo dõi đơn hàng chờ xử lý và tình trạng tồn kho nhanh tại Vibe Cafe.</p>

            <div class="staff-stats-grid">
                <div class="staff-stat-card">
                    <div class="staff-stat-label">Đơn Hàng Chờ Xử Lý (Pending)</div>
                    <div class="staff-stat-value text-orange">${not empty pendingOrdersCount ? pendingOrdersCount : 0}</div>
                </div>
                <div class="staff-stat-card">
                    <div class="staff-stat-label">Tồn Kho Thấp (&le; 10)</div>
                    <div class="staff-stat-value text-orange">${not empty lowStockCount ? lowStockCount : 0}</div>
                </div>
                <div class="staff-stat-card">
                    <div class="staff-stat-label">Sản Phẩm Khả Dụng</div>
                    <div class="staff-stat-value text-green">${not empty activeProductsCount ? activeProductsCount : 0}</div>
                </div>
            </div>

            <div class="panel-box">
                <div class="panel-header">
                    <h3>Thao Tác Nhanh</h3>
                    <div class="quick-actions">
                        <a href="${pageContext.request.contextPath}/staff/orders" class="btn btn-primary btn-sm">Quản lý đơn hàng</a>
                    </div>
                </div>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Mã đơn</th>
                            <th>Người nhận</th>
                            <th>SĐT</th>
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
                                        <td><c:out value="${o.recipientPhone}"/></td>
                                        <td>
                                            <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                        </td>
                                        <td><c:out value="${o.paymentStatus}"/></td>
                                        <td>
                                            <span class="badge ${o.orderStatus == 'pending' ? 'badge-pending' : 'badge-active'}">
                                                <c:out value="${o.orderStatus}"/>
                                            </span>
                                        </td>
                                        <td>${o.createdAt}</td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#8d6e63; padding:18px;">
                                        Chưa có đơn hàng gần đây để hiển thị.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <style>
                .charts-grid {
                    display: grid;
                    grid-template-columns: 1.5fr 1fr;
                    gap: 18px;
                    margin-bottom: 20px;
                }
                .chart-canvas-wrap {
                    position: relative;
                    height: 260px;
                    width: 100%;
                }
                @media (max-width: 900px) {
                    .charts-grid {
                        grid-template-columns: 1fr;
                    }
                }
            </style>

            <div class="charts-grid">
                <div class="panel-box" style="margin-bottom: 0;">
                    <div class="panel-header">
                        <h3>Doanh thu theo ngày (VNĐ)</h3>
                        <span style="font-size: 12px; color: #6d5d53;">Cập nhật từ đơn hàng</span>
                    </div>
                    <div class="chart-canvas-wrap">
                        <canvas id="revenueByDayChart"></canvas>
                    </div>
                </div>

                <div class="panel-box" style="margin-bottom: 0;">
                    <div class="panel-header">
                        <h3>Đơn hàng theo trạng thái</h3>
                        <span style="font-size: 12px; color: #6d5d53;">Tổng quan</span>
                    </div>
                    <div class="chart-canvas-wrap">
                        <canvas id="orderStatusChart"></canvas>
                    </div>
                </div>
            </div>

            <jsp:include page="/WEB-INF/views/layout/staff-footer.jsp" />
        </div>
        
        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
        
        <script>
            (function () {
                const statusCounts = {
                    pending: 0,
                    confirmed: 0,
                    preparing: 0,
                    shipping: 0,
                    completed: 0,
                    cancelled: 0,
                    rejected: 0
                };
                const revenueByDate = {};

                const rows = document.querySelectorAll('.panel-box table tbody tr');
                rows.forEach((tr) => {
                    const cells = tr.querySelectorAll('td');
                    if (cells.length < 7)
                        return;

                    const amountText = (cells[3].textContent || '').replace(/[^\d.-]/g, '');
                    const amount = parseFloat(amountText) || 0;

                    const statusBadge = cells[5].querySelector('.badge');
                    const status = (statusBadge ? statusBadge.textContent : cells[5].textContent).trim().toLowerCase();
                    if (Object.prototype.hasOwnProperty.call(statusCounts, status)) {
                        statusCounts[status] += 1;
                    } else if (status) {
                        statusCounts[status] = (statusCounts[status] || 0) + 1;
                    }

                    const dateRaw = (cells[6].textContent || '').trim();
                    const dayKey = dateRaw.split(' ')[0] || 'Khác';
                    if (status !== 'cancelled' && status !== 'rejected') {
                        revenueByDate[dayKey] = (revenueByDate[dayKey] || 0) + amount;
                    }
                });

                const dayLabels = Object.keys(revenueByDate).reverse();
                const dayValues = dayLabels.map((k) => revenueByDate[k]);

                const ctxRevenue = document.getElementById('revenueByDayChart');
                if (ctxRevenue) {
                    new Chart(ctxRevenue, {
                        type: 'bar',
                        data: {
                            labels: dayLabels.length ? dayLabels : ['Hôm nay'],
                            datasets: [{
                                    label: 'Doanh thu (VNĐ)',
                                    data: dayValues.length ? dayValues : [0],
                                    backgroundColor: '#6F4E37',
                                    hoverBackgroundColor: '#4E342E',
                                    borderRadius: 6,
                                    maxBarThickness: 42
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
                                        callback: (val) => Number(val).toLocaleString('vi-VN')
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

                const statusLabels = Object.keys(statusCounts);
                const statusValues = statusLabels.map((k) => statusCounts[k]);

                const ctxStatus = document.getElementById('orderStatusChart');
                if (ctxStatus) {
                    new Chart(ctxStatus, {
                        type: 'doughnut',
                        data: {
                            labels: statusLabels,
                            datasets: [{
                                    data: statusValues,
                                    backgroundColor: [
                                        '#D97706', // pending
                                        '#6F4E37', // confirmed
                                        '#8D6E63', // preparing
                                        '#2563EB', // shipping
                                        '#15803D', // completed
                                        '#DC2626', // cancelled
                                        '#991B1B'  // rejected
                                    ],
                                    borderWidth: 2,
                                    borderColor: '#FFFFFF'
                                }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            cutout: '62%',
                            plugins: {
                                legend: {
                                    position: 'bottom',
                                    labels: {boxWidth: 12, padding: 12, font: {size: 12}}
                                }
                            }
                        }
                    });
                }
            })();
        </script>
        
    </body>
</html>