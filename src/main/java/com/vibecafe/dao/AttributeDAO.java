package com.vibecafe.dao;

import com.vibecafe.model.Attribute;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AttributeDAO {

    public List<Attribute> findAllWithValues(String q) {
        List<Attribute> list = new ArrayList<>();
        String sql = "SELECT a.id, a.name, a.description, "
                + "STRING_AGG(av.value, ', ') AS values_summary "
                + "FROM attributes a LEFT JOIN attribute_values av ON a.id = av.attribute_id "
                + (q != null && !q.isBlank() ? "WHERE a.name LIKE ? " : "")
                + "GROUP BY a.id, a.name, a.description ORDER BY a.id DESC";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if (q != null && !q.isBlank()) {
                ps.setNString(1, "%" + q.trim() + "%");
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Attribute a = new Attribute();
                a.setId(rs.getInt("id"));
                a.setName(rs.getNString("name"));
                a.setDescription(rs.getNString("description"));
                a.setValuesSummary(rs.getNString("values_summary"));
                list.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Attribute findById(int id) {
        String sql = "SELECT id, name, description FROM attributes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Attribute a = new Attribute();
                a.setId(rs.getInt("id"));
                a.setName(rs.getNString("name"));
                a.setDescription(rs.getNString("description"));
                return a;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insertAttribute(Attribute a) {
        String sql = "INSERT INTO attributes (name, description) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, a.getName());
            ps.setNString(2, a.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean insertValue(int attributeId, String value) {
        String sql = "INSERT INTO attribute_values (attribute_id, value) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, attributeId);
            ps.setNString(2, value);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateAttribute(Attribute a) {
        String sql = "UPDATE attributes SET name=?, description=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, a.getName());
            ps.setNString(2, a.getDescription());
            ps.setInt(3, a.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteAttribute(int id) {
        String sql = "DELETE FROM attributes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
