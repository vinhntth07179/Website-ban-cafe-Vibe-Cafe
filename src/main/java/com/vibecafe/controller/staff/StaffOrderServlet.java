package com.vibecafe.controller.staff;

import com.vibecafe.dao.StaffOrderDAO;
import com.vibecafe.model.User;
import com.vibecafe.util.AlertHelper;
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
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String view = req.getParameter("view");
        String idParam = req.getParameter("id");

        if (("detail".equals(view) || "invoice".equals(view)) && idParam != null && !idParam.isBlank()) {
            try {
                int orderId = Integer.parseInt(idParam.trim());
                var order = staffOrderDAO.findOrderDetail(orderId);
                if (order == null) {
                    AlertHelper.setError(req, "Không tìm thấy đơn hàng #" + orderId + ".");
                    resp.sendRedirect(req.getContextPath() + "/staff/orders");
                    return;
                }
                req.setAttribute("order", order);
                String target = "invoice".equals(view)
                        ? "/WEB-INF/views/staff/orders/invoice.jsp"
                        : "/WEB-INF/views/staff/orders/detail.jsp";
                req.getRequestDispatcher(target).forward(req, resp);
                return;
            } catch (NumberFormatException e) {
                AlertHelper.setError(req, "Mã đơn hàng không hợp lệ.");
                resp.sendRedirect(req.getContextPath() + "/staff/orders");
                return;
            }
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
        resp.setCharacterEncoding("UTF-8");

        User staff = (User) req.getSession().getAttribute("user");
        int staffId = (staff != null) ? staff.getId() : 1;

        String action = req.getParameter("action");
        String orderIdParam = req.getParameter("orderId");
        String reason = req.getParameter("reason") != null ? req.getParameter("reason").trim() : "";

        int orderId;
        try {
            orderId = Integer.parseInt(orderIdParam.trim());
        } catch (Exception e) {
            AlertHelper.setError(req, "Mã đơn hàng không hợp lệ.");
            resp.sendRedirect(req.getContextPath() + "/staff/orders");
            return;
        }

        try {
            if ("confirm".equals(action)) {
                staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "confirmed", null, "Xac nhan don hang");
                AlertHelper.setSuccess(req, "Đã xác nhận đơn hàng #" + orderId + " thành công.");
            } else if ("reject".equals(action)) {
                staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "rejected", reason, "Tu choi don hang");
                AlertHelper.setSuccess(req, "Đã từ chối đơn hàng #" + orderId + ".");
            } else if ("cancel".equals(action)) {
                staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, "cancelled", reason, "Huy don hang");
                AlertHelper.setSuccess(req, "Đã hủy đơn hàng #" + orderId + ".");
            } else if ("status".equals(action)) {
                String newStatus = req.getParameter("newStatus");
                staffOrderDAO.updateOrderStatusWithLog(orderId, staffId, newStatus, null, "Cap nhat trang thai");
                AlertHelper.setSuccess(req, "Đã cập nhật trạng thái đơn hàng #" + orderId + " thành \"" + newStatus + "\".");
            } else if ("confirmPayment".equals(action)) {
                String txCode = req.getParameter("transactionCode") != null ? req.getParameter("transactionCode").trim() : "";
                staffOrderDAO.confirmPayment(orderId, staffId, txCode);
                AlertHelper.setSuccess(req, "Đã xác nhận thanh toán cho đơn hàng #" + orderId + ".");
            } else {
                AlertHelper.setError(req, "Thao tác xử lý đơn hàng không hợp lệ.");
            }
        } catch (Exception e) {
            AlertHelper.setError(req, "Xử lý đơn hàng #" + orderId + " thất bại.");
        }

        resp.sendRedirect(req.getContextPath() + "/staff/orders");
    }
}
