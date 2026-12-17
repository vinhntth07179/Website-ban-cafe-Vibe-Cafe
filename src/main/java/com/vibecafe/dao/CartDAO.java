package com.vibecafe.dao;

import com.vibecafe.model.CartItem;
import com.vibecafe.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/** Database operations for a customer's persistent shopping cart. */
public class CartDAO {

    /** Adds a variant, increasing its quantity if it is already in the cart. */
    public boolean addItem(int userId, int variantId, int quantity) {
        if (userId <= 0 || variantId <= 0 || quantity <= 0 || quantity > 99) return false;

        String findVariant = "SELECT pv.id FROM product_variants pv "
                + "JOIN products p ON p.id = pv.product_id "
                + "WHERE pv.id = ? AND pv.status = 'active' AND p.status = 'active'";
        String findCart = "SELECT id FROM carts WITH (UPDLOCK, HOLDLOCK) WHERE user_id = ?";
        String createCart = "INSERT INTO carts (user_id) VALUES (?)";
        String findLine = "SELECT id, quantity FROM cart_items WITH (UPDLOCK, HOLDLOCK) "
                + "WHERE cart_id = ? AND variant_id = ?";
        String updateLine = "UPDATE cart_items SET quantity = ? WHERE id = ?";
        String insertLine = "INSERT INTO cart_items (cart_id, variant_id, quantity) VALUES (?, ?, ?)";
        String touchCart = "UPDATE carts SET updated_at = GETDATE() WHERE id = ?";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = conn.prepareStatement(findVariant)) {
                    ps.setInt(1, variantId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                int cartId;
                try (PreparedStatement ps = conn.prepareStatement(findCart)) {
                    ps.setInt(1, userId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            cartId = rs.getInt("id");
                        } else {
                            try (PreparedStatement insert = conn.prepareStatement(createCart, Statement.RETURN_GENERATED_KEYS)) {
                                insert.setInt(1, userId);
                                insert.executeUpdate();
                                try (ResultSet keys = insert.getGeneratedKeys()) {
                                    if (!keys.next()) throw new SQLException("Could not create cart.");
                                    cartId = keys.getInt(1);
                                }
                            }
                        }
                    }
                }

                boolean found = false;
                int lineId = 0;
                int newQuantity = quantity;
                try (PreparedStatement ps = conn.prepareStatement(findLine)) {
                    ps.setInt(1, cartId);
                    ps.setInt(2, variantId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            found = true;
                            lineId = rs.getInt("id");
                            newQuantity = rs.getInt("quantity") + quantity;
                        }
                    }
                }
                if (newQuantity > 99) {
                    conn.rollback();
                    return false;
                }

                if (found) {
                    try (PreparedStatement ps = conn.prepareStatement(updateLine)) {
                        ps.setInt(1, newQuantity);
                        ps.setInt(2, lineId);
                        ps.executeUpdate();
                    }
                } else {
                    try (PreparedStatement ps = conn.prepareStatement(insertLine)) {
                        ps.setInt(1, cartId);
                        ps.setInt(2, variantId);
                        ps.setInt(3, quantity);
                        ps.executeUpdate();
                    }
                }
                try (PreparedStatement ps = conn.prepareStatement(touchCart)) {
                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }
                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<CartItem> findItemsByUserId(int userId) {
        List<CartItem> items = new ArrayList<>();
        String sql = "SELECT ci.id, pv.id AS variant_id, p.id AS product_id, p.name AS product_name, "
                + "pv.variant_name, pv.sku, pi.image_url, ci.quantity, "
                + "CASE WHEN pv.sale_price IS NOT NULL AND pv.sale_price > 0 THEN pv.sale_price ELSE pv.price END AS unit_price "
                + "FROM carts c JOIN cart_items ci ON ci.cart_id = c.id "
                + "JOIN product_variants pv ON pv.id = ci.variant_id "
                + "JOIN products p ON p.id = pv.product_id "
                + "OUTER APPLY (SELECT TOP 1 image_url FROM product_images "
                + "WHERE product_id = p.id ORDER BY is_primary DESC, sort_order ASC, id DESC) pi "
                + "WHERE c.user_id = ? AND pv.status = 'active' AND p.status = 'active' "
                + "ORDER BY ci.id DESC";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem item = new CartItem();
                    item.setId(rs.getInt("id"));
                    item.setVariantId(rs.getInt("variant_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setProductName(rs.getNString("product_name"));
                    item.setVariantName(rs.getNString("variant_name"));
                    item.setSku(rs.getString("sku"));
                    item.setImageUrl(rs.getString("image_url"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setUnitPrice(rs.getBigDecimal("unit_price"));
                    items.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean updateQuantity(int userId, int itemId, int quantity) {
        if (userId <= 0 || itemId <= 0 || quantity < 1 || quantity > 99) return false;
        String sql = "UPDATE ci SET quantity = ? "
                + "FROM cart_items ci JOIN carts c ON c.id = ci.cart_id "
                + "JOIN product_variants pv ON pv.id = ci.variant_id "
                + "JOIN products p ON p.id = pv.product_id "
                + "WHERE ci.id = ? AND c.user_id = ? AND pv.status = 'active' AND p.status = 'active'";
        String touchCart = "UPDATE carts SET updated_at = GETDATE() WHERE user_id = ?";
        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, quantity);
                ps.setInt(2, itemId);
                ps.setInt(3, userId);
                if (ps.executeUpdate() != 1) {
                    conn.rollback();
                    return false;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(touchCart)) {
                ps.setInt(1, userId);
                ps.executeUpdate();
            }
            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeItem(int userId, int itemId) {
        if (userId <= 0 || itemId <= 0) return false;
        String sql = "DELETE ci FROM cart_items ci JOIN carts c ON c.id = ci.cart_id "
                + "WHERE ci.id = ? AND c.user_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, itemId);
            ps.setInt(2, userId);
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
