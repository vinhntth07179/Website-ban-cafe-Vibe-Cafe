package com.vibecafe.dao;

import com.vibecafe.model.User;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public User login(String email, String password) {
        String sql = "SELECT u.*, r.name AS role_name FROM users u JOIN roles r ON u.role_id = r.id WHERE u.email = ? AND u.password = ? AND u.status = 'active'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setRoleId(rs.getInt("role_id"));
                user.setRoleName(rs.getString("role_name"));
                user.setFullName(rs.getNString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setStatus(rs.getString("status"));
                user.setAvatar(rs.getString("avatar"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean register(User user) {
        String sql = "INSERT INTO users (role_id, full_name, email, password, phone, status) VALUES (?, ?, ?, ?, ?, 'active')";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, user.getRoleId() > 0 ? user.getRoleId() : 2);
            ps.setNString(2, user.getFullName());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getPhone());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<User> findAllForAdmin(String q, String roleId, String status) {
        List<User> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT u.*, r.name AS role_name FROM users u JOIN roles r ON u.role_id = r.id WHERE 1=1"
        );
        if (q != null && !q.isBlank()) {
            sql.append(" AND (u.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)");
        }
        if (roleId != null && !roleId.isBlank() && !"all".equals(roleId)) {
            sql.append(" AND u.role_id = ?");
        }
        if (status != null && !status.isBlank() && !"all".equals(status)) {
            sql.append(" AND u.status = ?");
        }
        sql.append(" ORDER BY u.id DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (q != null && !q.isBlank()) {
                String kw = "%" + q.trim() + "%";
                ps.setNString(i++, kw);
                ps.setString(i++, kw);
                ps.setString(i++, kw);
            }
            if (roleId != null && !roleId.isBlank() && !"all".equals(roleId)) {
                ps.setInt(i++, Integer.parseInt(roleId));
            }
            if (status != null && !status.isBlank() && !"all".equals(status)) {
                ps.setString(i++, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id"));
                u.setRoleId(rs.getInt("role_id"));
                u.setRoleName(rs.getString("role_name"));
                u.setFullName(rs.getNString("full_name"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setStatus(rs.getString("status"));
                u.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(u);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public User findById(int id) {
        String sql = "SELECT u.*, r.name AS role_name FROM users u JOIN roles r ON u.role_id = r.id WHERE u.id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id"));
                u.setRoleId(rs.getInt("role_id"));
                u.setRoleName(rs.getString("role_name"));
                u.setFullName(rs.getNString("full_name"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setStatus(rs.getString("status"));
                u.setCreatedAt(rs.getTimestamp("created_at"));
                return u;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateByAdmin(User u) {
        boolean updatePass = u.getPassword() != null && !u.getPassword().isBlank();
        String sql = updatePass
                ? "UPDATE users SET role_id=?, full_name=?, email=?, phone=?, password=?, updated_at=GETDATE() WHERE id=?"
                : "UPDATE users SET role_id=?, full_name=?, email=?, phone=?, updated_at=GETDATE() WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, u.getRoleId());
            ps.setNString(2, u.getFullName());
            ps.setString(3, u.getEmail());
            ps.setString(4, u.getPhone());
            if (updatePass) {
                ps.setString(5, u.getPassword());
                ps.setInt(6, u.getId());
            } else {
                ps.setInt(5, u.getId());
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleStatus(int id, String currentStatus) {
        String next = "active".equalsIgnoreCase(currentStatus) ? "inactive" : "active";
        String sql = "UPDATE users SET status = ?, updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, next);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

    public boolean existsByEmail(String email) {
    String sql = "SELECT 1 FROM Users WHERE Email = ?";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, email);
        try (ResultSet rs = ps.executeQuery()) {
            return rs.next();
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
}

public void saveOtp(String email, String otp, LocalDateTime expiry) {
    String sql = "UPDATE Users SET OtpCode = ?, OtpExpiry = ? WHERE Email = ?";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, otp);
        ps.setTimestamp(2, Timestamp.valueOf(expiry));
        ps.setString(3, email);
        ps.executeUpdate();
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
}

public boolean verifyOtp(String email, String otp) {
    String sql = "SELECT 1 FROM Users WHERE Email = ? AND OtpCode = ? AND OtpExpiry >= GETDATE()";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, email);
        ps.setString(2, otp);
        try (ResultSet rs = ps.executeQuery()) {
            return rs.next();
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
}

public void updatePasswordByEmail(String email, String newPassword) {
    String sql = "UPDATE Users SET Password = ? WHERE Email = ?";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, newPassword); // Nên hash BCrypt/SHA-256 đồng bộ với LoginServlet hiện có
        ps.setString(2, email);
        ps.executeUpdate();
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
}

public void clearOtp(String email) {
    String sql = "UPDATE Users SET OtpCode = NULL, OtpExpiry = NULL WHERE Email = ?";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, email);
        ps.executeUpdate();
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
}

public List<User> searchCustomers(String keyword) {
    List<User> list = new ArrayList<>();
    StringBuilder sql = new StringBuilder(
        "SELECT * FROM Users WHERE RoleId = 0 "
    );
    if (keyword != null && !keyword.trim().isEmpty()) {
        sql.append("AND (FullName LIKE ? OR Email LIKE ? OR Phone LIKE ?) ");
    }
    sql.append("ORDER BY Id DESC");

    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql.toString())) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = "%" + keyword.trim() + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            ps.setString(3, kw);
        }
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("Id"));
                u.setFullName(rs.getString("FullName"));
                u.setEmail(rs.getString("Email"));
                u.setPhone(rs.getString("Phone"));
                u.setAddress(rs.getString("Address"));
                list.add(u);
            }
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
    return list;
} 
