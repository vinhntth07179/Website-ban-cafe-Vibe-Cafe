<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Khách hàng & Hỗ trợ - Vibe Cafe</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { width: 100%; border-collapse: collapse; margin: 12px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background: #f4f4f4; }
        .box { border: 1px solid #ccc; padding: 12px; margin: 16px 0; }
    </style>
</head>
<body>
    <h2>Tra cứu khách hàng & Hỗ trợ / Khiếu nại</h2>
    <p>
        <a href="${pageContext.request.contextPath}/staff/orders">Đơn hàng</a> |
        <a href="${pageContext.request.contextPath}/staff/customers">Khách hàng & Hỗ trợ</a>
    </p>

    <form method="get" action="${pageContext.request.contextPath}/staff/customers">
        <input type="text" name="keyword" value="${param.keyword}" placeholder="Tìm tên, email, SĐT...">
        <button type="submit">Tìm kiếm</button>
    </form>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Họ tên</th>
                <th>Email</th>
                <th>SĐT</th>
                <th>Địa chỉ mặc định</th>
                <th>Hành động</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="c" items="${customers}">
                <tr>
                    <td>${c.id}</td>
                    <td>${c.fullName}</td>
                    <td>${c.email}</td>
                    <td>${c.phone}</td>
                    <td>${c.defaultAddress}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/staff/customers?customerId=${c.id}&keyword=${param.keyword}">Xem hồ sơ</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <c:if test="${not empty selectedCustomer}">
        <div class="box">
            <h3>Hồ sơ khách hàng: ${selectedCustomer.fullName}</h3>
            <p><b>Email:</b> ${selectedCustomer.email} | <b>SĐT:</b> ${selectedCustomer.phone}</p>
            <p><b>Địa chỉ:</b> ${selectedCustomer.defaultAddress}</p>

            <h4>Lịch sử đơn hàng</h4>
            <table>
                <thead>
                    <tr>
                        <th>Mã đơn</th>
                        <th>Tổng tiền</th>
                        <th>Thanh toán</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="ord" items="${customerOrders}">
                        <tr>
                            <td>${ord.orderCode}</td>
                            <td>${ord.totalAmount}</td>
                            <td>${ord.paymentStatus}</td>
                            <td>${ord.orderStatus}</td>
                            <td>${ord.createdAt}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <h4>Tạo phiếu hỗ trợ / khiếu nại mới</h4>
            <form method="post" action="${pageContext.request.contextPath}/staff/customers">
                <input type="hidden" name="action" value="createSupport">
                <input type="hidden" name="customerId" value="${selectedCustomer.id}">
                <select name="type">
                    <option value="SUPPORT">SUPPORT (Hỗ trợ)</option>
                    <option value="COMPLAINT">COMPLAINT (Khiếu nại)</option>
                </select>
                <input type="text" name="subject" placeholder="Tiêu đề" required>
                <input type="text" name="content" placeholder="Nội dung" required>
                <button type="submit">Tạo phiếu</button>
            </form>

            <h4>Danh sách hỗ trợ / khiếu nại</h4>
            <table>
                <thead>
                    <tr>
                        <th>Loại</th>
                        <th>Tiêu đề</th>
                        <th>Nội dung</th>
                        <th>Trạng thái</th>
                        <th>Hướng xử lý</th>
                        <th>Cập nhật</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="t" items="${supportTickets}">
                        <tr>
                            <td>${t.type}</td>
                            <td>${t.subject}</td>
                            <td>${t.content}</td>
                            <td>${t.status}</td>
                            <td>${t.resolution}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/staff/customers">
                                    <input type="hidden" name="action" value="updateSupport">
                                    <input type="hidden" name="customerId" value="${selectedCustomer.id}">
                                    <input type="hidden" name="supportId" value="${t.id}">
                                    <input type="text" name="resolution" value="${t.resolution}" placeholder="Kết quả xử lý">
                                    <select name="status">
                                        <option value="OPEN" ${t.status == 'OPEN' ? 'selected' : ''}>OPEN</option>
                                        <option value="IN_PROGRESS" ${t.status == 'IN_PROGRESS' ? 'selected' : ''}>IN_PROGRESS</option>
                                        <option value="RESOLVED" ${t.status == 'RESOLVED' ? 'selected' : ''}>RESOLVED</option>
                                    </select>
                                    <button type="submit">Lưu</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
</body>
</html>
