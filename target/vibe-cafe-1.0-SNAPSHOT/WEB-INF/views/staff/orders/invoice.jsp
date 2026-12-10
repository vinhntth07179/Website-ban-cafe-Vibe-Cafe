<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>${not empty pageTitle ? pageTitle : 'Hóa Đơn Đơn Hàng - Vibe Cafe Staff'}</title>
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
            .invoice-paper {
                background-color: #ffffff;
                border: 1px solid #e0d4cb;
                border-radius: 10px;
                padding: 24px 28px;
                box-shadow: 0 2px 8px rgba(44, 30, 24, 0.05);
            }
            .invoice-top {
                display: flex;
                flex-wrap: wrap;
                justify-content: space-between;
                align-items: flex-start;
                gap: 16px;
                padding-bottom: 16px;
                border-bottom: 2px solid #6f4e37;
                margin-bottom: 18px;
            }
            .invoice-brand-title {
                margin: 0;
                font-size: 22px;
                font-weight: 800;
                color: #3e2723;
                letter-spacing: 0.4px;
            }
            .invoice-brand-sub {
                margin: 4px 0 0 0;
                font-size: 13px;
                color: #6d5d53;
            }
            .invoice-meta-right {
                text-align: right;
                font-size: 13px;
                color: #2c1e18;
            }
            .invoice-parties {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 16px;
                padding: 14px 16px;
                background-color: #faf6f2;
                border: 1px solid #e6ddd6;
                border-radius: 8px;
                margin-bottom: 18px;
                font-size: 13.5px;
            }
            .invoice-party-title {
                font-size: 12px;
                font-weight: 700;
                text-transform: uppercase;
                color: #6f4e37;
                margin-bottom: 6px;
            }
            .invoice-totals-wrap {
                display: flex;
                justify-content: flex-end;
                margin-top: 16px;
            }
            .invoice-totals-table {
                width: 350px;
                max-width: 100%;
                border-collapse: collapse;
                font-size: 14px;
            }
            .invoice-totals-table td {
                padding: 7px 10px;
                border-bottom: 1px dashed #e6ddd6;
            }
            .invoice-totals-table tr.grand-total td {
                border-bottom: none;
                border-top: 2px solid #6f4e37;
                font-size: 16px;
                font-weight: 700;
                color: #3e2723;
                padding-top: 10px;
            }
            .invoice-footer-note {
                margin-top: 20px;
                padding-top: 14px;
                border-top: 1px solid #ece3dc;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 10px;
                font-size: 13px;
                color: #6d5d53;
            }
            @media (max-width: 768px) {
                .invoice-parties {
                    grid-template-columns: 1fr;
                }
                .invoice-meta-right {
                    text-align: left;
                }
            }
            @media print {
                .sidebar,
                .top-header,
                .staff-footer,
                .no-print {
                    display: none !important;
                }
                body {
                    background-color: #ffffff !important;
                }
                .main-content {
                    margin-left: 0 !important;
                    padding: 0 !important;
                }
                .invoice-paper {
                    border: none !important;
                    box-shadow: none !important;
                    padding: 0 !important;
                }
            }
        </style>
    </head>
    <body>
        <jsp:include page="/WEB-INF/views/layout/staff-sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/views/layout/staff-header.jsp" />

            <div class="no-print">
                <h1 class="staff-heading">Hóa đơn đơn hàng</h1>
                <p class="staff-subtitle">Xem và in hóa đơn giao hàng / thanh toán cho đơn hàng của khách.</p>
            </div>

            <c:choose>
                <c:when test="${not empty order}">
                    <div class="panel-box no-print">
                        <div class="panel-header" style="margin-bottom: 0;">
                            <h3>Mã đơn: <c:out value="${order.orderCode}"/></h3>
                            <div class="quick-actions">
                                <a href="${ctx}/staff/orders" class="btn btn-warning btn-sm">Danh sách đơn</a>
                                <a href="${ctx}/staff/orders?view=detail&id=${order.id}" class="btn btn-primary btn-sm">Chi tiết đơn</a>
                                <button type="button" onclick="window.print();" class="btn btn-success btn-sm">In hóa đơn</button>
                            </div>
                        </div>
                    </div>

                    <div class="invoice-paper">
                        <div class="invoice-top">
                            <div>
                                <h2 class="invoice-brand-title">HÓA ĐƠN - VIBE CAFE</h2>
                                <p class="invoice-brand-sub">Cà phê rang xay &amp; dịch vụ giao hàng trực tuyến</p>
                            </div>
                            <div class="invoice-meta-right">
                                <div><strong>Số hóa đơn:</strong> <c:out value="${order.orderCode}"/> (#${order.id})</div>
                                <div><strong>Ngày tạo:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm" /></div>
                                <div style="margin-top: 4px;">
                                    <span class="badge ${order.paymentStatus == 'paid' ? 'badge-paid' : 'badge-unpaid'}">
                                        <c:out value="${order.paymentMethod}"/> - <c:out value="${order.paymentStatus}"/>
                                    </span>
                                </div>
                            </div>
                        </div>

                        <div class="invoice-parties">
                            <div>
                                <div class="invoice-party-title">Thông tin khách hàng &amp; người nhận</div>
                                <div><strong>Người nhận:</strong> <c:out value="${not empty order.recipientName ? order.recipientName : order.customerName}"/></div>
                                <div><strong>Khách hàng:</strong> <c:out value="${order.customerName}"/></div>
                                <div><strong>SĐT:</strong> <c:out value="${not empty order.recipientPhone ? order.recipientPhone : order.customerPhone}"/></div>
                                <c:if test="${not empty order.customerEmail}">
                                    <div><strong>Email:</strong> <c:out value="${order.customerEmail}"/></div>
                                </c:if>
                            </div>
                            <div>
                                <div class="invoice-party-title">Địa chỉ giao hàng &amp; thanh toán</div>
                                <div><strong>Địa chỉ:</strong> <c:out value="${not empty order.shippingAddress ? order.shippingAddress : '—'}"/></div>
                                <div><strong>Trạng thái đơn:</strong> <c:out value="${order.orderStatus}"/></div>
                                <div><strong>Phương thức TT:</strong> <c:out value="${order.paymentMethod}"/> (<c:out value="${order.paymentStatus}"/>)</div>
                                <c:if test="${not empty order.transactionCode}">
                                    <div><strong>Mã giao dịch:</strong> <c:out value="${order.transactionCode}"/></div>
                                </c:if>
                                <c:if test="${not empty order.note}">
                                    <div><strong>Ghi chú:</strong> <c:out value="${order.note}"/></div>
                                </c:if>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>STT</th>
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
                                            <c:forEach var="item" items="${order.items}" varStatus="st">
                                                <tr>
                                                    <td>${st.index + 1}</td>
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
                                            <td colspan="6" style="text-align:center; color:#8d6e63; padding:16px;">
                                                Không có sản phẩm nào trong hóa đơn.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                                </tbody>
                            </table>
                        </div>

                        <div class="invoice-totals-wrap">
                            <table class="invoice-totals-table">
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
                                <tr class="grand-total">
                                    <td>Tổng cộng</td>
                                    <td style="text-align:right;">
                                <fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                (<c:out value="${order.paymentStatus}"/>)
                                </td>
                                </tr>
                            </table>
                        </div>

                        <div class="invoice-footer-note">
                            <span>Cảm ơn bạn đã tin tưởng và ủng hộ <strong>Vibe Cafe</strong>!</span>
                            <span>Trạng thái đơn: <strong><c:out value="${order.orderStatus}"/></strong></span>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="panel-box">
                        <div class="panel-header">
                            <h3>Không tìm thấy hóa đơn</h3>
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