package com.vibecafe.controller.admin;

import com.vibecafe.dao.OrderDAO;
import com.vibecafe.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/orders")
public class OrderServlet extends HttpServlet {

    private final OrderDAO dao = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int orderId = Integer.parseInt(idParam);
                Order order = dao.findById(orderId);
                if (order != null) {
                    req.setAttribute("pageTitle", "Sửa Đơn Hàng " + order.getOrderCode() + " - Vibe Cafe");
                    req.setAttribute("order", order);
                    req.getRequestDispatcher("/WEB-INF/views/admin/orders/form.jsp").forward(req, resp);
                    return;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
            return;
        }
        if ("detail".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int orderId = Integer.parseInt(idParam);
                Order order = dao.findById(orderId);
                if (order != null) {
                    req.setAttribute("pageTitle", "Chi Tiết Đơn Hàng " + order.getOrderCode() + " - Vibe Cafe");
                    req.setAttribute("order", order);
                    req.setAttribute("orderItems", dao.findItemsByOrderId(orderId));
                    req.setAttribute("payments", dao.findPaymentsByOrderId(orderId));
                    req.getRequestDispatcher("/WEB-INF/views/admin/orders/detail.jsp").forward(req, resp);
                    return;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Đơn Hàng - Vibe Cafe");
        req.setAttribute("orders", dao.findAll(
                req.getParameter("q"), req.getParameter("orderStatus"), req.getParameter("paymentStatus")));
        req.getRequestDispatcher("/WEB-INF/views/admin/orders/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String orderStatus = req.getParameter("orderStatus");
        String paymentStatus = req.getParameter("paymentStatus");
        dao.updateStatus(id, orderStatus, paymentStatus);

        String redirectTo = req.getParameter("redirectTo");
        if ("detail".equals(redirectTo)) {
            resp.sendRedirect(req.getContextPath() + "/admin/orders?action=detail&id=" + id);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
        }
    }
}
