package com.vibecafe.controller.admin;

import com.vibecafe.dao.UserDAO;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/users")
public class UserServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            User editUser = dao.findById(id);
            if (editUser != null) {
                req.setAttribute("pageTitle", "Sửa Tài Khoản #" + editUser.getId() + " - Vibe Cafe");
                req.setAttribute("editUser", editUser);
                req.getRequestDispatcher("/WEB-INF/views/admin/users/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }
        if ("toggleStatus".equals(action)) {
            dao.toggleStatus(Integer.parseInt(req.getParameter("id")), req.getParameter("status"));
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Người Dùng - Vibe Cafe");
        req.setAttribute("users", dao.findAllForAdmin(
                req.getParameter("q"), req.getParameter("roleId"), req.getParameter("status")));
        req.getRequestDispatcher("/WEB-INF/views/admin/users/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        User u = new User();
        u.setFullName(req.getParameter("fullName"));
        u.setEmail(req.getParameter("email"));
        u.setPhone(req.getParameter("phone"));
        u.setPassword(req.getParameter("password"));
        u.setRoleId(Integer.parseInt(req.getParameter("roleId")));
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isBlank()) {
            u.setId(Integer.parseInt(idStr));
            dao.updateByAdmin(u);
        } else {
            dao.register(u);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }
}
