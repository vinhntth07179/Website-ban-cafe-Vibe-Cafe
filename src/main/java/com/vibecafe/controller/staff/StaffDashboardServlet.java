package com.vibecafe.controller.staff;

import com.vibecafe.dao.DashboardDAO;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "StaffDashboardServlet", urlPatterns = {"/staff/dashboard"})
public class StaffDashboardServlet extends HttpServlet {

    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        try {
            int lowStockThreshold = 10;
            int pendingCount = dashboardDAO.countPendingOrders();
            int lowStockCount = dashboardDAO.countLowStock(lowStockThreshold);

            req.setAttribute("pageTitle", "Khu Vực Nhân Viên - Vibe Cafe");
            req.setAttribute("pendingOrdersCount", pendingCount);
            req.setAttribute("lowStockCount", lowStockCount);
            req.setAttribute("recentOrders", dashboardDAO.getRecentOrders(10));

            if (lowStockCount > 0) {
                AlertHelper.setError(req, "Cảnh báo: có " + lowStockCount + " mặt hàng sắp hết tồn kho (dưới " + lowStockThreshold + ").");
            }
        } catch (Exception e) {
            AlertHelper.setError(req, "Không thể tải đầy đủ dữ liệu tổng quan khu vực nhân viên.");
        }

        req.getRequestDispatcher("/WEB-INF/views/staff/dashboard.jsp").forward(req, resp);
    }
}
