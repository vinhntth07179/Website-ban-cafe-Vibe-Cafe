package com.vibecafe.controller.staff;

import com.vibecafe.dao.StaffCustomerDAO;
import com.vibecafe.dao.StaffOrderDAO;
import com.vibecafe.model.User;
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
        String keyword = req.getParameter("keyword");
        String customerIdParam = req.getParameter("customerId");

        req.setAttribute("customers", staffCustomerDAO.searchCustomers(keyword));

        if (customerIdParam != null && !customerIdParam.isBlank()) {
            int customerId = Integer.parseInt(customerIdParam);
            req.setAttribute("selectedCustomer", staffCustomerDAO.findCustomerById(customerId));
            req.setAttribute("customerOrders", staffOrderDAO.findOrdersByCustomerId(customerId));
            req.setAttribute("supportTickets", staffCustomerDAO.findTicketsByCustomerId(customerId));
        }

        req.getRequestDispatcher("/WEB-INF/views/staff/customers/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User staff = (User) req.getSession().getAttribute("user");
        int staffId = (staff != null) ? staff.getId() : 1;

        String action = req.getParameter("action");
        int customerId = Integer.parseInt(req.getParameter("customerId"));

        if ("createSupport".equals(action)) {
            staffCustomerDAO.createSupportTicket(
                    customerId,
                    staffId,
                    req.getParameter("type"),
                    req.getParameter("subject"),
                    req.getParameter("content")
            );
        } else if ("updateSupport".equals(action)) {
            int supportId = Integer.parseInt(req.getParameter("supportId"));
            staffCustomerDAO.updateSupportTicket(
                    supportId,
                    staffId,
                    req.getParameter("resolution"),
                    req.getParameter("status")
            );
        }

        resp.sendRedirect(req.getContextPath() + "/staff/customers?customerId=" + customerId);
    }
}
