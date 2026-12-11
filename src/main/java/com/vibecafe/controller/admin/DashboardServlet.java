package com.vibecafe.controller.admin;

import com.vibecafe.dao.DashboardDAO;
import com.vibecafe.util.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int newOrdersCount = 0;
        BigDecimal todayRevenue = BigDecimal.ZERO;
        int activeProductsCount = 0;
        int lowStockCount = 0;
        List recentOrders = new ArrayList<>();

        String sqlNewOrders = "SELECT COUNT(*) FROM orders WHERE order_status = 'pending'";
        String sqlTodayRevenue = "SELECT COALESCE(SUM(total_amount), 0) FROM orders "
                + "WHERE CAST(created_at AS DATE) = CAST(GETDATE() AS DATE) AND order_status <> 'cancelled'";
        String sqlActiveProducts = "SELECT COUNT(*) FROM products WHERE status = 'active'";
        String sqlLowStock = "SELECT COUNT(*) FROM inventories WHERE quantity <= 10";
        String sqlRecentOrders = "SELECT TOP 5 id, order_code, recipient_name, total_amount, payment_status, order_status, created_at "
                + "FROM orders ORDER BY created_at DESC";

        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(sqlNewOrders); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    newOrdersCount = rs.getInt(1);
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlTodayRevenue); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    todayRevenue = rs.getBigDecimal(1);
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlActiveProducts); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    activeProductsCount = rs.getInt(1);
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlLowStock); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    lowStockCount = rs.getInt(1);
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(sqlRecentOrders); ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("orderCode", rs.getString("order_code"));
                    row.put("recipientName", rs.getNString("recipient_name"));
                    row.put("totalAmount", rs.getBigDecimal("total_amount"));
                    row.put("paymentStatus", rs.getString("payment_status"));
                    row.put("orderStatus", rs.getString("order_status"));
                    row.put("createdAt", rs.getTimestamp("created_at"));
                    recentOrders.add(row);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Không thể tải dữ liệu thống kê từ VibeCafeDB.");
        }

        String period = req.getParameter("period");
        String fromDateStr = req.getParameter("fromDate");
        String toDateStr = req.getParameter("toDate");
        Integer month = parseIntOrNull(req.getParameter("month"));
        Integer year = parseIntOrNull(req.getParameter("year"));

        java.sql.Date fromDate = null;
        java.sql.Date toDate = null;

        if ("month".equals(period)) {
            fromDateStr = null;
            toDateStr = null;
            if (year == null) {
                year = java.time.LocalDate.now().getYear();
            }
        } else if ("year".equals(period)) {
            fromDateStr = null;
            toDateStr = null;
            month = null;
        } else {
            month = null;
            year = null;
            if (fromDateStr != null && !fromDateStr.isBlank()) {
                fromDate = java.sql.Date.valueOf(fromDateStr.trim());
            }
            if (toDateStr != null && !toDateStr.isBlank()) {
                toDate = java.sql.Date.valueOf(toDateStr.trim());
            }
        }

        req.setAttribute("pageTitle", "Tổng Quan - Vibe Cafe Admin");
        req.setAttribute("newOrdersCount", newOrdersCount);
        req.setAttribute("todayRevenue", todayRevenue);
        req.setAttribute("activeProductsCount", activeProductsCount);
        req.setAttribute("lowStockCount", lowStockCount);
        req.setAttribute("recentOrders", recentOrders);
        req.setAttribute("revenue7DaysMap", dashboardDAO.getLast7DaysRevenue());
        req.setAttribute("categoryQtyMap", dashboardDAO.getSoldQuantityByCategory());

        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }

    private Integer parseIntOrNull(String raw) {
        if (raw == null || raw.trim().isEmpty()) {
            return null;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private void appendDateFilters(StringBuilder sql, List<Object> params,
            java.sql.Date fromDate, java.sql.Date toDate,
            Integer month, Integer year) {
        if (fromDate != null) {
            sql.append(" AND CAST(o.created_at AS DATE) >= ? ");
            params.add(fromDate);
        }
        if (toDate != null) {
            sql.append(" AND CAST(o.created_at AS DATE) <= ? ");
            params.add(toDate);
        }
        if (month != null) {
            sql.append(" AND MONTH(o.created_at) = ? ");
            params.add(month);
        }
        if (year != null) {
            sql.append(" AND YEAR(o.created_at) = ? ");
            params.add(year);
        }
    }
}
