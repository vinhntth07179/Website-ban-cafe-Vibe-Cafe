package com.vibecafe.controller.admin;

import com.vibecafe.dao.AttributeDAO;
import com.vibecafe.model.Attribute;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/attributes")
public class AttributeServlet extends HttpServlet {

    private final AttributeDAO dao = new AttributeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Attribute attribute = dao.findById(id);
            if (attribute != null) {
                req.setAttribute("pageTitle", "Sửa Thuộc Tính #" + attribute.getId() + " - Vibe Cafe");
                req.setAttribute("attribute", attribute);
                req.getRequestDispatcher("/WEB-INF/views/admin/attributes/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/attributes");
            return;
        }
        if ("delete".equals(action)) {
            dao.deleteAttribute(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/admin/attributes");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Thuộc Tính - Vibe Cafe");
        req.setAttribute("attributes", dao.findAllWithValues(req.getParameter("q")));
        req.getRequestDispatcher("/WEB-INF/views/admin/attributes/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        String type = req.getParameter("formType");
        if ("addValue".equals(type)) {
            int attrId = Integer.parseInt(req.getParameter("attributeId"));
            dao.insertValue(attrId, req.getParameter("value"));
        } else {
            Attribute a = new Attribute();
            a.setName(req.getParameter("name"));
            a.setDescription(req.getParameter("description"));
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isBlank()) {
                a.setId(Integer.parseInt(idStr));
                dao.updateAttribute(a);
            } else {
                dao.insertAttribute(a);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/attributes");
    }
}
