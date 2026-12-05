package com.vibecafe.dao;

import com.vibecafe.model.Inventory;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InventoryDAO {

    public List<Inventory> findAll(String q, boolean lowStockOnly) {
        List<Inventory> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT i.*, pv.sku, pv.variant_name, p.name AS product_name "
                + "FROM inventories i "
                + "JOIN product_variants pv ON i.variant_id = pv.id "
                + "JOIN products p ON pv.product_id = p.id WHERE 1=1"
        );
        if (q != null && !q.isBlank()) {
            sql.append(" AND (pv.sku LIKE ? OR p.name LIKE ?)");
        }
        if (lowStockOnly) {
            sql.append(" AND i.quantity <= 10");
        }
        sql.append(" ORDER BY i.quantity ASC");

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            if (q != null && !q.isBlank()) {
                String kw = "%" + q.trim() + "%";
                ps.setString(1, kw);
                ps.setNString(2, kw);
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Inventory inv = new Inventory();
                inv.setId(rs.getInt("id"));
                inv.setVariantId(rs.getInt("variant_id"));
                inv.setSku(rs.getString("sku"));
                inv.setProductName(rs.getNString("product_name"));
                inv.setVariantName(rs.getNString("variant_name"));
                inv.setQuantity(rs.getInt("quantity"));
                inv.setUpdatedAt(rs.getTimestamp("updated_at"));
                list.add(inv);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Inventory findByVariantId(int variantId) {
        String sql = "SELECT i.*, pv.sku, pv.variant_name, p.name AS product_name "
                + "FROM inventories i "
                + "JOIN product_variants pv ON i.variant_id = pv.id "
                + "JOIN products p ON pv.product_id = p.id WHERE i.variant_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Inventory inv = new Inventory();
                inv.setId(rs.getInt("id"));
                inv.setVariantId(rs.getInt("variant_id"));
                inv.setSku(rs.getString("sku"));
                inv.setProductName(rs.getNString("product_name"));
                inv.setVariantName(rs.getNString("variant_name"));
                inv.setQuantity(rs.getInt("quantity"));
                inv.setUpdatedAt(rs.getTimestamp("updated_at"));
                return inv;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean adjustStock(int variantId, String mode, int qty) {
        String sql;
        if ("in".equals(mode)) {
            sql = "UPDATE inventories SET quantity = quantity + ?, updated_at = GETDATE() WHERE variant_id = ?";
        } else if ("out".equals(mode)) {
            sql = "UPDATE inventories SET quantity = CASE WHEN quantity >= ? THEN quantity - ? ELSE quantity END, updated_at = GETDATE() WHERE variant_id = ?";
        } else {
            sql = "UPDATE inventories SET quantity = ?, updated_at = GETDATE() WHERE variant_id = ?";
        }

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if ("out".equals(mode)) {
                ps.setInt(1, qty);
                ps.setInt(2, qty);
                ps.setInt(3, variantId);
            } else {
                ps.setInt(1, qty);
                ps.setInt(2, variantId);
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
