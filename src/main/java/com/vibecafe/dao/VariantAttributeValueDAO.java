package com.vibecafe.dao;

import com.vibecafe.model.VariantAttributeValue;
import com.vibecafe.util.DBUtil;

import java.sql.*;
import java.util.*;

public class VariantAttributeValueDAO {

    /**
     * Lấy danh sách giá trị thuộc tính đã gán cho 1 biến thể
     */
    public List<VariantAttributeValue> findByVariantId(int variantId) {
        List<VariantAttributeValue> list = new ArrayList<>();
        String sql = "SELECT vav.id, vav.variant_id, vav.attribute_value_id, "
                + "av.attribute_id, a.name AS attribute_name, av.value AS value_name "
                + "FROM variant_attribute_values vav "
                + "JOIN attribute_values av ON vav.attribute_value_id = av.id "
                + "JOIN attributes a ON av.attribute_id = a.id "
                + "WHERE vav.variant_id = ? "
                + "ORDER BY vav.id ASC";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    VariantAttributeValue item = new VariantAttributeValue();
                    item.setVariantId(rs.getInt("variant_id"));
                    item.setAttributeValueId(rs.getInt("attribute_value_id"));
                    item.setAttributeId(rs.getInt("attribute_id"));
                    item.setAttributeName(rs.getNString("attribute_name"));
                    item.setValueName(rs.getNString("value_name"));
                    list.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<VariantAttributeValue> findAllAvailableOptions() {
        List<VariantAttributeValue> list = new ArrayList<>();
        String sql = "SELECT av.id AS attribute_value_id, av.attribute_id, "
                + "a.name AS attribute_name, av.value AS value_name "
                + "FROM attribute_values av "
                + "JOIN attributes a ON av.attribute_id = a.id "
                + "ORDER BY a.name ASC, av.id ASC";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                VariantAttributeValue item = new VariantAttributeValue();
                item.setAttributeValueId(rs.getInt("attribute_value_id"));
                item.setAttributeId(rs.getInt("attribute_id"));
                item.setAttributeName(rs.getNString("attribute_name"));
                item.setValueName(rs.getNString("value_name"));
                list.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<Integer, String> findSummaryMapForAllVariants() {
        Map<Integer, List<String>> grouped = new LinkedHashMap<>();
        String sql = "SELECT vav.variant_id, a.name AS attribute_name, av.value AS value_name "
                + "FROM variant_attribute_values vav "
                + "JOIN attribute_values av ON vav.attribute_value_id = av.id "
                + "JOIN attributes a ON av.attribute_id = a.id "
                + "ORDER BY vav.variant_id ASC, vav.id ASC";

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int vId = rs.getInt("variant_id");
                grouped.computeIfAbsent(vId, k -> new ArrayList<>())
                        .add(rs.getNString("attribute_name") + ": " + rs.getNString("value_name"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        Map<Integer, String> map = new HashMap<>();
        for (Map.Entry<Integer, List<String>> e : grouped.entrySet()) {
            map.put(e.getKey(), String.join(" | ", e.getValue()));
        }
        return map;
    }

    /**
     * Lưu danh sách attribute_value_id cho 1 variant_id (ghi đè toàn bộ cấu
     * hình cũ)
     */
    public boolean saveForVariant(int variantId, List<Integer> attributeValueIds) {
        String deleteSql = "DELETE FROM variant_attribute_values WHERE variant_id = ?";
        String insertSql = "INSERT INTO variant_attribute_values (variant_id, attribute_value_id) VALUES (?, ?)";

        try (Connection conn = DBUtil.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement psDel = conn.prepareStatement(deleteSql)) {
                psDel.setInt(1, variantId);
                psDel.executeUpdate();
            }

            if (attributeValueIds != null && !attributeValueIds.isEmpty()) {
                Set<Integer> uniqueIds = new LinkedHashSet<>(attributeValueIds);
                try (PreparedStatement psIns = conn.prepareStatement(insertSql)) {
                    for (Integer valId : uniqueIds) {
                        if (valId != null && valId > 0) {
                            psIns.setInt(1, variantId);
                            psIns.setInt(2, valId);
                            psIns.addBatch();
                        }
                    }
                    psIns.executeBatch();
                }
            }
            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Thêm nhanh 1 giá trị thuộc tính cho biến thể
     */
    public boolean addSingleValue(int variantId, int attributeValueId) {
        String checkSql = "SELECT COUNT(*) FROM variant_attribute_values WHERE variant_id = ? AND attribute_value_id = ?";
        String insertSql = "INSERT INTO variant_attribute_values (variant_id, attribute_value_id) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement psCheck = conn.prepareStatement(checkSql)) {
            psCheck.setInt(1, variantId);
            psCheck.setInt(2, attributeValueId);
            try (ResultSet rs = psCheck.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    return true;
                }
            }
            try (PreparedStatement psIns = conn.prepareStatement(insertSql)) {
                psIns.setInt(1, variantId);
                psIns.setInt(2, attributeValueId);
                return psIns.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Xóa 1 giá trị thuộc tính khỏi biến thể
     */
    public boolean removeSingleValue(int variantId, int attributeValueId) {
        String sql = "DELETE FROM variant_attribute_values WHERE variant_id = ? AND attribute_value_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            ps.setInt(2, attributeValueId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
