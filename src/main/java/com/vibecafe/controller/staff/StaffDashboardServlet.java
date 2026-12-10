package com.vibecafe.controller.staff;

import com.vibecafe.dao.DashboardDAO;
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
        req.setAttribute("pageTitle", "Khu Vực Nhân Viên - Vibe Cafe");
        req.setAttribute("pendingOrdersCount", dashboardDAO.countPendingOrders());
        req.setAttribute("lowStockCount", dashboardDAO.countLowStock(10));
        req.setAttribute("recentOrders", dashboardDAO.getRecentOrders(10));
        req.getRequestDispatcher("/WEB-INF/views/staff/dashboard.jsp").forward(req, resp);
    }
}
