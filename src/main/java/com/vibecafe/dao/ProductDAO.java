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
                "SELECT p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, "
                + "       p.origin, p.status, p.is_featured, "
                + "       c.name AS category_name, b.name AS brand_name, pi.image_url "
                + "FROM products p "
                + "LEFT JOIN categories c ON p.category_id = c.id "
                + "LEFT JOIN brands b ON p.brand_id = b.id "
                + "OUTER APPLY ("
                + "    SELECT TOP 1 image_url "
                + "    FROM product_images "
                + "    WHERE product_id = p.id "
                + "    ORDER BY is_primary DESC, sort_order ASC, id DESC"
                + ") pi "
                + "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();
        if (q != null && !q.isBlank()) {
            sql.append("AND (p.name LIKE ? OR p.slug LIKE ? OR p.origin LIKE ?) ");
            String kw = "%" + q.trim() + "%";
            params.add(kw);
            params.add(kw);
            params.add(kw);
        }
        if (categoryId != null && !categoryId.isBlank()) {
            sql.append("AND p.category_id = ? ");
            params.add(Integer.parseInt(categoryId.trim()));
        }
        if (brandId != null && !brandId.isBlank()) {
            sql.append("AND p.brand_id = ? ");
            params.add(Integer.parseInt(brandId.trim()));
        }
        if (status != null && !status.isBlank()) {
            sql.append("AND p.status = ? ");
            params.add(status.trim());
        }
        sql.append("ORDER BY p.id DESC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setCategoryId(rs.getInt("category_id"));
                    int bId = rs.getInt("brand_id");
                    p.setBrandId(rs.wasNull() ? null : bId);
                    p.setName(rs.getNString("name"));
                    p.setSlug(rs.getString("slug"));
                    p.setDescription(rs.getNString("description"));
                    p.setOrigin(rs.getNString("origin"));
                    p.setStatus(rs.getString("status"));
                    p.setFeatured(rs.getBoolean("is_featured"));
                    p.setCategoryName(rs.getNString("category_name"));
                    p.setBrandName(rs.getNString("brand_name"));
                    p.setImageUrl(rs.getString("image_url"));
                    list.add(p);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Product findById(int id) {
        String sql = "SELECT p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, "
                + "       p.origin, p.status, p.is_featured, "
                + "       c.name AS category_name, b.name AS brand_name, pi.image_url "
                + "FROM products p "
                + "LEFT JOIN categories c ON p.category_id = c.id "
                + "LEFT JOIN brands b ON p.brand_id = b.id "
                + "OUTER APPLY ("
                + "    SELECT TOP 1 image_url "
                + "    FROM product_images "
                + "    WHERE product_id = p.id "
                + "    ORDER BY is_primary DESC, sort_order ASC, id DESC"
                + ") pi "
                + "WHERE p.id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Product p = new Product();
                    p.setId(rs.getInt("id"));
                    p.setCategoryId(rs.getInt("category_id"));
                    int bId = rs.getInt("brand_id");
                    p.setBrandId(rs.wasNull() ? null : bId);
                    p.setName(rs.getNString("name"));
                    p.setSlug(rs.getString("slug"));
                    p.setDescription(rs.getNString("description"));
                    p.setOrigin(rs.getNString("origin"));
                    p.setStatus(rs.getString("status"));
                    p.setFeatured(rs.getBoolean("is_featured"));
                    p.setCategoryName(rs.getNString("category_name"));
                    p.setBrandName(rs.getNString("brand_name"));
                    p.setImageUrl(rs.getString("image_url"));
                    return p;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void savePrimaryImage(int productId, String imageUrl) {
        if (imageUrl == null || imageUrl.isBlank()) {
            return;
        }
        String resetSql = "UPDATE product_images SET is_primary = 0 WHERE product_id = ?";
        String insertSql = "INSERT INTO product_images (product_id, image_url, is_primary, sort_order) VALUES (?, ?, 1, 0)";
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement psReset = conn.prepareStatement(resetSql)) {
                psReset.setInt(1, productId);
                psReset.executeUpdate();
            }
            try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                psInsert.setInt(1, productId);
                psInsert.setNString(2, imageUrl);
                psInsert.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean insert(Product p) {
        String sql = "INSERT INTO products (category_id, brand_id, name, slug, description, origin, status, is_featured) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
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

            int rows = ps.executeUpdate();
            if (rows <= 0) {
                return false;
            }

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) {
                    int newProductId = keys.getInt(1);
                    p.setId(newProductId);
                    if (p.getImageUrl() != null && !p.getImageUrl().isBlank()) {
                        savePrimaryImage(newProductId, p.getImageUrl());
                    }
                }
            }
            return true;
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

            boolean updated = ps.executeUpdate() > 0;
            if (updated && p.getImageUrl() != null && !p.getImageUrl().isBlank()) {
                savePrimaryImage(p.getId(), p.getImageUrl());
            }
            return updated;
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
