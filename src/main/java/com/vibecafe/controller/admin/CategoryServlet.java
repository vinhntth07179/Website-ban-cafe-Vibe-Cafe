package com.vibecafe.controller.admin;

import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;

import java.io.IOException;
import java.nio.file.Path;

@WebServlet("/admin/categories")

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)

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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String name = req.getParameter("name");
        String slug = req.getParameter("slug");
        String description = req.getParameter("description");
        String status = req.getParameter("status");

        String existingImage = req.getParameter("existingImage");
        String imagePath = (existingImage != null && !existingImage.isBlank()) ? existingImage : null;

        Part filePart = null;
        try {
            filePart = req.getPart("imageFile");
        } catch (Exception ignored) {
        }

        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null && !filePart.getSubmittedFileName().isBlank()) {
            String submittedName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
            String ext = "";
            int dot = submittedName.lastIndexOf('.');
            if (dot >= 0) {
                ext = submittedName.substring(dot).toLowerCase();
            }
            String fileName = "cat-" + System.currentTimeMillis() + ext;

            String uploadDirPath = req.getServletContext().getRealPath("/assets/images/categories");
            if (uploadDirPath == null) {
                uploadDirPath = "src/main/webapp/assets/images/categories";
            }
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            filePart.write(new File(uploadDir, fileName).getAbsolutePath());
            imagePath = "/assets/images/categories/" + fileName;
        }

        Category c = new Category();
        c.setName(name);
        c.setSlug(slug);
        c.setDescription(description);
        c.setImage(imagePath);
        c.setStatus(status);

        if (idStr != null && !idStr.isBlank()) {
            c.setId(Integer.parseInt(idStr));
            dao.update(c);
        } else {
            dao.insert(c);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/categories");
    }
}
