<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hóa đơn ${order.orderCode}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { width: 100%; border-collapse: collapse; margin: 16px 0; }
        th, td { border: 1px solid #333; padding: 8px; text-align: left; }
        @media print { .no-print { display: none; } }
    </style>
</head>
<body>
    <div class="no-print">
        <a href="${pageContext.request.contextPath}/staff/orders?view=detail&id=${order.id}">← Chi tiết đơn</a> |
        <button onclick="window.print()">In hóa đơn</button>
    </div>

    <h2>HÓA ĐƠN BÁN HÀNG - VIBE CAFE</h2>
    <p><b>Mã đơn:</b> ${order.orderCode} | <b>Ngày tạo:</b> ${order.createdAt}</p>
    <p><b>Người nhận:</b> ${order.recipientName} - ${order.recipientPhone}</p>
    <p><b>Địa chỉ:</b> ${order.shippingAddress}</p>

    <table>
        <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Đơn giá</th>
                <th>SL</th>
                <th>Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${order.items}">
                <tr>
                    <td>${item.productName} <c:if test="${not empty item.variantName}">- ${item.variantName}</c:if></td>
                    <td>${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>${item.subtotal}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <p><b>Tạm tính:</b> ${order.subtotal}</p>
    <p><b>Giảm giá:</b> ${order.discountAmount}</p>
    <p><b>Phí ship:</b> ${order.shippingFee}</p>
    <h3>Tổng thanh toán: ${order.totalAmount} (${order.paymentStatus})</h3>
</body>
</html>
