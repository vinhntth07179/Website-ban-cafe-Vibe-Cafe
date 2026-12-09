package com.vibecafe.controller.admin;

import com.vibecafe.dao.UserDAO;
import com.vibecafe.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/users")
public class UserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            User editUser = userDAO.findById(id);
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
            userDAO.toggleStatus(Integer.parseInt(req.getParameter("id")), req.getParameter("status"));
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Người Dùng - Vibe Cafe");
        req.setAttribute("users", userDAO.findAllForAdmin(
                req.getParameter("q"), req.getParameter("roleId"), req.getParameter("status")));
        req.getRequestDispatcher("/WEB-INF/views/admin/users/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String idStr = req.getParameter("id");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String phone = req.getParameter("phone");
        String status = req.getParameter("status");

        // Hỗ trợ cả 2 trường hợp: form gửi roleName ("STAFF", "ADMIN", "CUSTOMER") hoặc roleId (số)
        String roleName = req.getParameter("roleName");
        String roleIdStr = req.getParameter("roleId");

        Integer roleId = null;
        if (roleIdStr != null && !roleIdStr.isBlank()) {
            roleId = Integer.parseInt(roleIdStr.trim());
        } else if (roleName != null && !roleName.isBlank()) {
            roleId = userDAO.findRoleIdByName(roleName.trim());
        }
        if (roleId == null) {
            roleId = userDAO.findRoleIdByName("CUSTOMER");
        }

        User u = new User();
        u.setFullName(fullName);
        u.setEmail(email);
        u.setPassword(password);
        u.setPhone(phone);
        u.setRoleId(roleId);
        u.setStatus(status != null && !status.isBlank() ? status : "active");

        if (idStr != null && !idStr.isBlank()) {
            u.setId(Integer.parseInt(idStr.trim()));
            userDAO.updateByAdmin(u);
        } else {
            userDAO.register(u);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }
}
