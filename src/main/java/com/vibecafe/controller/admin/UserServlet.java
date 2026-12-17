package com.vibecafe.controller.admin;

import com.vibecafe.dao.UserDAO;
import com.vibecafe.model.User;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/users")
public class UserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int id = Integer.parseInt(idParam.trim());
                User editUser = userDAO.findById(id);
                if (editUser != null) {
                    req.setAttribute("pageTitle", "Sửa Tài Khoản #" + editUser.getId() + " - Vibe Cafe");
                    req.setAttribute("editUser", editUser);
                    req.getRequestDispatcher("/WEB-INF/views/admin/users/form.jsp").forward(req, resp);
                    return;
                }
            }
            AlertHelper.setError(req, "Không tìm thấy tài khoản cần sửa.");
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        if ("toggleStatus".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int id = Integer.parseInt(idParam.trim());
                String currentStatus = req.getParameter("status");
                boolean ok = userDAO.toggleStatus(id, currentStatus);
                if (ok) {
                    String nextLabel = "active".equalsIgnoreCase(currentStatus) ? "khóa" : "mở khóa";
                    AlertHelper.setSuccess(req, "Đã " + nextLabel + " tài khoản #" + id + " thành công.");
                } else {
                    AlertHelper.setError(req, "Không thể thay đổi trạng thái tài khoản #" + id + ".");
                }
            } else {
                AlertHelper.setError(req, "ID tài khoản không hợp lệ.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        String roleFilter = req.getParameter("roleName");
        if (roleFilter == null || roleFilter.isBlank()) {
            roleFilter = req.getParameter("roleId");
        }

        req.setAttribute("pageTitle", "Quản Lý Người Dùng - Vibe Cafe");
        req.setAttribute("users", userDAO.findAllForAdmin(
                req.getParameter("q"), roleFilter, req.getParameter("status")));
        req.getRequestDispatcher("/WEB-INF/views/admin/users/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int targetId = Integer.parseInt(idParam.trim());
                HttpSession session = req.getSession(false);
                Object loggedIn = session != null ? session.getAttribute("user") : null;
                if (loggedIn == null && session != null) {
                    loggedIn = session.getAttribute("currentUser");
                }
                if (loggedIn instanceof User && ((User) loggedIn).getId() == targetId) {
                    AlertHelper.setError(req, "Không thể xóa tài khoản đang đăng nhập.");
                    resp.sendRedirect(req.getContextPath() + "/admin/users");
                    return;
                }
                boolean ok = userDAO.delete(targetId);
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã xóa tài khoản #" + targetId + " thành công.");
                } else {
                    AlertHelper.setError(req, "Không thể xóa tài khoản #" + targetId + " (có thể đang có dữ liệu/đơn hàng liên quan).");
                }
                resp.sendRedirect(req.getContextPath() + "/admin/users");
                return;
            }
            AlertHelper.setError(req, "ID tài khoản không hợp lệ.");
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        if ("changePassword".equals(action)) {
            String idParam = req.getParameter("id");
            String newPassword = req.getParameter("newPassword");
            if (idParam != null && !idParam.isBlank() && newPassword != null && newPassword.trim().length() >= 6) {
                int targetId = Integer.parseInt(idParam.trim());
                boolean ok = userDAO.updatePassword(targetId, newPassword.trim());
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã đổi mật khẩu cho tài khoản #" + targetId + " thành công.");
                } else {
                    AlertHelper.setError(req, "Đổi mật khẩu cho tài khoản #" + targetId + " thất bại.");
                }
                resp.sendRedirect(req.getContextPath() + "/admin/users");
                return;
            }
            AlertHelper.setError(req, "Mật khẩu mới phải có ít nhất 6 ký tự.");
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        String idStr = req.getParameter("id");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String phone = req.getParameter("phone");
        String status = req.getParameter("status");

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
            int id = Integer.parseInt(idStr.trim());
            u.setId(id);
            boolean ok = userDAO.updateByAdmin(u);
            if (ok) {
                AlertHelper.setSuccess(req, "Đã cập nhật thông tin tài khoản #" + id + " thành công.");
            } else {
                AlertHelper.setError(req, "Cập nhật thông tin tài khoản #" + id + " thất bại.");
            }
        } else {
            boolean ok = userDAO.register(u);
            if (ok) {
                AlertHelper.setSuccess(req, "Đã tạo tài khoản mới thành công.");
            } else {
                AlertHelper.setError(req, "Không thể tạo tài khoản mới (email có thể đã tồn tại).");
            }
        }

        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }
}
