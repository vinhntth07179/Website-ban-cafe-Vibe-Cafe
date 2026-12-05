package com.vibecafe.dao;

import com.vibecafe.model.Order;
import com.vibecafe.util.DBUtil;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class DashboardDAO {

    public int countPendingOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE order_status = 'pending'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public BigDecimal getTodayRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) "
                + "FROM orders "
                + "WHERE CAST(created_at AS DATE) = CAST(GETDATE() AS DATE) "
                + "AND order_status <> 'cancelled'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                BigDecimal val = rs.getBigDecimal(1);
                return val != null ? val : BigDecimal.ZERO;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    public int countActiveProducts() {
        String sql = "SELECT COUNT(*) FROM products WHERE status = 'active'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countLowStock(int threshold) {
        String sql = "SELECT COUNT(*) FROM inventories WHERE quantity <= ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, threshold);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Order> getRecentOrders(int limit) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT TOP (?) * FROM orders ORDER BY created_at DESC, id DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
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
                    list.add(o);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, BigDecimal> getLast7DaysRevenue() {
        Map<String, BigDecimal> map = new LinkedHashMap<>();
        String sql = "WITH Days AS ("
                + "    SELECT CAST(DATEADD(DAY, -6, GETDATE()) AS DATE) AS d "
                + "    UNION ALL "
                + "    SELECT DATEADD(DAY, 1, d) "
                + "    FROM Days "
                + "    WHERE d < CAST(GETDATE() AS DATE)"
                + ") "
                + "SELECT FORMAT(d.d, 'dd/MM') AS day_label, "
                + "       COALESCE(SUM(o.total_amount), 0) AS revenue "
                + "FROM Days d "
                + "LEFT JOIN orders o "
                + "    ON CAST(o.created_at AS DATE) = d.d "
                + "   AND o.order_status <> 'cancelled' "
                + "GROUP BY d.d, FORMAT(d.d, 'dd/MM') "
                + "ORDER BY d.d ASC "
                + "OPTION (MAXRECURSION 10)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                BigDecimal rev = rs.getBigDecimal("revenue");
                map.put(rs.getString("day_label"), rev != null ? rev : BigDecimal.ZERO);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return map;
    }

    public Map<String, Integer> getSoldQuantityByCategory() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT c.name AS category_name, "
                + "       COALESCE(SUM(oi.quantity), 0) AS total_qty "
                + "FROM categories c "
                + "LEFT JOIN products p ON p.category_id = c.id "
                + "LEFT JOIN product_variants pv ON pv.product_id = p.id "
                + "LEFT JOIN order_items oi ON oi.variant_id = pv.id "
                + "LEFT JOIN orders o ON o.id = oi.order_id AND o.order_status <> 'cancelled' "
                + "GROUP BY c.id, c.name "
                + "ORDER BY total_qty DESC, c.name ASC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getNString("category_name"), rs.getInt("total_qty"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return map;
    }
}
