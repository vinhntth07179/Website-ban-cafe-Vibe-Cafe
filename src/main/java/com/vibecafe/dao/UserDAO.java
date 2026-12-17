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

    public List<User> findAllForAdmin(String q, String roleFilter, String status) {
        List<User> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT u.*, r.name AS role_name FROM users u JOIN roles r ON u.role_id = r.id WHERE 1=1"
        );
        if (q != null && !q.isBlank()) {
            sql.append(" AND (u.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)");
        }
        boolean filterById = false;
        if (roleFilter != null && !roleFilter.isBlank() && !"all".equalsIgnoreCase(roleFilter.trim())) {
            try {
                Integer.parseInt(roleFilter.trim());
                filterById = true;
                sql.append(" AND u.role_id = ?");
            } catch (NumberFormatException ex) {
                sql.append(" AND UPPER(r.name) = UPPER(?)");
            }
        }
        if (status != null && !status.isBlank() && !"all".equalsIgnoreCase(status.trim())) {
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
            if (roleFilter != null && !roleFilter.isBlank() && !"all".equalsIgnoreCase(roleFilter.trim())) {
                if (filterById) {
                    ps.setInt(i++, Integer.parseInt(roleFilter.trim()));
                } else {
                    ps.setString(i++, roleFilter.trim());
                }
            }
            if (status != null && !status.isBlank() && !"all".equalsIgnoreCase(status.trim())) {
                ps.setString(i++, status.trim());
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

    public boolean updatePassword(int userId, String newPassword) {
        String sql = "UPDATE users SET password = ?, updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int userId) {
        String sql = "DELETE FROM users WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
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

    public Integer findRoleIdByName(String roleName) {
        if (roleName == null || roleName.isBlank()) {
            return null;
        }
        String sql = "SELECT TOP 1 id FROM roles WHERE UPPER(name) = UPPER(?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, roleName.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("id");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
