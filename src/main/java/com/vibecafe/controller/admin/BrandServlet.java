package com.vibecafe.controller.admin;

import com.vibecafe.dao.BrandDAO;
import com.vibecafe.model.Brand;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/brands")
public class BrandServlet extends HttpServlet {

    private final BrandDAO dao = new BrandDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Brand brand = dao.findById(id);
            if (brand != null) {
                req.setAttribute("pageTitle", "Sửa Thương Hiệu #" + brand.getId() + " - Vibe Cafe");
                req.setAttribute("brand", brand);
                req.getRequestDispatcher("/WEB-INF/views/admin/brands/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/brands");
            return;
        }
        if ("delete".equals(action)) {
            dao.delete(Integer.parseInt(req.getParameter("id")));
            resp.sendRedirect(req.getContextPath() + "/admin/brands");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Thương Hiệu - Vibe Cafe");
        req.setAttribute("brands", dao.findAll(req.getParameter("q"), req.getParameter("status")));
        req.getRequestDispatcher("/WEB-INF/views/admin/brands/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        Brand b = new Brand();
        b.setName(req.getParameter("name"));
        b.setSlug(req.getParameter("slug"));
        b.setDescription(req.getParameter("description"));
        b.setLogo(req.getParameter("logo"));
        b.setStatus(req.getParameter("status"));
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isBlank()) {
            b.setId(Integer.parseInt(idStr));
            dao.update(b);
        } else {
            dao.insert(b);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/brands");
    }
}
