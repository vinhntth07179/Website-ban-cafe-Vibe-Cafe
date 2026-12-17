package com.vibecafe.controller.store;

import com.vibecafe.dao.CartDAO;
import com.vibecafe.dao.CheckoutDAO;
import com.vibecafe.model.CartItem;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private final CartDAO cartDAO = new CartDAO();
    private final CheckoutDAO checkoutDAO = new CheckoutDAO();

    private User getCustomer(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("currentUser");
        if (user == null || "ADMIN".equalsIgnoreCase(user.getRoleName())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return null;
        }
        return user;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getCustomer(request, response);
        if (user == null) return;
        List<CartItem> items = cartDAO.findItemsByUserId(user.getId());
        if (items.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }
        BigDecimal subtotal = BigDecimal.ZERO;
        for (CartItem item : items) subtotal = subtotal.add(item.getSubtotal());
        request.setAttribute("cartItems", items);
        request.setAttribute("cartSubtotal", subtotal);
        request.setAttribute("customer", user);
        request.setAttribute("pageTitle", "Checkout | Vibe Cafe");
        request.getRequestDispatcher("/WEB-INF/views/store/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getCustomer(request, response);
        if (user == null) return;

        String recipientName = trim(request.getParameter("recipientName"));
        String phone = trim(request.getParameter("phone"));
        String province = trim(request.getParameter("province"));
        String district = trim(request.getParameter("district"));
        String ward = trim(request.getParameter("ward"));
        String addressDetail = trim(request.getParameter("addressDetail"));
        String paymentMethod = trim(request.getParameter("paymentMethod"));

        String error = validate(recipientName, phone, province, district, ward, addressDetail, paymentMethod);
        if (error != null) {
            request.setAttribute("checkoutError", error);
            doGet(request, response);
            return;
        }

        String address = addressDetail + ", " + ward + ", " + district + ", " + province;
        String orderCode = checkoutDAO.createOrder(user.getId(), recipientName, phone, address, paymentMethod);
        if (orderCode == null) {
            request.setAttribute("checkoutError", "We couldn't place your order. Please check your cart and try again.");
            doGet(request, response);
            return;
        }

        if ("COD".equals(paymentMethod)) {
            response.sendRedirect(request.getContextPath() + "/order-success?code=" + orderCode);
        } else {
            response.sendRedirect(request.getContextPath() + "/payment-qr?code=" + orderCode);
        }
    }

    private String validate(String name, String phone, String province, String district,
                            String ward, String detail, String method) {
        if (name.isEmpty() || phone.isEmpty() || province.isEmpty() || district.isEmpty()
                || ward.isEmpty() || detail.isEmpty()) return "Please complete all shipping information.";
        if (name.length() > 150 || phone.length() > 20 || province.length() > 100
                || district.length() > 100 || ward.length() > 100 || detail.length() > 255) {
            return "Some shipping information is too long. Please review the fields.";
        }
        if (!phone.matches("[0-9+() .-]{7,20}")) return "Please enter a valid phone number.";
        if (!("COD".equals(method) || "BANKING".equals(method) || "ZALOPAY".equals(method)
                || "MOMO".equals(method) || "VNPAY".equals(method))) return "Please choose a valid payment method.";
        return null;
    }

    private String trim(String value) { return value == null ? "" : value.trim(); }
}
