package com.vibecafe.controller.admin;

import com.vibecafe.dao.AttributeDAO;
import com.vibecafe.model.Attribute;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/attributes")
public class AttributeServlet extends HttpServlet {

    private final AttributeDAO attributeDAO = new AttributeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        try {
            if ("edit".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isBlank()) {
                    int id = Integer.parseInt(idParam.trim());
                    Attribute attribute = attributeDAO.findById(id);
                    if (attribute != null) {
                        req.setAttribute("pageTitle", "Sửa Thuộc Tính #" + attribute.getId() + " - Vibe Cafe");
                        req.setAttribute("attribute", attribute);
                        req.getRequestDispatcher("/WEB-INF/views/admin/attributes/form.jsp").forward(req, resp);
                        return;
                    }
                }
                AlertHelper.setError(req, "Không tìm thấy thuộc tính cần sửa.");
                resp.sendRedirect(req.getContextPath() + "/admin/attributes");
                return;
            }
            if ("delete".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isBlank()) {
                    int id = Integer.parseInt(idParam.trim());
                    boolean ok = attributeDAO.deleteAttribute(id);
                    if (ok) {
                        AlertHelper.setSuccess(req, "Đã xóa thuộc tính #" + id + " thành công.");
                    } else {
                        AlertHelper.setError(req, "Không thể xóa thuộc tính #" + id + " (có thể đang được sử dụng).");
                    }
                } else {
                    AlertHelper.setError(req, "ID thuộc tính không hợp lệ.");
                }
                resp.sendRedirect(req.getContextPath() + "/admin/attributes");
                return;
            }
        } catch (NumberFormatException e) {
            AlertHelper.setError(req, "ID thuộc tính không hợp lệ.");
            resp.sendRedirect(req.getContextPath() + "/admin/attributes");
            return;
        }

        req.setAttribute("pageTitle", "Quản Lý Thuộc Tính - Vibe Cafe");
        req.setAttribute("attributes", attributeDAO.findAllWithValues(req.getParameter("q")));
        req.getRequestDispatcher("/WEB-INF/views/admin/attributes/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String type = req.getParameter("formType");
        if ("addValue".equals(type)) {
            String attrIdStr = req.getParameter("attributeId");
            String value = req.getParameter("value") != null ? req.getParameter("value").trim() : "";
            if (attrIdStr == null || attrIdStr.isBlank() || value.isBlank()) {
                AlertHelper.setError(req, "Vui lòng chọn thuộc tính và nhập giá trị hợp lệ.");
                resp.sendRedirect(req.getContextPath() + "/admin/attributes");
                return;
            }
            try {
                int attrId = Integer.parseInt(attrIdStr.trim());
                boolean ok = attributeDAO.insertValue(attrId, value);
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã thêm giá trị \"" + value + "\" thành công.");
                } else {
                    AlertHelper.setError(req, "Thêm giá trị thuộc tính thất bại.");
                }
            } catch (NumberFormatException e) {
                AlertHelper.setError(req, "ID thuộc tính không hợp lệ.");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/attributes");
            return;
        }

        String name = req.getParameter("name") != null ? req.getParameter("name").trim() : "";
        String description = req.getParameter("description") != null ? req.getParameter("description").trim() : "";
        if (name.isBlank()) {
            AlertHelper.setError(req, "Tên thuộc tính không được để trống.");
            resp.sendRedirect(req.getContextPath() + "/admin/attributes");
            return;
        }

        Attribute a = new Attribute();
        a.setName(name);
        a.setDescription(description);
        String idStr = req.getParameter("id");

        if (idStr != null && !idStr.isBlank()) {
            try {
                int id = Integer.parseInt(idStr.trim());
                a.setId(id);
                boolean ok = attributeDAO.updateAttribute(a);
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã cập nhật thuộc tính #" + id + " thành công.");
                } else {
                    AlertHelper.setError(req, "Cập nhật thuộc tính #" + id + " thất bại.");
                }
            } catch (NumberFormatException e) {
                AlertHelper.setError(req, "ID thuộc tính không hợp lệ.");
            }
        } else {
            boolean ok = attributeDAO.insertAttribute(a);
            if (ok) {
                AlertHelper.setSuccess(req, "Đã thêm thuộc tính \"" + name + "\" thành công.");
            } else {
                AlertHelper.setError(req, "Thêm thuộc tính mới thất bại.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/attributes");
    }
}
