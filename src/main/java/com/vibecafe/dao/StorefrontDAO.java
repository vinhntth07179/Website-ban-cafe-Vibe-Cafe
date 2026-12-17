package com.vibecafe.dao;

import com.vibecafe.model.Category;
import com.vibecafe.model.Product;
import com.vibecafe.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Read-only queries used by the customer storefront.
 * Keeps storefront SQL out of the servlet/controller.
 */
public class StorefrontDAO {

    /**
     * Most purchased active products, based on quantities in non-cancelled orders.
     * Products with no sales are not considered trending.
     */
    public List<Product> findTrendingProducts(int limit) {
        String sql =
                "SELECT TOP (?) p.id, p.category_id, p.brand_id, p.name, p.slug, " +
                "p.description, p.origin, p.status, p.is_featured, " +
                "c.name AS category_name, b.name AS brand_name, pi.image_url, " +
                "SUM(oi.quantity) AS sold_quantity " +
                "FROM products p " +
                "JOIN product_variants pv ON pv.product_id = p.id AND pv.status = 'active' " +
                "JOIN order_items oi ON oi.variant_id = pv.id " +
                "JOIN orders o ON o.id = oi.order_id " +
                "LEFT JOIN categories c ON c.id = p.category_id " +
                "LEFT JOIN brands b ON b.id = p.brand_id " +
                "OUTER APPLY (SELECT TOP 1 image_url FROM product_images " +
                " WHERE product_id = p.id ORDER BY is_primary DESC, sort_order ASC, id DESC) pi " +
                "WHERE p.status = 'active' AND o.order_status <> 'cancelled' " +
                "GROUP BY p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, " +
                "p.origin, p.status, p.is_featured, c.name, b.name, pi.image_url " +
                "ORDER BY SUM(oi.quantity) DESC, p.id DESC";

        List<Product> products = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Math.max(1, limit));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) products.add(mapProduct(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }

    /**
     * Selects one representative active product for each active category.
     * Prefer the best-selling product; if the category has no sales, use
     * a featured product, then the newest product.
     */
    public Map<Integer, Product> findCategoryHighlights() {
        String sql =
                "WITH ranked AS (" +
                " SELECT p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, " +
                " p.origin, p.status, p.is_featured, c.name AS category_name, " +
                " b.name AS brand_name, pi.image_url, " +
                " COALESCE(SUM(CASE WHEN o.order_status <> 'cancelled' THEN oi.quantity ELSE 0 END), 0) AS sold_quantity, " +
                " ROW_NUMBER() OVER (PARTITION BY p.category_id ORDER BY " +
                " COALESCE(SUM(CASE WHEN o.order_status <> 'cancelled' THEN oi.quantity ELSE 0 END), 0) DESC, " +
                " p.is_featured DESC, p.id DESC) AS rn " +
                " FROM products p " +
                " JOIN categories c ON c.id = p.category_id AND c.status = 'active' " +
                " LEFT JOIN brands b ON b.id = p.brand_id " +
                " LEFT JOIN product_variants pv ON pv.product_id = p.id AND pv.status = 'active' " +
                " LEFT JOIN order_items oi ON oi.variant_id = pv.id " +
                " LEFT JOIN orders o ON o.id = oi.order_id " +
                " OUTER APPLY (SELECT TOP 1 image_url FROM product_images " +
                "  WHERE product_id = p.id ORDER BY is_primary DESC, sort_order ASC, id DESC) pi " +
                " WHERE p.status = 'active' " +
                " GROUP BY p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, " +
                " p.origin, p.status, p.is_featured, c.name, b.name, pi.image_url" +
                ") SELECT * FROM ranked WHERE rn = 1 ORDER BY category_name";

        Map<Integer, Product> highlights = new LinkedHashMap<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Product product = mapProduct(rs);
                highlights.put(product.getCategoryId(), product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return highlights;
    }


    /** Finds a customer-visible product by ID. */
    public Product findActiveProductById(int productId) {
        String sql = "SELECT p.id, p.category_id, p.brand_id, p.name, p.slug, p.description, " +
                "p.origin, p.status, p.is_featured, c.name AS category_name, b.name AS brand_name, pi.image_url " +
                "FROM products p " +
                "LEFT JOIN categories c ON c.id = p.category_id " +
                "LEFT JOIN brands b ON b.id = p.brand_id " +
                "OUTER APPLY (SELECT TOP 1 image_url FROM product_images WHERE product_id = p.id " +
                "ORDER BY is_primary DESC, sort_order ASC, id DESC) pi " +
                "WHERE p.id = ? AND p.status = 'active'";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapProduct(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<com.vibecafe.model.ProductVariant> findActiveVariantsForProduct(int productId) {
    List<com.vibecafe.model.ProductVariant> variants = new ArrayList<>();

    String sql = "SELECT pv.id, pv.product_id, pv.sku, pv.variant_name, " +
            "pv.price, pv.sale_price, pv.weight, pv.status " +
            "FROM product_variants pv " +
            "JOIN products p ON p.id = pv.product_id " +
            "WHERE pv.product_id = ? " +
            "AND pv.status = 'active' " +
            "AND p.status = 'active' " +
            "ORDER BY pv.id ASC";

    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, productId);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                com.vibecafe.model.ProductVariant v =
                        new com.vibecafe.model.ProductVariant();

                v.setId(rs.getInt("id"));
                v.setProductId(rs.getInt("product_id"));
                v.setSku(rs.getString("sku"));
                v.setVariantName(rs.getNString("variant_name"));
                v.setPrice(rs.getBigDecimal("price"));
                v.setSalePrice(rs.getBigDecimal("sale_price"));
                v.setWeight(rs.getBigDecimal("weight"));
                v.setStatus(rs.getString("status"));

                variants.add(v);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return variants;
}


    private Product mapProduct(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setCategoryId(rs.getInt("category_id"));
        int brandId = rs.getInt("brand_id");
        p.setBrandId(rs.wasNull() ? null : brandId);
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
