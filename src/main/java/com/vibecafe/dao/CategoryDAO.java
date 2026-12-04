package com.vibecafe.dao;

import com.vibecafe.model.Category;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {

    public List<Category> findAll(String keyword, String status) {
        List<Category> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM categories WHERE 1=1");
        if (keyword != null && !keyword.isBlank()) {
            sql.append(" AND name LIKE ?");
        }
        if (status != null && !status.isBlank() && !"all".equals(status)) {
            sql.append(" AND status = ?");
        }
        sql.append(" ORDER BY id DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (keyword != null && !keyword.isBlank()) {
                ps.setNString(idx++, "%" + keyword.trim() + "%");
            }
            if (status != null && !status.isBlank() && !"all".equals(status)) {
                ps.setString(idx++, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                int pid = rs.getInt("parent_id");
                c.setParentId(rs.wasNull() ? null : pid);
                c.setName(rs.getNString("name"));
                c.setSlug(rs.getString("slug"));
                c.setDescription(rs.getNString("description"));
                c.setImage(rs.getString("image"));
                c.setStatus(rs.getString("status"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Category findById(int id) {
        String sql = "SELECT * FROM categories WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                int pid = rs.getInt("parent_id");
                c.setParentId(rs.wasNull() ? null : pid);
                c.setName(rs.getNString("name"));
                c.setSlug(rs.getString("slug"));
                c.setDescription(rs.getNString("description"));
                c.setImage(rs.getString("image"));
                c.setStatus(rs.getString("status"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                return c;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(Category c) {
        String sql = "INSERT INTO categories (name, slug, description, image, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, c.getName());
            ps.setString(2, c.getSlug());
            ps.setNString(3, c.getDescription());
            ps.setString(4, c.getImage());
            ps.setString(5, c.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Category c) {
        String sql = "UPDATE categories SET name=?, slug=?, description=?, image=?, status=?, updated_at=GETDATE() WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, c.getName());
            ps.setString(2, c.getSlug());
            ps.setNString(3, c.getDescription());
            ps.setString(4, c.getImage());
            ps.setString(5, c.getStatus());
            ps.setInt(6, c.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteIfUnused(int id) {
        String checkSql = "SELECT COUNT(*) FROM products WHERE category_id = ?";
        String delSql = "DELETE FROM categories WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            checkPs.setInt(1, id);
            ResultSet rs = checkPs.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                return false;
            }

            try (PreparedStatement delPs = conn.prepareStatement(delSql)) {
                delPs.setInt(1, id);
                return delPs.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
