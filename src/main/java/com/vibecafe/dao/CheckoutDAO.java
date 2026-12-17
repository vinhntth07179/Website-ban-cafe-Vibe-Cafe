package com.vibecafe.dao;

import com.vibecafe.model.OrderSummary;
import com.vibecafe.util.DBUtil;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.UUID;

/** Creates customer orders from the database cart and retrieves owned order summaries. */
public class CheckoutDAO {

    /**
     * Creates an order, its item snapshots and a pending payment record in one transaction.
     * Returns the order code, or null if the cart has no currently active items / creation fails.
     */
    public String createOrder(int userId, String recipientName, String phone,
                              String shippingAddress, String paymentMethod) {
        if (userId <= 0 || !isAllowedPaymentMethod(paymentMethod)) return null;

        final String orderCode = "VC" + UUID.randomUUID().toString().replace("-", "").substring(0, 12).toUpperCase();
        final BigDecimal shippingFee = BigDecimal.ZERO; // No active shipping fee configuration is supplied yet.
        final String cartSql = "SELECT c.id AS cart_id, ci.variant_id, ci.quantity, "
                + "p.name AS product_name, pv.variant_name, pv.sku, "
                + "CASE WHEN pv.sale_price IS NOT NULL AND pv.sale_price > 0 THEN pv.sale_price ELSE pv.price END AS unit_price "
                + "FROM carts c WITH (UPDLOCK, HOLDLOCK) "
                + "JOIN cart_items ci WITH (UPDLOCK, HOLDLOCK) ON ci.cart_id = c.id "
                + "JOIN product_variants pv ON pv.id = ci.variant_id "
                + "JOIN products p ON p.id = pv.product_id "
                + "WHERE c.user_id = ? AND pv.status = 'active' AND p.status = 'active' "
                + "ORDER BY ci.id";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int cartId = -1;
                BigDecimal subtotal = BigDecimal.ZERO;
                try (PreparedStatement ps = conn.prepareStatement(cartSql)) {
                    ps.setInt(1, userId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            if (cartId < 0) cartId = rs.getInt("cart_id");
                            BigDecimal line = rs.getBigDecimal("unit_price")
                                    .multiply(BigDecimal.valueOf(rs.getInt("quantity")));
                            subtotal = subtotal.add(line);
                        }
                    }
                }
                if (cartId < 0 || subtotal.compareTo(BigDecimal.ZERO) <= 0) {
                    conn.rollback();
                    return null;
                }
                BigDecimal total = subtotal.add(shippingFee);

                String insertOrder = "INSERT INTO orders (user_id, address_id, shipping_method_id, order_code, "
                        + "recipient_name, recipient_phone, shipping_address, subtotal, discount_amount, "
                        + "shipping_fee, total_amount, payment_status, order_status) "
                        + "VALUES (?, NULL, NULL, ?, ?, ?, ?, ?, 0, ?, ?, 'unpaid', 'pending')";
                int orderId;
                try (PreparedStatement ps = conn.prepareStatement(insertOrder, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, userId);
                    ps.setString(2, orderCode);
                    ps.setNString(3, recipientName);
                    ps.setString(4, phone);
                    ps.setNString(5, shippingAddress);
                    ps.setBigDecimal(6, subtotal);
                    ps.setBigDecimal(7, shippingFee);
                    ps.setBigDecimal(8, total);
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) throw new SQLException("Order ID was not generated.");
                        orderId = keys.getInt(1);
                    }
                }

                String insertItems = "INSERT INTO order_items (order_id, variant_id, product_name, variant_name, sku, price, quantity, subtotal) "
                        + "SELECT ?, pv.id, p.name, pv.variant_name, pv.sku, "
                        + "CASE WHEN pv.sale_price IS NOT NULL AND pv.sale_price > 0 THEN pv.sale_price ELSE pv.price END, "
                        + "ci.quantity, ci.quantity * CASE WHEN pv.sale_price IS NOT NULL AND pv.sale_price > 0 THEN pv.sale_price ELSE pv.price END "
                        + "FROM cart_items ci JOIN product_variants pv ON pv.id = ci.variant_id "
                        + "JOIN products p ON p.id = pv.product_id WHERE ci.cart_id = ? "
                        + "AND pv.status = 'active' AND p.status = 'active'";
                try (PreparedStatement ps = conn.prepareStatement(insertItems)) {
                    ps.setInt(1, orderId);
                    ps.setInt(2, cartId);
                    int inserted = ps.executeUpdate();
                    if (inserted == 0) throw new SQLException("No active cart items could be copied to the order.");
                }

                // Recalculate from the saved order-item snapshots so order/payment totals match exactly.
                try (PreparedStatement ps = conn.prepareStatement(
                        "SELECT COALESCE(SUM(subtotal), 0) AS saved_subtotal FROM order_items WHERE order_id = ?")) {
                    ps.setInt(1, orderId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) throw new SQLException("Could not calculate the order total.");
                        subtotal = rs.getBigDecimal("saved_subtotal");
                        total = subtotal.add(shippingFee);
                    }
                }
                try (PreparedStatement ps = conn.prepareStatement(
                        "UPDATE orders SET subtotal = ?, total_amount = ? WHERE id = ?")) {
                    ps.setBigDecimal(1, subtotal);
                    ps.setBigDecimal(2, total);
                    ps.setInt(3, orderId);
                    ps.executeUpdate();
                }

                String insertPayment = "INSERT INTO payments (order_id, payment_method, amount, payment_status) VALUES (?, ?, ?, 'pending')";
                try (PreparedStatement ps = conn.prepareStatement(insertPayment)) {
                    ps.setInt(1, orderId);
                    ps.setString(2, paymentMethod);
                    ps.setBigDecimal(3, total);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = conn.prepareStatement("DELETE FROM cart_items WHERE cart_id = ?")) {
                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement("UPDATE carts SET updated_at = GETDATE() WHERE id = ?")) {
                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }

                conn.commit();
                return orderCode;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
            return null;
        }
    }

    public OrderSummary findOrderForUser(String orderCode, int userId) {
        String sql = "SELECT TOP 1 o.id, o.order_code, o.recipient_name, o.recipient_phone, o.shipping_address, "
                + "o.subtotal, o.shipping_fee, o.total_amount, o.payment_status, o.order_status, p.payment_method "
                + "FROM orders o LEFT JOIN payments p ON p.order_id = o.id "
                + "WHERE o.order_code = ? AND o.user_id = ? ORDER BY p.id DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderCode);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    OrderSummary order = new OrderSummary();
                    order.setId(rs.getInt("id"));
                    order.setOrderCode(rs.getString("order_code"));
                    order.setRecipientName(rs.getNString("recipient_name"));
                    order.setRecipientPhone(rs.getString("recipient_phone"));
                    order.setShippingAddress(rs.getNString("shipping_address"));
                    order.setSubtotal(rs.getBigDecimal("subtotal"));
                    order.setShippingFee(rs.getBigDecimal("shipping_fee"));
                    order.setTotalAmount(rs.getBigDecimal("total_amount"));
                    order.setPaymentStatus(rs.getString("payment_status"));
                    order.setOrderStatus(rs.getString("order_status"));
                    order.setPaymentMethod(rs.getString("payment_method"));
                    return order;
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    private boolean isAllowedPaymentMethod(String method) {
        return "COD".equals(method) || "BANKING".equals(method)
                || "ZALOPAY".equals(method) || "MOMO".equals(method) || "VNPAY".equals(method);
    }
}
