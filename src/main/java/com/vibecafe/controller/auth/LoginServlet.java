package com.vibecafe.controller.auth;

import com.vibecafe.dao.UserDAO;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = userDAO.login(email, password);

        if (user != null) {
            String role = (user.getRoleName() != null) ? user.getRoleName().trim().toUpperCase() : "CUSTOMER";
            HttpSession session = req.getSession(true);
            session.setAttribute("USER_SESSION", user);

            String ctx = req.getContextPath();
            if ("ADMIN".equals(role)) {
                resp.sendRedirect(ctx + "/admin/dashboard");
            } else if ("STAFF".equals(role)) {
                resp.sendRedirect(ctx + "/staff/dashboard");
            } else {
                resp.sendRedirect(ctx + "/home");
            }
        } else {
            req.setAttribute("error", "Email hoặc mật khẩu không đúng!");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
        }
    }
}
