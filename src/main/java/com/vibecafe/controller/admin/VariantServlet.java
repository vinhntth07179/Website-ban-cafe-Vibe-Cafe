package com.vibecafe.controller.admin;

import com.vibecafe.dao.ProductDAO;
import com.vibecafe.dao.VariantAttributeValueDAO;
import com.vibecafe.dao.VariantDAO;
import com.vibecafe.model.ProductVariant;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/variants")
public class VariantServlet extends HttpServlet {

    private final VariantDAO variantDAO = new VariantDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final VariantAttributeValueDAO vavDAO = new VariantAttributeValueDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = parseIntOrDefault(req.getParameter("id"), -1);
            if (id <= 0) {
                AlertHelper.setError(req, "ID biến thể không hợp lệ.");
                resp.sendRedirect(req.getContextPath() + "/admin/variants");
                return;
            }

            ProductVariant variant = variantDAO.findById(id);
            if (variant != null) {
                req.setAttribute("pageTitle", "Sửa Biến Thể #" + variant.getId() + " - Vibe Cafe");
                req.setAttribute("variant", variant);
                req.setAttribute("products", productDAO.findAll(null, null, null, null));
                req.setAttribute("variantAttrValues", vavDAO.findByVariantId(id));
                req.setAttribute("allAttrOptions", vavDAO.findAllAvailableOptions());
                req.getRequestDispatcher("/WEB-INF/views/admin/variants/form.jsp").forward(req, resp);
                return;
            }
            AlertHelper.setError(req, "Không tìm thấy biến thể #" + id + ".");
            resp.sendRedirect(req.getContextPath() + "/admin/variants");
            return;
        }

        if ("delete".equals(action)) {
            int id = parseIntOrDefault(req.getParameter("id"), -1);
            if (id > 0 && variantDAO.delete(id)) {
                AlertHelper.setSuccess(req, "Đã xóa biến thể #" + id + " thành công.");
            } else {
                AlertHelper.setError(req, "Không thể xóa biến thể #" + id + ".");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/variants");
            return;
        }

        req.setAttribute("pageTitle", "Quản Lý Biến Thể - Vibe Cafe");
        req.setAttribute("variants", variantDAO.findAll(req.getParameter("q")));
        req.setAttribute("products", productDAO.findAll(null, null, null, null));
        req.setAttribute("variantAttrSummaryMap", vavDAO.findSummaryMapForAllVariants());
        req.setAttribute("allAttrOptions", vavDAO.findAllAvailableOptions());
        req.getRequestDispatcher("/WEB-INF/views/admin/variants/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        if ("addAttrValue".equals(action)) {
            int variantId = parseIntOrDefault(req.getParameter("variantId"), -1);
            int attrValueId = parseIntOrDefault(req.getParameter("attributeValueId"), -1);

            if (variantId <= 0 || attrValueId <= 0) {
                AlertHelper.setError(req, "Vui lòng chọn giá trị thuộc tính hợp lệ.");
                resp.sendRedirect(req.getContextPath() + "/admin/variants" + (variantId > 0 ? "?action=edit&id=" + variantId : ""));
                return;
            }

            if (vavDAO.addSingleValue(variantId, attrValueId)) {
                AlertHelper.setSuccess(req, "Đã thêm giá trị thuộc tính cho biến thể #" + variantId + ".");
            } else {
                AlertHelper.setError(req, "Không thể thêm giá trị thuộc tính.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/variants?action=edit&id=" + variantId);
            return;
        }

        if ("removeAttrValue".equals(action)) {
            int variantId = parseIntOrDefault(req.getParameter("variantId"), -1);
            int attrValueId = parseIntOrDefault(req.getParameter("attributeValueId"), -1);

            if (variantId <= 0 || attrValueId <= 0) {
                AlertHelper.setError(req, "Thiếu thông tin giá trị thuộc tính cần xóa.");
                resp.sendRedirect(req.getContextPath() + "/admin/variants");
                return;
            }

            if (vavDAO.removeSingleValue(variantId, attrValueId)) {
                AlertHelper.setSuccess(req, "Đã xóa giá trị thuộc tính khỏi biến thể #" + variantId + ".");
            } else {
                AlertHelper.setError(req, "Xóa giá trị thuộc tính thất bại.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/variants?action=edit&id=" + variantId);
            return;
        }

        int productId = parseIntOrDefault(req.getParameter("productId"), -1);
        String sku = req.getParameter("sku") != null ? req.getParameter("sku").trim() : "";
        String variantName = req.getParameter("variantName") != null ? req.getParameter("variantName").trim() : "";
        BigDecimal price = parseBigDecimalOrNull(req.getParameter("price"));
        BigDecimal salePrice = parseBigDecimalOrNull(req.getParameter("salePrice"));
        BigDecimal weight = parseBigDecimalOrNull(req.getParameter("weight"));
        String status = req.getParameter("status");

        double priceVal = price != null ? price.doubleValue() : -1;
        Double saleVal = salePrice != null ? salePrice.doubleValue() : null;
        Double weightVal = weight != null ? weight.doubleValue() : null;

        String errorMsg = validateVariantInput(productId, sku, variantName, priceVal, saleVal, weightVal);
        int id = parseIntOrDefault(req.getParameter("id"), 0);
        if (errorMsg != null) {
            AlertHelper.setError(req, errorMsg);
            resp.sendRedirect(req.getContextPath() + "/admin/variants" + (id > 0 ? "?action=edit&id=" + id : ""));
            return;
        }

        ProductVariant v = new ProductVariant();
        v.setProductId(productId);
        v.setSku(sku);
        v.setVariantName(variantName);
        v.setPrice(price);
        v.setSalePrice(salePrice);
        v.setWeight(weight);
        v.setStatus(status);

        List<Integer> attrValueIdList = parseIntList(req.getParameterValues("attributeValueIds"));

        if (id > 0) {
            v.setId(id);
            boolean updated = variantDAO.update(v);
            if (updated) {
                if (req.getParameter("hasAttributeSelection") != null) {
                    vavDAO.saveForVariant(id, attrValueIdList);
                }
                AlertHelper.setSuccess(req, "Đã cập nhật biến thể #" + id + " thành công.");
            } else {
                AlertHelper.setError(req, "Cập nhật biến thể #" + id + " thất bại.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/variants?action=edit&id=" + id);
            return;
        }

        boolean inserted = variantDAO.insert(v);
        int savedVariantId = v.getId();
        if (inserted) {
            if (savedVariantId > 0 && !attrValueIdList.isEmpty()) {
                vavDAO.saveForVariant(savedVariantId, attrValueIdList);
            }
            AlertHelper.setSuccess(req, "Đã thêm biến thể mới thành công.");
            if (savedVariantId > 0) {
                resp.sendRedirect(req.getContextPath() + "/admin/variants?action=edit&id=" + savedVariantId);
                return;
            }
        } else {
            AlertHelper.setError(req, "Thêm biến thể mới thất bại.");
        }
        resp.sendRedirect(req.getContextPath() + "/admin/variants");
    }

    private String validateVariantInput(int productId, String sku, String name,
            double price, Double salePrice, Double weightGrams) {
        if (productId <= 0) {
            return "Vui lòng chọn sản phẩm hợp lệ.";
        }
        if (sku == null || sku.trim().isEmpty()) {
            return "SKU không được để trống.";
        }
        if (name == null || name.trim().isEmpty()) {
            return "Tên biến thể không được để trống.";
        }
        if (price <= 0) {
            return "Giá bán phải lớn hơn 0.";
        }
        if (salePrice != null) {
            if (salePrice <= 0) {
                return "Giá khuyến mãi phải lớn hơn 0.";
            }
            if (salePrice >= price) {
                return "Giá khuyến mãi phải nhỏ hơn giá bán.";
            }
        }
        if (weightGrams != null && weightGrams < 0) {
            return "Khối lượng không được âm.";
        }
        return null;
    }

    private int parseIntOrDefault(String raw, int defaultVal) {
        if (raw == null || raw.isBlank()) {
            return defaultVal;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return defaultVal;
        }
    }

    private BigDecimal parseBigDecimalOrNull(String raw) {
        if (raw == null || raw.isBlank()) {
            return null;
        }
        try {
            return new BigDecimal(raw.trim().replace(",", ""));
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private List<Integer> parseIntList(String[] values) {
        List<Integer> result = new ArrayList<>();
        if (values == null) {
            return result;
        }
        for (String val : values) {
            int parsed = parseIntOrDefault(val, -1);
            if (parsed > 0) {
                result.add(parsed);
            }
        }
        return result;
    }
}
