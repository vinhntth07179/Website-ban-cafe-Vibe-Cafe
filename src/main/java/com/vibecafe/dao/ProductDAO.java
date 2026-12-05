package com.vibecafe.dao;

import com.vibecafe.model.Product;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    public List<Product> findAll(String q, String categoryId, String brandId, String status) {
        List<Product> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT p.*, c.name AS category_name, b.name AS brand_name "
                + "FROM products p "
                + "JOIN categories c ON p.category_id = c.id "
                + "LEFT JOIN brands b ON p.brand_id = b.id WHERE 1=1"
        );
        if (q != null && !q.isBlank()) {
            sql.append(" AND p.name LIKE ?");
        }
        if (categoryId != null && !categoryId.isBlank() && !"all".equals(categoryId)) {
            sql.append(" AND p.category_id = ?");
        }
        if (brandId != null && !brandId.isBlank() && !"all".equals(brandId)) {
            sql.append(" AND p.brand_id = ?");
        }
        if (status != null && !status.isBlank() && !"all".equals(status)) {
            sql.append(" AND p.status = ?");
        }
        sql.append(" ORDER BY p.id DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (q != null && !q.isBlank()) {
                ps.setNString(idx++, "%" + q.trim() + "%");
            }
            if (categoryId != null && !categoryId.isBlank() && !"all".equals(categoryId)) {
                ps.setInt(idx++, Integer.parseInt(categoryId));
            }
            if (brandId != null && !brandId.isBlank() && !"all".equals(brandId)) {
                ps.setInt(idx++, Integer.parseInt(brandId));
            }
            if (status != null && !status.isBlank() && !"all".equals(status)) {
                ps.setString(idx++, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setCategoryId(rs.getInt("category_id"));
                p.setCategoryName(rs.getNString("category_name"));
                int bid = rs.getInt("brand_id");
                p.setBrandId(rs.wasNull() ? null : bid);
                p.setBrandName(rs.getNString("brand_name"));
                p.setName(rs.getNString("name"));
                p.setSlug(rs.getString("slug"));
                p.setDescription(rs.getNString("description"));
                p.setOrigin(rs.getNString("origin"));
                p.setStatus(rs.getString("status"));
                p.setFeatured(rs.getBoolean("is_featured"));
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Product findById(int id) {
        String sql = "SELECT p.*, c.name AS category_name, b.name AS brand_name "
                + "FROM products p "
                + "JOIN categories c ON p.category_id = c.id "
                + "LEFT JOIN brands b ON p.brand_id = b.id WHERE p.id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setCategoryId(rs.getInt("category_id"));
                p.setCategoryName(rs.getNString("category_name"));
                int bid = rs.getInt("brand_id");
                p.setBrandId(rs.wasNull() ? null : bid);
                p.setBrandName(rs.getNString("brand_name"));
                p.setName(rs.getNString("name"));
                p.setSlug(rs.getString("slug"));
                p.setDescription(rs.getNString("description"));
                p.setOrigin(rs.getNString("origin"));
                p.setStatus(rs.getString("status"));
                p.setFeatured(rs.getBoolean("is_featured"));
                return p;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(Product p) {
        String sql = "INSERT INTO products (category_id, brand_id, name, slug, description, origin, status, is_featured) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getCategoryId());
            if (p.getBrandId() != null) {
                ps.setInt(2, p.getBrandId());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setNString(3, p.getName());
            ps.setString(4, p.getSlug());
            ps.setNString(5, p.getDescription());
            ps.setNString(6, p.getOrigin());
            ps.setString(7, p.getStatus());
            ps.setBoolean(8, p.isFeatured());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Product p) {
        String sql = "UPDATE products SET category_id=?, brand_id=?, name=?, slug=?, description=?, origin=?, status=?, is_featured=?, updated_at=GETDATE() WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getCategoryId());
            if (p.getBrandId() != null) {
                ps.setInt(2, p.getBrandId());
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setNString(3, p.getName());
            ps.setString(4, p.getSlug());
            ps.setNString(5, p.getDescription());
            ps.setNString(6, p.getOrigin());
            ps.setString(7, p.getStatus());
            ps.setBoolean(8, p.isFeatured());
            ps.setInt(9, p.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
