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
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Category category = dao.findById(id);
            if (category != null) {
                req.setAttribute("pageTitle", "Sửa Danh Mục #" + category.getId() + " - Vibe Cafe");
                req.setAttribute("category", category);
                req.getRequestDispatcher("/WEB-INF/views/admin/categories/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
            return;
        }
        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            boolean ok = dao.deleteIfUnused(id);
            resp.sendRedirect(req.getContextPath() + "/admin/categories?msg=" + (ok ? "deleted" : "in_use"));
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Danh Mục - Vibe Cafe");
        req.setAttribute("categories", dao.findAll(req.getParameter("q"), req.getParameter("status")));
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
