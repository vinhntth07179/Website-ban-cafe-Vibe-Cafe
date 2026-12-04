package com.vibecafe.controller.auth;

import com.vibecafe.util.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/forgot-password.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String email = req.getParameter("email");
        String newPassword = req.getParameter("newPassword");

        String sql = "UPDATE users SET password = ?, updated_at = GETDATE() WHERE email = ? AND status = 'active'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setString(2, email);

            int updated = ps.executeUpdate();
            if (updated > 0) {
                req.setAttribute("message", "Mật khẩu đã được cập nhật thành công. Bạn có thể đăng nhập ngay.");
            } else {
                req.setAttribute("error", "Không tìm thấy tài khoản đang hoạt động với email này.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Đã xảy ra lỗi hệ thống khi đặt lại mật khẩu.");
        }

        req.getRequestDispatcher("/WEB-INF/views/auth/forgot-password.jsp").forward(req, resp);
    }
}
