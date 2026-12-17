<%-- 
    Document   : invoice
    Created on : Dec 13, 2026, 10:53:47 PM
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
        <style>
            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                padding: 24px;
                background: #f5f0eb;
                font-family: Arial, sans-serif;
                color: #2c1e16;
            }

            .invoice-actions-bar {
                max-width: 820px;
                margin: 0 auto 16px auto;
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 10px;
            }

            .btn-inv {
                display: inline-block;
                padding: 8px 14px;
                border-radius: 6px;
                text-decoration: none;
                font-size: 13px;
                font-weight: 600;
                border: none;
                cursor: pointer;
            }

            .btn-print {
                background: #6F4E37;
                color: #ffffff;
            }

            .btn-back {
                background: #ffffff;
                color: #3e2723;
                border: 1px solid #d7ccc8;
            }

            .invoice-sheet {
                max-width: 820px;
                margin: 0 auto;
                background: #ffffff;
                border: 1px solid #e6ddd5;
                border-radius: 10px;
                padding: 28px 32px;
            }

            .invoice-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                border-bottom: 2px solid #6F4E37;
                padding-bottom: 16px;
                margin-bottom: 20px;
            }

            .brand-title {
                margin: 0;
                font-size: 22px;
                color: #6F4E37;
                letter-spacing: 0.5px;
            }

            .brand-sub {
                margin: 4px 0 0 0;
                font-size: 12px;
                color: #6d5d53;
                line-height: 1.5;
            }

            .invoice-meta {
                text-align: right;
                font-size: 13px;
                line-height: 1.6;
            }

            .info-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 16px;
                margin-bottom: 20px;
                font-size: 13px;
                line-height: 1.6;
            }

            .info-box {
                background: #faf7f4;
                border: 1px solid #ede4dc;
                border-radius: 8px;
                padding: 12px 14px;
            }

            .info-box h4 {
                margin: 0 0 6px 0;
                font-size: 13px;
                color: #6F4E37;
                text-transform: uppercase;
            }

            table.inv-table {
                width: 100%;
                border-collapse: collapse;
                font-size: 13px;
                margin-bottom: 18px;
            }

            table.inv-table th,
            table.inv-table td {
                border: 1px solid #e5dcd3;
                padding: 9px 10px;
            }

            table.inv-table th {
                background: #f5efe9;
                color: #3e2723;
                text-align: left;
            }

            .text-right {
                text-align: right !important;
            }

            .text-center {
                text-align: center !important;
            }

            .summary-box {
                width: 320px;
                margin-left: auto;
                font-size: 13px;
                line-height: 1.8;
            }

            .summary-row {
                display: flex;
                justify-content: space-between;
                padding: 2px 0;
            }

            .summary-total {
                border-top: 1px solid #d7ccc8;
                margin-top: 6px;
                padding-top: 8px;
                font-size: 15px;
                font-weight: 700;
                color: #6F4E37;
            }

            .invoice-footer {
                margin-top: 24px;
                padding-top: 14px;
                border-top: 1px dashed #d7ccc8;
                text-align: center;
                font-size: 12px;
                color: #6d5d53;
            }

            @media print {
                body {
                    background: #ffffff;
                    padding: 0;
                }

                .invoice-actions-bar {
                    display: none !important;
                }

                .invoice-sheet {
                    border: none;
                    border-radius: 0;
                    padding: 0;
                    max-width: 100%;
                }
            }
        </style>
    </head>
    <body>
        <div class="invoice-actions-bar">
            <a href="${pageContext.request.contextPath}/admin/orders" class="btn-inv btn-back">&larr; Quay lại danh sách</a>
            <button type="button" class="btn-inv btn-print" onclick="window.print()">In hóa đơn</button>
        </div>

        <div class="invoice-sheet">
            <div class="invoice-header">
                <div>
                    <h1 class="brand-title">VIBE CAFE</h1>
                    <p class="brand-sub">
                        Hóa đơn bán hàng / Phiếu giao hàng<br>
                        Hotline hỗ trợ: 1900 6868
                    </p>
                </div>
                <div class="invoice-meta">
                    <div><strong>Mã hóa đơn:</strong> <c:out value="${order.orderCode}"/></div>
                    <div><strong>Ngày đặt:</strong> ${order.createdAt}</div>
                    <div><strong>Trạng thái đơn:</strong> <c:out value="${order.orderStatus}"/></div>
                    <div><strong>Thanh toán:</strong> <c:out value="${order.paymentStatus}"/></div>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-box">
                    <h4>Thông tin người nhận</h4>
                    <div><strong>Họ tên:</strong> <c:out value="${order.recipientName}"/></div>
                    <div><strong>Số điện thoại:</strong> <c:out value="${order.recipientPhone}"/></div>
                    <div><strong>Địa chỉ:</strong> <c:out value="${order.shippingAddress}"/></div>
                </div>
                <div class="info-box">
                    <h4>Ghi chú &amp; Thanh toán</h4>
                    <div>
                        <strong>Ghi chú đơn:</strong>
                        <c:choose>
                            <c:when test="${not empty order.note}"><c:out value="${order.note}"/></c:when>
                            <c:otherwise>Không có</c:otherwise>
                        </c:choose>
                    </div>
                    <c:if test="${not empty payments}">
                        <div><strong>Phương thức:</strong> <c:out value="${payments[0].paymentMethod}"/></div>
                        <c:if test="${not empty payments[0].transactionCode}">
                            <div><strong>Mã GD:</strong> <c:out value="${payments[0].transactionCode}"/></div>
                        </c:if>
                    </c:if>
                </div>
            </div>

            <table class="inv-table">
                <thead>
                    <tr>
                        <th class="text-center" style="width: 48px;">STT</th>
                        <th style="width: 110px;">SKU</th>
                        <th>Sản phẩm</th>
                        <th>Biến thể</th>
                        <th class="text-right" style="width: 115px;">Đơn giá</th>
                        <th class="text-center" style="width: 65px;">SL</th>
                        <th class="text-right" style="width: 125px;">Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty orderItems}">
                        <tr>
                            <td colspan="7" class="text-center" style="color:#777;">Không có sản phẩm trong đơn hàng.</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="item" items="${orderItems}" varStatus="st">
                            <tr>
                                <td class="text-center">${st.index + 1}</td>
                                <td><c:out value="${item.sku}"/></td>
                            <td><c:out value="${item.productName}"/></td>
                            <td><c:out value="${item.variantName}"/></td>
                            <td class="text-right">
                            <fmt:formatNumber value="${item.price}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                            </td>
                            <td class="text-center">${item.quantity}</td>
                            <td class="text-right">
                                <strong>
                                    <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ
                                </strong>
                            </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>

            <div class="summary-box">
                <div class="summary-row">
                    <span>Tạm tính:</span>
                    <strong><fmt:formatNumber value="${order.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong>
                </div>
                <div class="summary-row">
                    <span>Giảm giá:</span>
                    <strong><fmt:formatNumber value="${order.discountAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong>
                </div>
                <div class="summary-row">
                    <span>Phí vận chuyển:</span>
                    <strong><fmt:formatNumber value="${order.shippingFee}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</strong>
                </div>
                <div class="summary-row summary-total">
                    <span>Tổng thanh toán:</span>
                    <span><fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true" maxFractionDigits="0" /> VNĐ</span>
                </div>
            </div>

            <div class="invoice-footer">
                Cảm ơn bạn đã mua sắm tại <strong>Vibe Cafe</strong>!
            </div>
        </div>
    </body>
</html>