package com.vibecafe.controller.admin;

import com.vibecafe.dao.OrderDAO;
import com.vibecafe.model.Order;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/orders")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int orderId = Integer.parseInt(idParam.trim());
                Order order = orderDAO.findById(orderId);
                if (order != null) {
                    req.setAttribute("pageTitle", "Sửa Đơn Hàng " + order.getOrderCode() + " - Vibe Cafe");
                    req.setAttribute("order", order);
                    req.getRequestDispatcher("/WEB-INF/views/admin/orders/form.jsp").forward(req, resp);
                    return;
                }
            }
            AlertHelper.setError(req, "Không tìm thấy đơn hàng cần sửa.");
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
            return;
        }
        if ("detail".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int orderId = Integer.parseInt(idParam.trim());
                Order order = orderDAO.findById(orderId);
                if (order != null) {
                    req.setAttribute("pageTitle", "Chi Tiết Đơn Hàng " + order.getOrderCode() + " - Vibe Cafe");
                    req.setAttribute("order", order);
                    req.setAttribute("orderItems", orderDAO.findItemsByOrderId(orderId));
                    req.setAttribute("payments", orderDAO.findPaymentsByOrderId(orderId));
                    req.getRequestDispatcher("/WEB-INF/views/admin/orders/detail.jsp").forward(req, resp);
                    return;
                }
            }
            AlertHelper.setError(req, "Không tìm thấy chi tiết đơn hàng.");
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
            return;
        }
        if ("print".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int orderId = Integer.parseInt(idParam.trim());
                Order order = orderDAO.findById(orderId);
                if (order != null) {
                    req.setAttribute("pageTitle", "Hóa Đơn #" + order.getOrderCode() + " - Vibe Cafe");
                    req.setAttribute("order", order);
                    req.setAttribute("orderItems", orderDAO.findItemsByOrderId(orderId));
                    req.setAttribute("payments", orderDAO.findPaymentsByOrderId(orderId));
                    req.getRequestDispatcher("/WEB-INF/views/admin/orders/invoice.jsp").forward(req, resp);
                    return;
                }
            }
            AlertHelper.setError(req, "Không tìm thấy hóa đơn cần in.");
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Đơn Hàng - Vibe Cafe");
        req.setAttribute("orders", orderDAO.findAll(
                req.getParameter("q"), req.getParameter("orderStatus"), req.getParameter("paymentStatus")));
        req.getRequestDispatcher("/WEB-INF/views/admin/orders/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(req.getParameter("id").trim());
        String orderStatus = req.getParameter("orderStatus");
        String paymentStatus = req.getParameter("paymentStatus");

        boolean ok = orderDAO.updateStatus(id, orderStatus, paymentStatus);
        Order updatedOrder = orderDAO.findById(id);
        String label = (updatedOrder != null && updatedOrder.getOrderCode() != null)
                ? updatedOrder.getOrderCode()
                : ("#" + id);

        if (ok) {
            AlertHelper.setSuccess(req, "Đã cập nhật trạng thái đơn hàng " + label + " thành công.");
        } else {
            AlertHelper.setError(req, "Cập nhật trạng thái đơn hàng " + label + " thất bại.");
        }

        String redirectTo = req.getParameter("redirectTo");
        if ("detail".equals(redirectTo)) {
            resp.sendRedirect(req.getContextPath() + "/admin/orders?action=detail&id=" + id);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
        }
    }
}
