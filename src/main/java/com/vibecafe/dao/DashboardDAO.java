package com.vibecafe.dao;

import com.vibecafe.model.DashboardStats;
import com.vibecafe.model.Order;
import java.sql.ResultSetMetaData;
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

    public DashboardStats getStats(String period, java.sql.Date fromDate, java.sql.Date toDate,
            Integer month, Integer year) {
        DashboardStats stats = new DashboardStats();

        try (Connection conn = DBUtil.getConnection()) {
            // 1. Đếm đơn pending
            String pendingSql = "SELECT COUNT(*) FROM orders WHERE LOWER(order_status) = 'pending'";
            try (PreparedStatement ps = conn.prepareStatement(pendingSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setPendingOrdersCount(rs.getInt(1));
                }
            }

            // 2. Doanh thu hôm nay (hoặc trong khoảng lọc nếu đang lọc)
            StringBuilder revSumSql = new StringBuilder(
                    "SELECT COALESCE(SUM(o.total_amount), 0) FROM orders o "
                    + "WHERE LOWER(o.order_status) NOT IN ('cancelled', 'rejected') ");
            List<Object> revSumParams = new ArrayList<>();
            boolean hasFilter = (fromDate != null || toDate != null || month != null || year != null);
            if (hasFilter) {
                appendOrderFilters(revSumSql, revSumParams, fromDate, toDate, month, year);
            } else {
                revSumSql.append("AND CAST(o.created_at AS DATE) = CAST(GETDATE() AS DATE) ");
            }
            try (PreparedStatement ps = conn.prepareStatement(revSumSql.toString())) {
                bindParams(ps, revSumParams);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        stats.setTodayRevenue(rs.getDouble(1));
                    }
                }
            }

            // 3. Sản phẩm khả dụng
            String prodSql = "SELECT COUNT(*) FROM products WHERE LOWER(status) = 'active'";
            try (PreparedStatement ps = conn.prepareStatement(prodSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setAvailableProductsCount(rs.getInt(1));
                }
            }

            // 4. Biểu đồ doanh thu theo tháng (nếu lọc theo năm) hoặc theo ngày
            List<String> revLabels = new ArrayList<>();
            List<Double> revValues = new ArrayList<>();
            if ("year".equalsIgnoreCase(period)) {
                stats.setRevenueChartTitle("Doanh Thu Theo Tháng - Năm " + (year != null ? year : java.time.LocalDate.now().getYear()) + " (VNĐ)");
                StringBuilder byMonthSql = new StringBuilder(
                        "SELECT MONTH(o.created_at) AS m, COALESCE(SUM(o.total_amount), 0) AS total "
                        + "FROM orders o WHERE LOWER(o.order_status) NOT IN ('cancelled', 'rejected') ");
                List<Object> mParams = new ArrayList<>();
                appendOrderFilters(byMonthSql, mParams, null, null, null, year);
                byMonthSql.append("GROUP BY MONTH(o.created_at) ORDER BY m ASC");

                try (PreparedStatement ps = conn.prepareStatement(byMonthSql.toString())) {
                    bindParams(ps, mParams);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            revLabels.add("Tháng " + rs.getInt("m"));
                            revValues.add(rs.getDouble("total"));
                        }
                    }
                }
            } else {
                stats.setRevenueChartTitle(hasFilter ? "Doanh Thu Theo Ngày (VNĐ)" : "Doanh Thu 7 Ngày Gần Nhất (VNĐ)");
                StringBuilder byDaySql = new StringBuilder(
                        "SELECT CAST(o.created_at AS DATE) AS d, COALESCE(SUM(o.total_amount), 0) AS total "
                        + "FROM orders o WHERE LOWER(o.order_status) NOT IN ('cancelled', 'rejected') ");
                List<Object> dParams = new ArrayList<>();
                if (hasFilter) {
                    appendOrderFilters(byDaySql, dParams, fromDate, toDate, month, year);
                } else {
                    byDaySql.append("AND CAST(o.created_at AS DATE) >= DATEADD(day, -6, CAST(GETDATE() AS DATE)) ");
                }
                byDaySql.append("GROUP BY CAST(o.created_at AS DATE) ORDER BY d ASC");

                java.time.format.DateTimeFormatter fmt = java.time.format.DateTimeFormatter.ofPattern("dd/MM");
                try (PreparedStatement ps = conn.prepareStatement(byDaySql.toString())) {
                    bindParams(ps, dParams);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            java.sql.Date sqlDate = rs.getDate("d");
                            revLabels.add(sqlDate != null ? sqlDate.toLocalDate().format(fmt) : "");
                            revValues.add(rs.getDouble("total"));
                        }
                    }
                }
            }
            stats.setRevenueLabels(revLabels);
            stats.setRevenueValues(revValues);

            // 5. Biểu đồ số lượng bán theo danh mục
            StringBuilder catSql = new StringBuilder(
                    "SELECT c.name AS cat_name, COALESCE(SUM(oi.quantity), 0) AS qty "
                    + "FROM order_items oi "
                    + "JOIN orders o ON oi.order_id = o.id "
                    + "JOIN product_variants pv ON oi.variant_id = pv.id "
                    + "JOIN products p ON pv.product_id = p.id "
                    + "JOIN categories c ON p.category_id = c.id "
                    + "WHERE LOWER(o.order_status) NOT IN ('cancelled', 'rejected') ");
            List<Object> catParams = new ArrayList<>();
            if (hasFilter) {
                appendOrderFilters(catSql, catParams, fromDate, toDate, month, year);
            }
            catSql.append("GROUP BY c.name ORDER BY qty DESC");

            List<String> cLabels = new ArrayList<>();
            List<Integer> cValues = new ArrayList<>();
            try (PreparedStatement ps = conn.prepareStatement(catSql.toString())) {
                bindParams(ps, catParams);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        cLabels.add(rs.getNString("cat_name"));
                        cValues.add(rs.getInt("qty"));
                    }
                }
            }
            stats.setCategoryLabels(cLabels);
            stats.setCategoryValues(cValues);

            // 6. Đơn hàng gần đây theo bộ lọc
            StringBuilder ordSql = new StringBuilder(
                    "SELECT TOP 10 o.* FROM orders o WHERE 1=1 ");
            List<Object> ordParams = new ArrayList<>();
            if (hasFilter) {
                appendOrderFilters(ordSql, ordParams, fromDate, toDate, month, year);
            }
            ordSql.append("ORDER BY o.created_at DESC, o.id DESC");

            List<Order> orders = new ArrayList<>();
            try (PreparedStatement ps = conn.prepareStatement(ordSql.toString())) {
                bindParams(ps, ordParams);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        orders.add(mapOrder(rs)); // dùng hàm mapOrder sẵn có trong DAO/OrderDAO của bạn
                    }
                }
            }
            stats.setRecentOrders(orders);

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return stats;
    }

    private void appendOrderFilters(StringBuilder sql, List<Object> params,
            java.sql.Date fromDate, java.sql.Date toDate,
            Integer month, Integer year) {
        if (fromDate != null) {
            sql.append("AND CAST(o.created_at AS DATE) >= ? ");
            params.add(fromDate);
        }
        if (toDate != null) {
            sql.append("AND CAST(o.created_at AS DATE) <= ? ");
            params.add(toDate);
        }
        if (month != null) {
            sql.append("AND MONTH(o.created_at) = ? ");
            params.add(month);
        }
        if (year != null) {
            sql.append("AND YEAR(o.created_at) = ? ");
            params.add(year);
        }
    }

    private void bindParams(PreparedStatement ps, List<Object> params) throws SQLException {
        for (int i = 0; i < params.size(); i++) {
            ps.setObject(i + 1, params.get(i));
        }
    }

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));

        if (hasColumn(rs, "order_code")) {
            o.setOrderCode(rs.getString("order_code"));
        }
        if (hasColumn(rs, "recipient_name")) {
            o.setRecipientName(rs.getNString("recipient_name"));
        } else if (hasColumn(rs, "customer_name")) {
            o.setRecipientName(rs.getNString("customer_name"));
        }
        if (hasColumn(rs, "total_amount")) {
            o.setTotalAmount(rs.getBigDecimal("total_amount"));
        }
        if (hasColumn(rs, "payment_status")) {
            o.setPaymentStatus(rs.getString("payment_status"));
        }
        if (hasColumn(rs, "order_status")) {
            o.setOrderStatus(rs.getString("order_status"));
        } else if (hasColumn(rs, "status")) {
            o.setOrderStatus(rs.getString("status"));
        }
        if (hasColumn(rs, "created_at")) {
            o.setCreatedAt(rs.getTimestamp("created_at"));
        }

        return o;
    }

    private boolean hasColumn(ResultSet rs, String columnName) {
        try {
            ResultSetMetaData meta = rs.getMetaData();
            int count = meta.getColumnCount();
            for (int i = 1; i <= count; i++) {
                if (columnName.equalsIgnoreCase(meta.getColumnLabel(i))
                        || columnName.equalsIgnoreCase(meta.getColumnName(i))) {
                    return true;
                }
            }
        } catch (SQLException ignored) {
        }
        return false;
    }
}
