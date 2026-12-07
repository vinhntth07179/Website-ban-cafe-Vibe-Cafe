package com.vibecafe.dao;

import com.vibecafe.model.StaffOrderDTO;
import com.vibecafe.model.StaffOrderDTO.OrderItemDTO;
import com.vibecafe.model.StaffOrderDTO.OrderLogDTO;
import com.vibecafe.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StaffOrderDAO {

    public List<StaffOrderDTO> searchOrders(
            String keyword, String orderStatus, String date, String paymentMethod) {
        List<StaffOrderDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT DISTINCT o.id, o.order_code, u.full_name AS customer_name, "
            + "u.phone AS customer_phone, o.recipient_name, o.recipient_phone, "
            + "o.shipping_address, o.total_amount, o.payment_status, o.order_status, "
            + "o.cancel_reason, o.created_at, ISNULL(p.payment_method, 'COD') AS payment_method "
            + "FROM orders o "
            + "JOIN users u ON o.user_id = u.id "
            + "LEFT JOIN payments p ON p.order_id = o.id "
            + "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (o.order_code LIKE ? OR o.recipient_name LIKE ? OR u.full_name LIKE ? "
                     + "OR o.recipient_phone LIKE ? OR u.phone LIKE ?) ");
            String kw = "%" + keyword.trim() + "%";
            params.add(kw);
            params.add(kw);
            params.add(kw);
            params.add(kw);
            params.add(kw);
        }
        if (orderStatus != null && !orderStatus.trim().isEmpty()) {
            sql.append("AND o.order_status = ? ");
            params.add(orderStatus.trim());
        }
        if (date != null && !date.trim().isEmpty()) {
            sql.append("AND CAST(o.created_at AS DATE) = ? ");
            params.add(date.trim());
        }
        if (paymentMethod != null && !paymentMethod.trim().isEmpty()) {
            sql.append("AND p.payment_method = ? ");
            params.add(paymentMethod.trim());
        }
        sql.append("ORDER BY o.created_at DESC, o.id DESC");

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    StaffOrderDTO dto = new StaffOrderDTO();
                    dto.setId(rs.getInt("id"));
                    dto.setOrderCode(rs.getString("order_code"));
                    dto.setCustomerName(rs.getString("customer_name"));
                    dto.setCustomerPhone(rs.getString("customer_phone"));
                    dto.setRecipientName(rs.getString("recipient_name"));
                    dto.setRecipientPhone(rs.getString("recipient_phone"));
                    dto.setShippingAddress(rs.getString("shipping_address"));
                    dto.setTotalAmount(rs.getBigDecimal("total_amount"));
                    dto.setPaymentStatus(rs.getString("payment_status"));
                    dto.setPaymentMethod(rs.getString("payment_method"));
                    dto.setOrderStatus(rs.getString("order_status"));
                    dto.setCancelReason(rs.getString("cancel_reason"));
                    dto.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(dto);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public StaffOrderDTO findOrderDetail(int orderId) {
        String sql =
            "SELECT o.*, u.full_name AS customer_name, u.email AS customer_email, u.phone AS customer_phone, "
            + "ISNULL(p.payment_method, 'COD') AS payment_method, p.transaction_code, p.paid_at "
            + "FROM orders o "
            + "JOIN users u ON o.user_id = u.id "
            + "LEFT JOIN payments p ON p.order_id = o.id "
            + "WHERE o.id = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return null;
                }
                StaffOrderDTO dto = new StaffOrderDTO();
                dto.setId(rs.getInt("id"));
                dto.setOrderCode(rs.getString("order_code"));
                dto.setCustomerName(rs.getString("customer_name"));
                dto.setCustomerEmail(rs.getString("customer_email"));
                dto.setCustomerPhone(rs.getString("customer_phone"));
                dto.setRecipientName(rs.getString("recipient_name"));
                dto.setRecipientPhone(rs.getString("recipient_phone"));
                dto.setShippingAddress(rs.getString("shipping_address"));
                dto.setSubtotal(rs.getBigDecimal("subtotal"));
                dto.setDiscountAmount(rs.getBigDecimal("discount_amount"));
                dto.setShippingFee(rs.getBigDecimal("shipping_fee"));
                dto.setTotalAmount(rs.getBigDecimal("total_amount"));
                dto.setPaymentStatus(rs.getString("payment_status"));
                dto.setPaymentMethod(rs.getString("payment_method"));
                dto.setTransactionCode(rs.getString("transaction_code"));
                dto.setPaidAt(rs.getTimestamp("paid_at"));
                dto.setOrderStatus(rs.getString("order_status"));
                dto.setNote(rs.getString("note"));
                dto.setCancelReason(rs.getString("cancel_reason"));
                dto.setCreatedAt(rs.getTimestamp("created_at"));
                dto.setItems(findItems(conn, orderId));
                dto.setLogs(findLogs(conn, orderId));
                return dto;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    private List<OrderItemDTO> findItems(Connection conn, int orderId) throws SQLException {
        List<OrderItemDTO> items = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ? ORDER BY id";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItemDTO item = new OrderItemDTO();
                    item.setProductName(rs.getString("product_name"));
                    item.setVariantName(rs.getString("variant_name"));
                    item.setSku(rs.getString("sku"));
                    item.setPrice(rs.getBigDecimal("price"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setSubtotal(rs.getBigDecimal("subtotal"));
                    items.add(item);
                }
            }
        }
        return items;
    }

    private List<OrderLogDTO> findLogs(Connection conn, int orderId) throws SQLException {
        List<OrderLogDTO> logs = new ArrayList<>();
        String sql =
            "SELECT l.*, u.full_name AS staff_name "
            + "FROM order_status_logs l "
            + "LEFT JOIN users u ON l.staff_id = u.id "
            + "WHERE l.order_id = ? ORDER BY l.created_at DESC, l.id DESC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderLogDTO log = new OrderLogDTO();
                    log.setOldStatus(rs.getString("old_status"));
                    log.setNewStatus(rs.getString("new_status"));
                    log.setNote(rs.getString("note"));
                    log.setStaffName(rs.getString("staff_name"));
                    log.setCreatedAt(rs.getTimestamp("created_at"));
                    logs.add(log);
                }
            }
        }
        return logs;
    }

    public void updateOrderStatusWithLog(int orderId, int staffId, String newStatus, String reason, String note) {
        String getOldSql = "SELECT order_status FROM orders WHERE id = ?";
        String updateSql =
            "UPDATE orders SET order_status = ?, "
            + "cancel_reason = CASE WHEN ? IS NOT NULL AND ? <> '' THEN ? ELSE cancel_reason END, "
            + "updated_at = GETDATE() WHERE id = ?";
        String logSql =
            "INSERT INTO order_status_logs (order_id, staff_id, old_status, new_status, note) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            String oldStatus = null;
            try (PreparedStatement psOld = conn.prepareStatement(getOldSql)) {
                psOld.setInt(1, orderId);
                try (ResultSet rs = psOld.executeQuery()) {
                    if (rs.next()) {
                        oldStatus = rs.getString("order_status");
                    }
                }
            }
            try (PreparedStatement psUpd = conn.prepareStatement(updateSql)) {
                psUpd.setString(1, newStatus);
                psUpd.setString(2, reason);
                psUpd.setString(3, reason);
                psUpd.setString(4, reason);
                psUpd.setInt(5, orderId);
                psUpd.executeUpdate();
            }
            try (PreparedStatement psLog = conn.prepareStatement(logSql)) {
                psLog.setInt(1, orderId);
                psLog.setInt(2, staffId);
                psLog.setString(3, oldStatus);
                psLog.setString(4, newStatus);
                String fullNote = (reason != null && !reason.trim().isEmpty())
                        ? (note + " | Ly do: " + reason.trim())
                        : note;
                psLog.setString(5, fullNote);
                psLog.executeUpdate();
            }
            conn.commit();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void confirmPayment(int orderId, int staffId, String transactionCode) {
        String updOrder = "UPDATE orders SET payment_status = 'paid', updated_at = GETDATE() WHERE id = ?";
        String updPayment =
            "UPDATE payments SET payment_status = 'paid', paid_at = GETDATE(), "
            + "transaction_code = COALESCE(?, transaction_code) WHERE order_id = ?";
        String insPayment =
            "IF NOT EXISTS (SELECT 1 FROM payments WHERE order_id = ?) "
            + "INSERT INTO payments (order_id, payment_method, transaction_code, amount, payment_status, paid_at) "
            + "SELECT id, 'COD', ?, total_amount, 'paid', GETDATE() FROM orders WHERE id = ?";
        String insLog =
            "INSERT INTO order_status_logs (order_id, staff_id, old_status, new_status, note) "
            + "SELECT id, ?, order_status, order_status, N'Xac nhan thanh toan' FROM orders WHERE id = ?";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps1 = conn.prepareStatement(updOrder)) {
                ps1.setInt(1, orderId);
                ps1.executeUpdate();
            }
            try (PreparedStatement ps2 = conn.prepareStatement(updPayment)) {
                ps2.setString(1, transactionCode);
                ps2.setInt(2, orderId);
                ps2.executeUpdate();
            }
            try (PreparedStatement ps3 = conn.prepareStatement(insPayment)) {
                ps3.setInt(1, orderId);
                ps3.setString(2, transactionCode);
                ps3.setInt(3, orderId);
                ps3.executeUpdate();
            }
            try (PreparedStatement ps4 = conn.prepareStatement(insLog)) {
                ps4.setInt(1, staffId);
                ps4.setInt(2, orderId);
                ps4.executeUpdate();
            }
            conn.commit();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public List<StaffOrderDTO> findOrdersByCustomerId(int customerId) {
        List<StaffOrderDTO> list = new ArrayList<>();
        String sql =
            "SELECT id, order_code, shipping_address, total_amount, payment_status, order_status, created_at "
            + "FROM orders WHERE user_id = ? ORDER BY created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    StaffOrderDTO dto = new StaffOrderDTO();
                    dto.setId(rs.getInt("id"));
                    dto.setOrderCode(rs.getString("order_code"));
                    dto.setShippingAddress(rs.getString("shipping_address"));
                    dto.setTotalAmount(rs.getBigDecimal("total_amount"));
                    dto.setPaymentStatus(rs.getString("payment_status"));
                    dto.setOrderStatus(rs.getString("order_status"));
                    dto.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(dto);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }
}
