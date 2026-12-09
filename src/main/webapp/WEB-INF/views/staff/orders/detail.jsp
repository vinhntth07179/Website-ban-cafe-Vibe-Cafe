<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { width: 100%; border-collapse: collapse; margin: 12px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f4f4; }
        .box { border: 1px solid #ccc; padding: 12px; margin: 12px 0; }
    </style>
</head>
<body>
    <a href="${pageContext.request.contextPath}/staff/orders">← Quay lại danh sách</a> |
    <a href="${pageContext.request.contextPath}/staff/orders?view=invoice&id=${order.id}">Xem hóa đơn</a>

    <h2>Chi tiết đơn hàng: ${order.orderCode}</h2>
    <p><b>Khách hàng:</b> ${order.customerName} (${order.customerPhone})</p>
    <p><b>Người nhận:</b> ${order.recipientName} - ${order.recipientPhone}</p>
    <p><b>Địa chỉ giao:</b> ${order.shippingAddress}</p>
    <p><b>Trạng thái đơn:</b> ${order.orderStatus} | <b>Thanh toán:</b> ${order.paymentMethod} (${order.paymentStatus})</p>
    <c:if test="${not empty order.cancelReason}">
        <p><b>Lý do hủy/từ chối:</b> ${order.cancelReason}</p>
    </c:if>

    <div class="box">
        <h3>Cập nhật đơn hàng</h3>
        <form method="post" action="${pageContext.request.contextPath}/staff/orders" style="display:inline;">
            <input type="hidden" name="orderId" value="${order.id}">
            <button type="submit" name="action" value="confirm">Xác nhận đơn</button>
        </form>

        <form method="post" action="${pageContext.request.contextPath}/staff/orders" style="display:inline; margin-left:10px;">
            <input type="hidden" name="orderId" value="${order.id}">
            <select name="newStatus">
                <option value="processing">processing</option>
                <option value="shipping">shipping</option>
                <option value="completed">completed</option>
            </select>
            <button type="submit" name="action" value="status">Đổi trạng thái</button>
        </form>

        <form method="post" action="${pageContext.request.contextPath}/staff/orders" style="margin-top:10px;">
            <input type="hidden" name="orderId" value="${order.id}">
            <input type="text" name="reason" placeholder="Nhập lý do từ chối hoặc hủy...">
            <button type="submit" name="action" value="reject">Từ chối</button>
            <button type="submit" name="action" value="cancel">Hủy đơn</button>
        </form>

        <form method="post" action="${pageContext.request.contextPath}/staff/orders" style="margin-top:10px;">
            <input type="hidden" name="orderId" value="${order.id}">
            <input type="text" name="transactionCode" placeholder="Mã giao dịch (tùy chọn)">
            <button type="submit" name="action" value="confirmPayment">Xác nhận đã thanh toán</button>
        </form>
    </div>

    <h3>Sản phẩm trong đơn</h3>
    <table>
        <thead>
            <tr>
                <th>Sản phẩm</th>
                <th>Biến thể / SKU</th>
                <th>Đơn giá</th>
                <th>SL</th>
                <th>Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${order.items}">
                <tr>
                    <td>${item.productName}</td>
                    <td>${item.variantName} (${item.sku})</td>
                    <td>${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>${item.subtotal}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <h3>Lịch sử trạng thái</h3>
    <table>
        <thead>
            <tr>
                <th>Thời gian</th>
                <th>Từ</th>
                <th>Sang</th>
                <th>Nhân viên</th>
                <th>Ghi chú</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="log" items="${order.logs}">
                <tr>
                    <td>${log.createdAt}</td>
                    <td>${log.oldStatus}</td>
                    <td>${log.newStatus}</td>
                    <td>${log.staffName}</td>
                    <td>${log.note}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
