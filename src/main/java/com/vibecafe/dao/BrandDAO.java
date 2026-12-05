package com.vibecafe.dao;

import com.vibecafe.model.Brand;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BrandDAO {

    public List<Brand> findAll(String q, String status) {
        List<Brand> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM brands WHERE 1=1");
        if (q != null && !q.isBlank()) {
            sql.append(" AND name LIKE ?");
        }
        if (status != null && !status.isBlank() && !"all".equals(status)) {
            sql.append(" AND status = ?");
        }
        sql.append(" ORDER BY id DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (q != null && !q.isBlank()) {
                ps.setNString(i++, "%" + q.trim() + "%");
            }
            if (status != null && !status.isBlank() && !"all".equals(status)) {
                ps.setString(i++, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Brand b = new Brand();
                b.setId(rs.getInt("id"));
                b.setName(rs.getNString("name"));
                b.setSlug(rs.getString("slug"));
                b.setDescription(rs.getNString("description"));
                b.setLogo(rs.getString("logo"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Brand findById(int id) {
        String sql = "SELECT * FROM brands WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Brand b = new Brand();
                b.setId(rs.getInt("id"));
                b.setName(rs.getNString("name"));
                b.setSlug(rs.getString("slug"));
                b.setDescription(rs.getNString("description"));
                b.setLogo(rs.getString("logo"));
                b.setStatus(rs.getString("status"));
                return b;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(Brand b) {
        String sql = "INSERT INTO brands (name, slug, description, logo, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, b.getName());
            ps.setString(2, b.getSlug());
            ps.setNString(3, b.getDescription());
            ps.setString(4, b.getLogo());
            ps.setString(5, b.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Brand b) {
        String sql = "UPDATE brands SET name=?, slug=?, description=?, logo=?, status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, b.getName());
            ps.setString(2, b.getSlug());
            ps.setNString(3, b.getDescription());
            ps.setString(4, b.getLogo());
            ps.setString(5, b.getStatus());
            ps.setInt(6, b.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM brands WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
