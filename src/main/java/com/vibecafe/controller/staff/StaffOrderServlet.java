package com.vibecafe.controller.staff;

import com.vibecafe.dao.StaffOrderDAO;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/staff/orders")
public class StaffOrderServlet extends HttpServlet {

    private final StaffOrderDAO staffOrderDAO = new StaffOrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String view = req.getParameter("view");
        String idParam = req.getParameter("id");

        if (("detail".equals(view) || "invoice".equals(view)) && idParam != null && !idParam.isBlank()) {
            int orderId = Integer.parseInt(idParam);
            req.setAttribute("order", staffOrderDAO.findOrderDetail(orderId));
            String target = "invoice".equals(view)
                    ? "/WEB-INF/views/staff/orders/invoice.jsp"
                    : "/WEB-INF/views/staff/orders/detail.jsp";
            req.getRequestDispatcher(target).forward(req, resp);
            return;
        }

        req.setAttribute("orders", staffOrderDAO.searchOrders(
                req.getParameter("keyword"),
                req.getParameter("status"),
                req.getParameter("date"),
                req.getParameter("paymentMethod")
        ));
        req.getRequestDispatcher("/WEB-INF/views/staff/orders/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User staff = (User) req.getSession().getAttribute("user");
        int staffId = (staff != null) ? staff.getId() : 1;

        String action = req.getParameter("action");
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        String reason = req.getParameter("reason");

        if ("confirm".equals(action)) {
            staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "confirmed", null, "Xac nhan don hang");
        } else if ("reject".equals(action)) {
            staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "rejected", reason, "Tu choi don hang");
        } else if ("cancel".equals(action)) {
            staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "cancelled", reason, "Huy don hang");
        } else if ("status".equals(action)) {
            staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, req.getParameter("newStatus"), null, "Cap nhat trang thai");
        } else if ("confirmPayment".equals(action)) {
            staffOrderDAO.confirmPayment(orderId, staffId, req.getParameter("transactionCode"));
        }

        resp.sendRedirect(req.getContextPath() + "/staff/orders");
    }
}
