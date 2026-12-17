package com.vibecafe.controller.store;

import com.vibecafe.dao.CartDAO;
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

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private final CartDAO cartDAO = new CartDAO();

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
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = getCustomer(request, response);
        if (user == null) return;

        List<CartItem> items = cartDAO.findItemsByUserId(user.getId());
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items) total = total.add(item.getSubtotal());

        request.setAttribute("cartItems", items);
        request.setAttribute("cartTotal", total);
        request.setAttribute("pageTitle", "Your Cart | Vibe Cafe");
        HttpSession session = request.getSession();
        request.setAttribute("cartMessage", session.getAttribute("CART_MESSAGE"));
        request.setAttribute("cartMessageType", session.getAttribute("CART_MESSAGE_TYPE"));
        session.removeAttribute("CART_MESSAGE");
        session.removeAttribute("CART_MESSAGE_TYPE");
        request.getRequestDispatcher("/WEB-INF/views/store/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = getCustomer(request, response);
        if (user == null) return;

        String action = request.getParameter("action");
        boolean success = false;
        String message;
        String messageType;

        if ("add".equals(action)) {
            int variantId = parsePositiveInt(request.getParameter("variantId"));
            int quantity = parsePositiveInt(request.getParameter("quantity"));
            success = variantId > 0 && quantity > 0
                    && cartDAO.addItem(user.getId(), variantId, quantity);
            message = success ? "Added to your cart." : "Unable to add this option. Please check the product and quantity.";
        } else if ("update".equals(action)) {
            int itemId = parsePositiveInt(request.getParameter("itemId"));
            int quantity = parsePositiveInt(request.getParameter("quantity"));
            success = itemId > 0 && quantity > 0
                    && cartDAO.updateQuantity(user.getId(), itemId, quantity);
            message = success ? "Cart quantity updated." : "Could not update that cart item.";
        } else if ("remove".equals(action)) {
            int itemId = parsePositiveInt(request.getParameter("itemId"));
            success = itemId > 0 && cartDAO.removeItem(user.getId(), itemId);
            message = success ? "Item removed from your cart." : "Could not remove that cart item.";
        } else {
            message = "Invalid cart action.";
        }

        messageType = success ? "success" : "error";
        HttpSession session = request.getSession();
        session.setAttribute("CART_MESSAGE", message);
        session.setAttribute("CART_MESSAGE_TYPE", messageType);
        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private int parsePositiveInt(String value) {
        try {
            int parsed = Integer.parseInt(value);
            return parsed > 0 ? parsed : -1;
        } catch (NumberFormatException | NullPointerException ex) {
            return -1;
        }
    }
}
