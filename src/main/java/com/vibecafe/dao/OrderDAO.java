package com.vibecafe.dao;

import com.vibecafe.model.Order;
import com.vibecafe.model.OrderItem;
import com.vibecafe.util.DBUtil;
import com.vibecafe.model.Payment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public List<Order> findAll(String q, String orderStatus, String paymentStatus) {
        List<Order> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM orders WHERE 1=1");
        if (q != null && !q.isBlank()) {
            sql.append(" AND (order_code LIKE ? OR recipient_name LIKE ? OR recipient_phone LIKE ?)");
        }
        if (orderStatus != null && !orderStatus.isBlank() && !"all".equals(orderStatus)) {
            sql.append(" AND order_status = ?");
        }
        if (paymentStatus != null && !paymentStatus.isBlank() && !"all".equals(paymentStatus)) {
            sql.append(" AND payment_status = ?");
        }
        sql.append(" ORDER BY created_at DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (q != null && !q.isBlank()) {
                String kw = "%" + q.trim() + "%";
                ps.setString(i++, kw);
                ps.setNString(i++, kw);
                ps.setString(i++, kw);
            }
            if (orderStatus != null && !orderStatus.isBlank() && !"all".equals(orderStatus)) {
                ps.setString(i++, orderStatus);
            }
            if (paymentStatus != null && !paymentStatus.isBlank() && !"all".equals(paymentStatus)) {
                ps.setString(i++, paymentStatus);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Order findById(int id) {
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapOrder(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<OrderItem> findItemsByOrderId(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ? ORDER BY id ASC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                int vid = rs.getInt("variant_id");
                item.setVariantId(rs.wasNull() ? null : vid);
                item.setProductName(rs.getNString("product_name"));
                item.setVariantName(rs.getNString("variant_name"));
                item.setSku(rs.getString("sku"));
                item.setPrice(rs.getBigDecimal("price"));
                item.setQuantity(rs.getInt("quantity"));
                item.setSubtotal(rs.getBigDecimal("subtotal"));
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public List<Payment> findPaymentsByOrderId(int orderId) {
        List<Payment> payments = new ArrayList<>();
        String sql = "SELECT * FROM payments WHERE order_id = ? ORDER BY created_at DESC, id DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Payment p = new Payment();
                p.setId(rs.getInt("id"));
                p.setOrderId(rs.getInt("order_id"));
                p.setPaymentMethod(rs.getString("payment_method"));
                p.setTransactionCode(rs.getString("transaction_code"));
                p.setAmount(rs.getBigDecimal("amount"));
                p.setPaymentStatus(rs.getString("payment_status"));
                p.setPaidAt(rs.getTimestamp("paid_at"));
                p.setCreatedAt(rs.getTimestamp("created_at"));
                payments.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payments;
    }

    public boolean updateStatus(int id, String orderStatus, String paymentStatus) {
        String sql = "UPDATE orders SET order_status = ?, payment_status = ?, updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderStatus);
            ps.setString(2, paymentStatus);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setOrderCode(rs.getString("order_code"));
        o.setRecipientName(rs.getNString("recipient_name"));
        o.setRecipientPhone(rs.getString("recipient_phone"));
        o.setShippingAddress(rs.getNString("shipping_address"));
        o.setSubtotal(rs.getBigDecimal("subtotal"));
        o.setDiscountAmount(rs.getBigDecimal("discount_amount"));
        o.setShippingFee(rs.getBigDecimal("shipping_fee"));
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setPaymentStatus(rs.getString("payment_status"));
        o.setOrderStatus(rs.getString("order_status"));
        o.setNote(rs.getNString("note"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        return o;
    }
}
