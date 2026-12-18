package com.vibecafe.controller.staff;

import com.vibecafe.dao.DashboardDAO;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;

@WebServlet(name = "StaffDashboardServlet", urlPatterns = {"/staff/dashboard"})
public class StaffDashboardServlet extends HttpServlet {

    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        req.setAttribute("pageTitle", "Khu Vực Nhân Viên - Vibe Cafe");

        try {
            int pendingCount = dashboardDAO.countPendingOrders();
            int activeProductsCount = dashboardDAO.countActiveProducts();

            req.setAttribute("pendingOrdersCount", pendingCount);
            req.setAttribute("activeProductsCount", activeProductsCount);
            req.setAttribute("recentOrders", dashboardDAO.getRecentOrders(10));
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("pendingOrdersCount", 0);
            req.setAttribute("activeProductsCount", 0);
            req.setAttribute("recentOrders", Collections.emptyList());
            AlertHelper.setError(req, "Không thể tải đầy đủ dữ liệu tổng quan khu vực nhân viên.");
        }

        req.getRequestDispatcher("/WEB-INF/views/staff/dashboard.jsp").forward(req, resp);
    }
}
