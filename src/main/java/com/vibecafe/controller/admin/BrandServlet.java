package com.vibecafe.controller.admin;

import com.vibecafe.dao.BrandDAO;
import com.vibecafe.model.Brand;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;

@WebServlet(name = "BrandServlet", urlPatterns = {"/admin/brands"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)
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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String name = req.getParameter("name");
        String slug = req.getParameter("slug");
        String description = req.getParameter("description");
        String status = req.getParameter("status");

        String existingLogo = req.getParameter("existingLogo");
        String logoPath = (existingLogo != null && !existingLogo.isBlank()) ? existingLogo : null;

        Part filePart = null;
        try {
            filePart = req.getPart("logoFile");
        } catch (Exception ignored) {
        }

        if (filePart != null && filePart.getSize() > 0
                && filePart.getSubmittedFileName() != null
                && !filePart.getSubmittedFileName().isBlank()) {
            String submittedName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
            String ext = "";
            int dot = submittedName.lastIndexOf('.');
            if (dot >= 0) {
                ext = submittedName.substring(dot).toLowerCase();
            }
            String fileName = "brand-" + System.currentTimeMillis() + ext;

            String uploadDirPath = req.getServletContext().getRealPath("/assets/images/brands");
            if (uploadDirPath == null) {
                uploadDirPath = "src/main/webapp/assets/images/brands";
            }
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            filePart.write(new File(uploadDir, fileName).getAbsolutePath());
            logoPath = "/assets/images/brands/" + fileName;
        }

        Brand b = new Brand();
        b.setName(name);
        b.setSlug(slug);
        b.setDescription(description);
        b.setLogo(logoPath);
        b.setStatus(status);

        if (idStr != null && !idStr.isBlank()) {
            b.setId(Integer.parseInt(idStr));
            dao.update(b);
        } else {
            dao.insert(b);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/brands");
    }
}
