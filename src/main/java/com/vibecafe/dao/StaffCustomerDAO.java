package com.vibecafe.dao;

import com.vibecafe.model.StaffCustomerDTO;
import com.vibecafe.model.SupportTicket;
import com.vibecafe.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class StaffCustomerDAO {

    public boolean existsByEmail(String email) {
        String sql = "SELECT 1 FROM users WHERE email = ?";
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
        String sql = "UPDATE users SET otp_code = ?, otp_expiry = ? WHERE email = ?";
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
        String sql = "SELECT 1 FROM users WHERE email = ? AND otp_code = ? AND otp_expiry >= GETDATE()";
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
        String sql = "UPDATE users SET password = ?, otp_code = NULL, otp_expiry = NULL WHERE email = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setString(2, email);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public List<StaffCustomerDTO> searchCustomers(String keyword) {
        List<StaffCustomerDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT u.id, u.full_name, u.email, u.phone, u.status, u.created_at, "
            + "(SELECT TOP 1 CONCAT(ISNULL(a.address_detail,''), ', ', ISNULL(a.ward,''), ', ', "
            + "ISNULL(a.district,''), ', ', ISNULL(a.province,'')) "
            + " FROM user_addresses a WHERE a.user_id = u.id ORDER BY a.is_default DESC, a.id DESC) AS default_address "
            + "FROM users u "
            + "JOIN roles r ON u.role_id = r.id "
            + "WHERE UPPER(r.name) = 'CUSTOMER' "
        );

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (u.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?) ");
        }
        sql.append("ORDER BY u.id DESC");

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
                    StaffCustomerDTO c = new StaffCustomerDTO();
                    c.setId(rs.getInt("id"));
                    c.setFullName(rs.getString("full_name"));
                    c.setEmail(rs.getString("email"));
                    c.setPhone(rs.getString("phone"));
                    c.setStatus(rs.getString("status"));
                    c.setDefaultAddress(rs.getString("default_address"));
                    c.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(c);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public StaffCustomerDTO findCustomerById(int customerId) {
        String sql =
            "SELECT u.id, u.full_name, u.email, u.phone, u.status, u.created_at, "
            + "(SELECT TOP 1 CONCAT(ISNULL(a.address_detail,''), ', ', ISNULL(a.ward,''), ', ', "
            + "ISNULL(a.district,''), ', ', ISNULL(a.province,'')) "
            + " FROM user_addresses a WHERE a.user_id = u.id ORDER BY a.is_default DESC, a.id DESC) AS default_address "
            + "FROM users u WHERE u.id = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return null;
                }
                StaffCustomerDTO c = new StaffCustomerDTO();
                c.setId(rs.getInt("id"));
                c.setFullName(rs.getString("full_name"));
                c.setEmail(rs.getString("email"));
                c.setPhone(rs.getString("phone"));
                c.setStatus(rs.getString("status"));
                c.setDefaultAddress(rs.getString("default_address"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                return c;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public List<SupportTicket> findTicketsByCustomerId(int customerId) {
        List<SupportTicket> list = new ArrayList<>();
        String sql =
            "SELECT s.*, u.full_name AS staff_name "
            + "FROM customer_supports s "
            + "LEFT JOIN users u ON s.staff_id = u.id "
            + "WHERE s.customer_id = ? ORDER BY s.created_at DESC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SupportTicket t = new SupportTicket();
                    t.setId(rs.getInt("id"));
                    t.setCustomerId(rs.getInt("customer_id"));
                    t.setStaffId(rs.getInt("staff_id"));
                    t.setType(rs.getString("type"));
                    t.setSubject(rs.getString("subject"));
                    t.setContent(rs.getString("content"));
                    t.setResolution(rs.getString("resolution"));
                    t.setStatus(rs.getString("status"));
                    t.setStaffName(rs.getString("staff_name"));
                    t.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(t);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public void createSupportTicket(int customerId, int staffId, String type, String subject, String content) {
        String sql =
            "INSERT INTO customer_supports (customer_id, staff_id, type, subject, content, status) "
            + "VALUES (?, ?, ?, ?, ?, 'OPEN')";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ps.setInt(2, staffId);
            ps.setString(3, type);
            ps.setString(4, subject);
            ps.setString(5, content);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void updateSupportTicket(int ticketId, int staffId, String resolution, String status) {
        String sql =
            "UPDATE customer_supports SET staff_id = ?, resolution = ?, status = ?, updated_at = GETDATE() "
            + "WHERE id = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            ps.setString(2, resolution);
            ps.setString(3, status);
            ps.setInt(4, ticketId);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
