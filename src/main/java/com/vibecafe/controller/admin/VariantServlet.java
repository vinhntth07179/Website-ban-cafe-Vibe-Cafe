package com.vibecafe.controller.admin;

import com.vibecafe.dao.ProductDAO;
import com.vibecafe.dao.VariantDAO;
import com.vibecafe.model.ProductVariant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/admin/variants")
public class VariantServlet extends HttpServlet {

    private final VariantDAO variantDAO = new VariantDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            ProductVariant variant = variantDAO.findById(id);
            if (variant != null) {
                req.setAttribute("pageTitle", "Sửa Biến Thể #" + variant.getId() + " - Vibe Cafe");
                req.setAttribute("variant", variant);
                req.setAttribute("products", productDAO.findAll(null, null, null, null));
                req.getRequestDispatcher("/WEB-INF/views/admin/variants/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/variants");
            return;
        }
        if ("delete".equals(action)) {
            variantDAO.delete(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/admin/variants");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Biến Thể - Vibe Cafe");
        req.setAttribute("variants", variantDAO.findAll(req.getParameter("q")));
        req.setAttribute("products", productDAO.findAll(null, null, null, null));
        req.getRequestDispatcher("/WEB-INF/views/admin/variants/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        ProductVariant v = new ProductVariant();
        v.setProductId(Integer.parseInt(req.getParameter("productId")));
        v.setSku(req.getParameter("sku"));
        v.setVariantName(req.getParameter("variantName"));
        v.setPrice(new BigDecimal(req.getParameter("price")));
        String sale = req.getParameter("salePrice");
        v.setSalePrice((sale != null && !sale.isBlank()) ? new BigDecimal(sale) : null);
        String weight = req.getParameter("weight");
        v.setWeight((weight != null && !weight.isBlank()) ? new BigDecimal(weight) : null);
        v.setStatus(req.getParameter("status"));
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isBlank()) {
            v.setId(Integer.parseInt(idStr));
            variantDAO.update(v);
        } else {
            variantDAO.insert(v);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/variants");
    }
}
