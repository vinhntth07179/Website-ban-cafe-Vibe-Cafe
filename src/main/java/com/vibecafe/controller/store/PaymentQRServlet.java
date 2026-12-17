package com.vibecafe.controller.store;

import com.vibecafe.dao.CheckoutDAO;
import com.vibecafe.model.OrderSummary;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/payment-qr")
public class PaymentQRServlet extends HttpServlet {
    private final CheckoutDAO checkoutDAO = new CheckoutDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getCustomer(request, response);
        if (user == null) return;
        String code = request.getParameter("code");
        OrderSummary order = code == null ? null : checkoutDAO.findOrderForUser(code, user.getId());
        if (order == null) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }
        if ("COD".equals(order.getPaymentMethod())) {
            response.sendRedirect(request.getContextPath() + "/order-success?code=" + order.getOrderCode());
            return;
        }
        request.setAttribute("order", order);
        request.setAttribute("pageTitle", "Payment | Vibe Cafe");
        request.getRequestDispatcher("/WEB-INF/views/store/payment-qr.jsp").forward(request, response);
    }

    private User getCustomer(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("currentUser");
        if (user == null || "ADMIN".equalsIgnoreCase(user.getRoleName())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return null;
        }
        return user;
    }
}
