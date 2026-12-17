package com.vibecafe.controller.staff;

import com.vibecafe.dao.StaffCustomerDAO;
import com.vibecafe.dao.StaffOrderDAO;
import com.vibecafe.model.User;
import com.vibecafe.model.StaffCustomerDTO;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/staff/customers")
public class StaffCustomerServlet extends HttpServlet {

    private final StaffCustomerDAO staffCustomerDAO = new StaffCustomerDAO();
    private final StaffOrderDAO staffOrderDAO = new StaffOrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String keyword = req.getParameter("keyword");
        String customerIdParam = req.getParameter("customerId");

        req.setAttribute("customers", staffCustomerDAO.searchCustomers(keyword));

        if (customerIdParam != null && !customerIdParam.isBlank()) {
            try {
                int customerId = Integer.parseInt(customerIdParam.trim());
                StaffCustomerDTO selectedCustomer = staffCustomerDAO.findCustomerById(customerId);
                if (selectedCustomer == null) {
                    AlertHelper.setError(req, "Không tìm thấy khách hàng #" + customerId + ".");
                } else {
                    req.setAttribute("selectedCustomer", selectedCustomer);
                    req.setAttribute("customerOrders", staffOrderDAO.findOrdersByCustomerId(customerId));
                    req.setAttribute("supportTickets", staffCustomerDAO.findTicketsByCustomerId(customerId));
                }
            } catch (NumberFormatException e) {
                AlertHelper.setError(req, "Mã khách hàng không hợp lệ.");
            }
        }

        req.getRequestDispatcher("/WEB-INF/views/staff/customers/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        User staff = (User) req.getSession().getAttribute("user");
        int staffId = (staff != null) ? staff.getId() : 1;

        String action = req.getParameter("action");
        String customerIdParam = req.getParameter("customerId");

        int customerId;
        try {
            customerId = Integer.parseInt(customerIdParam.trim());
        } catch (Exception e) {
            AlertHelper.setError(req, "Mã khách hàng không hợp lệ.");
            resp.sendRedirect(req.getContextPath() + "/staff/customers");
            return;
        }

        if ("createSupport".equals(action)) {
            String type = req.getParameter("type");
            String subject = req.getParameter("subject") != null ? req.getParameter("subject").trim() : "";
            String content = req.getParameter("content") != null ? req.getParameter("content").trim() : "";

            if (subject.isBlank() || content.isBlank()) {
                AlertHelper.setError(req, "Vui lòng nhập đầy đủ tiêu đề và nội dung phiếu hỗ trợ.");
            } else {
                try {
                    staffCustomerDAO.createSupportTicket(customerId, staffId, type, subject, content);
                    AlertHelper.setSuccess(req, "Đã tạo phiếu hỗ trợ cho khách hàng #" + customerId + " thành công.");
                } catch (Exception e) {
                    AlertHelper.setError(req, "Tạo phiếu hỗ trợ cho khách hàng #" + customerId + " thất bại.");
                }
            }
        } else if ("updateSupport".equals(action)) {
            String supportIdParam = req.getParameter("supportId");
            String resolution = req.getParameter("resolution") != null ? req.getParameter("resolution").trim() : "";
            String status = req.getParameter("status");

            try {
                int supportId = Integer.parseInt(supportIdParam.trim());
                staffCustomerDAO.updateSupportTicket(supportId, staffId, resolution, status);
                AlertHelper.setSuccess(req, "Đã cập nhật phiếu hỗ trợ #" + supportId + " thành công.");
            } catch (NumberFormatException e) {
                AlertHelper.setError(req, "Mã phiếu hỗ trợ không hợp lệ.");
            } catch (Exception e) {
                AlertHelper.setError(req, "Cập nhật phiếu hỗ trợ thất bại.");
            }
        } else {
            AlertHelper.setError(req, "Thao tác hỗ trợ khách hàng không hợp lệ.");
        }

        resp.sendRedirect(req.getContextPath() + "/staff/customers?customerId=" + customerId);
    }
}
