package com.vibecafe.controller.admin;

import com.vibecafe.dao.DashboardDAO;
import com.vibecafe.model.DashboardStats;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String period = req.getParameter("period");
        if (period == null || period.isBlank()) {
            period = "range";
        }

        String fromDateStr = req.getParameter("fromDate");
        String toDateStr = req.getParameter("toDate");
        Integer month = parseIntOrNull(req.getParameter("month"));
        Integer year = parseIntOrNull(req.getParameter("year"));

        java.sql.Date fromDate = null;
        java.sql.Date toDate = null;

        if ("month".equalsIgnoreCase(period)) {
            fromDateStr = null;
            toDateStr = null;
            if (year == null) {
                year = java.time.LocalDate.now().getYear();
            }
        } else if ("year".equalsIgnoreCase(period)) {
            fromDateStr = null;
            toDateStr = null;
            month = null;
            if (year == null) {
                year = java.time.LocalDate.now().getYear();
            }
        } else {
            period = "range";
            month = null;
            year = null;
            java.sql.Date rawFrom = parseSqlDateOrNull(fromDateStr);
            java.sql.Date rawTo = parseSqlDateOrNull(toDateStr);
            if ((fromDateStr != null && !fromDateStr.isBlank() && rawFrom == null)
                    || (toDateStr != null && !toDateStr.isBlank() && rawTo == null)) {
                AlertHelper.setError(req, "Định dạng ngày lọc không hợp lệ.");
            }
            fromDate = rawFrom;
            toDate = rawTo;
            if (fromDate != null && toDate != null && fromDate.after(toDate)) {
                java.sql.Date tmp = fromDate;
                fromDate = toDate;
                toDate = tmp;
                AlertHelper.setSuccess(req, "Đã tự động đảo lại khoảng ngày lọc cho đúng thứ tự.");
            }
        }

        req.setAttribute("period", period);
        req.setAttribute("fromDate", fromDate != null ? fromDate.toString() : "");
        req.setAttribute("toDate", toDate != null ? toDate.toString() : "");
        req.setAttribute("month", month);
        req.setAttribute("year", year);

        DashboardStats stats = dashboardDAO.getStats(period, fromDate, toDate, month, year);

        req.setAttribute("pendingOrdersCount", stats.getPendingOrdersCount());
        req.setAttribute("todayRevenue", stats.getTodayRevenue());
        req.setAttribute("availableProductsCount", stats.getAvailableProductsCount());
        req.setAttribute("revenueChartTitle", stats.getRevenueChartTitle());
        req.setAttribute("revenueLabels", stats.getRevenueLabels());
        req.setAttribute("revenueValues", stats.getRevenueValues());
        req.setAttribute("categoryLabels", stats.getCategoryLabels());
        req.setAttribute("categoryValues", stats.getCategoryValues());
        req.setAttribute("recentOrders", stats.getRecentOrders());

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

    private java.sql.Date parseSqlDateOrNull(String raw) {
        if (raw == null || raw.trim().isEmpty()) {
            return null;
        }
        try {
            return java.sql.Date.valueOf(raw.trim());
        } catch (IllegalArgumentException e) {
            return null;
        }
    }
}
