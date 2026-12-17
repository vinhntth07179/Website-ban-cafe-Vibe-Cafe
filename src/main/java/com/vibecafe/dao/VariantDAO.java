package com.vibecafe.dao;

import com.vibecafe.model.ProductVariant;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VariantDAO {

    public List<ProductVariant> findAll(String q) {
        List<ProductVariant> list = new ArrayList<>();
        String sql = "SELECT pv.*, p.name AS product_name FROM product_variants pv "
                + "JOIN products p ON pv.product_id = p.id "
                + (q != null && !q.isBlank() ? "WHERE pv.sku LIKE ? OR p.name LIKE ? OR pv.variant_name LIKE ? " : "")
                + "ORDER BY pv.id DESC";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if (q != null && !q.isBlank()) {
                String kw = "%" + q.trim() + "%";
                ps.setString(1, kw);
                ps.setNString(2, kw);
                ps.setNString(3, kw);
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProductVariant v = new ProductVariant();
                v.setId(rs.getInt("id"));
                v.setProductId(rs.getInt("product_id"));
                v.setProductName(rs.getNString("product_name"));
                v.setSku(rs.getString("sku"));
                v.setVariantName(rs.getNString("variant_name"));
                v.setPrice(rs.getBigDecimal("price"));
                v.setSalePrice(rs.getBigDecimal("sale_price"));
                v.setWeight(rs.getBigDecimal("weight"));
                v.setStatus(rs.getString("status"));
                list.add(v);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public ProductVariant findById(int id) {
        String sql = "SELECT pv.*, p.name AS product_name FROM product_variants pv "
                + "JOIN products p ON pv.product_id = p.id WHERE pv.id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ProductVariant v = new ProductVariant();
                v.setId(rs.getInt("id"));
                v.setProductId(rs.getInt("product_id"));
                v.setProductName(rs.getNString("product_name"));
                v.setSku(rs.getString("sku"));
                v.setVariantName(rs.getNString("variant_name"));
                v.setPrice(rs.getBigDecimal("price"));
                v.setSalePrice(rs.getBigDecimal("sale_price"));
                v.setWeight(rs.getBigDecimal("weight"));
                v.setStatus(rs.getString("status"));
                return v;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insert(ProductVariant v) {
        String sql = "INSERT INTO product_variants (product_id, sku, variant_name, price, sale_price, weight, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, v.getProductId());
            ps.setString(2, v.getSku());
            ps.setNString(3, v.getVariantName());
            ps.setBigDecimal(4, v.getPrice());
            ps.setBigDecimal(5, v.getSalePrice());
            ps.setBigDecimal(6, v.getWeight());
            ps.setString(7, v.getStatus());
            int rows = ps.executeUpdate();

            if (rows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) {
                    try (PreparedStatement invPs = conn.prepareStatement(
                            "INSERT INTO inventories (variant_id, quantity) VALUES (?, 0)")) {
                        invPs.setInt(1, keys.getInt(1));
                        invPs.executeUpdate();
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean update(ProductVariant v) {
        String sql = "UPDATE product_variants SET product_id=?, sku=?, variant_name=?, price=?, sale_price=?, weight=?, status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, v.getProductId());
            ps.setString(2, v.getSku());
            ps.setNString(3, v.getVariantName());
            ps.setBigDecimal(4, v.getPrice());
            ps.setBigDecimal(5, v.getSalePrice());
            ps.setBigDecimal(6, v.getWeight());
            ps.setString(7, v.getStatus());
            ps.setInt(8, v.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM product_variants WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isSkuExists(String sku, Integer excludeId) {
        StringBuilder sql = new StringBuilder("SELECT 1 FROM product_variants WHERE UPPER(LTRIM(RTRIM(sku))) = UPPER(?)");
        if (excludeId != null) {
            sql.append(" AND id <> ?");
        }
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            ps.setString(1, sku.trim());
            if (excludeId != null) {
                ps.setInt(2, excludeId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return true;
        }
    }
}
