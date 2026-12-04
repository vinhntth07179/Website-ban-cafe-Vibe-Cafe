package com.vibecafe.controller.admin;

import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/categories")
public class CategoryServlet extends HttpServlet {

    private final CategoryDAO dao = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            boolean ok = dao.deleteIfUnused(id);
            resp.sendRedirect(req.getContextPath() + "/admin/categories?msg=" + (ok ? "deleted" : "in_use"));
            return;
        }
        String q = req.getParameter("q");
        String status = req.getParameter("status");
        req.setAttribute("pageTitle", "Quản Lý Danh Mục - Vibe Cafe");
        req.setAttribute("categories", dao.findAll(q, status));
        req.getRequestDispatcher("/WEB-INF/views/admin/categories/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        Category c = new Category();
        String idStr = req.getParameter("id");
        c.setName(req.getParameter("name"));
        c.setSlug(req.getParameter("slug"));
        c.setDescription(req.getParameter("description"));
        c.setImage(req.getParameter("image"));
        c.setStatus(req.getParameter("status"));

        if (idStr != null && !idStr.isBlank()) {
            c.setId(Integer.parseInt(idStr));
            dao.update(c);
        } else {
            dao.insert(c);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/categories?msg=saved");
    }
}
