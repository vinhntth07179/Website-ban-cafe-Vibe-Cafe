<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý đơn hàng - Vibe Cafe</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f4f4; }
        .filter-bar { display: flex; gap: 8px; flex-wrap: wrap; }
    </style>
</head>
<body>
    <h2>Danh sách đơn hàng (Nhân viên)</h2>
    <p>
        <a href="${pageContext.request.contextPath}/staff/orders">Đơn hàng</a> |
        <a href="${pageContext.request.contextPath}/staff/customers">Khách hàng & Hỗ trợ</a>
    </p>

    <form method="get" action="${pageContext.request.contextPath}/staff/orders" class="filter-bar">
        <input type="text" name="keyword" value="${param.keyword}" placeholder="Mã đơn, tên, SĐT...">
        <select name="status">
            <option value="">-- Tất cả trạng thái --</option>
            <option value="pending" ${param.status == 'pending' ? 'selected' : ''}>pending</option>
            <option value="confirmed" ${param.status == 'confirmed' ? 'selected' : ''}>confirmed</option>
            <option value="shipping" ${param.status == 'shipping' ? 'selected' : ''}>shipping</option>
            <option value="completed" ${param.status == 'completed' ? 'selected' : ''}>completed</option>
            <option value="cancelled" ${param.status == 'cancelled' ? 'selected' : ''}>cancelled</option>
            <option value="rejected" ${param.status == 'rejected' ? 'selected' : ''}>rejected</option>
        </select>
        <input type="date" name="date" value="${param.date}">
        <select name="paymentMethod">
            <option value="">-- Thanh toán --</option>
            <option value="COD" ${param.paymentMethod == 'COD' ? 'selected' : ''}>COD</option>
            <option value="BANKING" ${param.paymentMethod == 'BANKING' ? 'selected' : ''}>BANKING</option>
            <option value="MOMO" ${param.paymentMethod == 'MOMO' ? 'selected' : ''}>MOMO</option>
        </select>
        <button type="submit">Lọc</button>
    </form>

    <table>
        <thead>
            <tr>
                <th>Mã đơn</th>
                <th>Khách hàng / Người nhận</th>
                <th>SĐT</th>
                <th>Tổng tiền</th>
                <th>Thanh toán</th>
                <th>Trạng thái</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="o" items="${orders}">
                <tr>
                    <td>${o.orderCode}</td>
                    <td>${o.recipientName} (${o.customerName})</td>
                    <td>${o.recipientPhone}</td>
                    <td>${o.totalAmount}</td>
                    <td>${o.paymentMethod} - ${o.paymentStatus}</td>
                    <td>${o.orderStatus}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/staff/orders?view=detail&id=${o.id}">Chi tiết</a> |
                        <a href="${pageContext.request.contextPath}/staff/orders?view=invoice&id=${o.id}">Hóa đơn</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty orders}">
                <tr><td colspan="7">Không có đơn hàng nào.</td></tr>
            </c:if>
        </tbody>
    </table>
</body>
</html>
