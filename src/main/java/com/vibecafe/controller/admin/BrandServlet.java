package com.vibecafe.controller.admin;

import com.vibecafe.dao.BrandDAO;
import com.vibecafe.model.Brand;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.text.Normalizer;
import java.util.Locale;
import java.util.regex.Pattern;

@WebServlet("/admin/brands")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)
public class BrandServlet extends HttpServlet {

    private final BrandDAO brandDAO = new BrandDAO();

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
                    Brand brand = brandDAO.findById(id);
                    if (brand != null) {
                        req.setAttribute("pageTitle", "Sửa Thương Hiệu #" + brand.getId() + " - Vibe Cafe");
                        req.setAttribute("brand", brand);
                        req.getRequestDispatcher("/WEB-INF/views/admin/brands/form.jsp").forward(req, resp);
                        return;
                    }
                }
                AlertHelper.setError(req, "Không tìm thấy thương hiệu cần sửa.");
                resp.sendRedirect(req.getContextPath() + "/admin/brands");
                return;
            }

            if ("delete".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isBlank()) {
                    int id = Integer.parseInt(idParam.trim());
                    boolean ok = brandDAO.delete(id);
                    if (ok) {
                        AlertHelper.setSuccess(req, "Đã xóa thương hiệu #" + id + " thành công.");
                    } else {
                        AlertHelper.setError(req, "Không thể xóa thương hiệu #" + id + " (có thể đang có sản phẩm thuộc thương hiệu này).");
                    }
                } else {
                    AlertHelper.setError(req, "ID thương hiệu không hợp lệ.");
                }
                resp.sendRedirect(req.getContextPath() + "/admin/brands");
                return;
            }
        } catch (NumberFormatException ignored) {
            AlertHelper.setError(req, "ID thương hiệu không hợp lệ.");
            resp.sendRedirect(req.getContextPath() + "/admin/brands");
            return;
        }

        req.setAttribute("pageTitle", "Quản Lý Thương Hiệu - Vibe Cafe");
        req.setAttribute("brands", brandDAO.findAll(req.getParameter("q"), req.getParameter("status")));
        req.getRequestDispatcher("/WEB-INF/views/admin/brands/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String idStr = req.getParameter("id");
        String name = req.getParameter("name") != null ? req.getParameter("name").trim() : "";
        String slug = req.getParameter("slug") != null ? req.getParameter("slug").trim() : "";
        String description = req.getParameter("description") != null ? req.getParameter("description").trim() : "";
        String status = req.getParameter("status");
        if (status == null || status.isBlank()) {
            status = "active";
        }
        if (name.isBlank()) {
            AlertHelper.setError(req, "Tên thương hiệu không được để trống.");
            resp.sendRedirect(req.getContextPath() + "/admin/brands");
            return;
        }
        if (slug.isBlank()) {
            slug = toSlug(name);
        }

        String existingLogo = req.getParameter("existingLogo");
        String logoPath = (existingLogo != null && !existingLogo.isBlank()) ? existingLogo.trim() : null;

        Part filePart = null;
        try {
            String contentType = req.getContentType();
            if (contentType != null && contentType.toLowerCase(Locale.ROOT).startsWith("multipart/")) {
                filePart = req.getPart("logoFile");
            }
        } catch (Exception ignored) {
        }

        if (filePart != null && filePart.getSize() > 0
                && filePart.getSubmittedFileName() != null
                && !filePart.getSubmittedFileName().isBlank()) {
            String submittedName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();
            String ext = "";
            int dot = submittedName.lastIndexOf('.');
            if (dot >= 0) {
                ext = submittedName.substring(dot).toLowerCase(Locale.ROOT);
            }
            if (!ext.matches("\\.(png|jpg|jpeg|webp|gif)")) {
                ext = ".jpg";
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

            File savedFile = new File(uploadDir, fileName);
            filePart.write(savedFile.getAbsolutePath());
            logoPath = "/assets/images/brands/" + fileName;

            try {
                File sourceWebDir = new File(System.getProperty("user.dir"), "web/assets/images/brands");
                if (sourceWebDir.getParentFile() == null || !sourceWebDir.getParentFile().exists()) {
                    sourceWebDir = new File(System.getProperty("user.dir"), "src/main/webapp/assets/images/brands");
                }
                if (sourceWebDir.getParentFile() != null && sourceWebDir.getParentFile().exists()) {
                    if (!sourceWebDir.exists()) {
                        sourceWebDir.mkdirs();
                    }
                    Path srcFile = savedFile.toPath();
                    Path dstFile = new File(sourceWebDir, fileName).toPath();
                    if (Files.exists(srcFile)) {
                        Files.copy(srcFile, dstFile, StandardCopyOption.REPLACE_EXISTING);
                    }
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }

        Brand b = new Brand();
        b.setName(name);
        b.setSlug(slug);
        b.setDescription(description);
        b.setLogo(logoPath);
        b.setStatus(status);

        if (idStr != null && !idStr.isBlank()) {
            int id = Integer.parseInt(idStr.trim());
            b.setId(id);
            boolean ok = brandDAO.update(b);
            if (ok) {
                AlertHelper.setSuccess(req, "Đã cập nhật thương hiệu #" + id + " thành công.");
            } else {
                AlertHelper.setError(req, "Cập nhật thương hiệu #" + id + " thất bại.");
            }
        } else {
            boolean ok = brandDAO.insert(b);
            if (ok) {
                AlertHelper.setSuccess(req, "Đã thêm thương hiệu \"" + name + "\" thành công.");
            } else {
                AlertHelper.setError(req, "Thêm thương hiệu mới thất bại.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/brands");
    }

    private String toSlug(String input) {
        String normalized = Normalizer.normalize(input, Normalizer.Form.NFD);
        String withoutDiacritics = Pattern.compile("\\p{InCombiningDiacriticalMarks}+").matcher(normalized).replaceAll("");
        withoutDiacritics = withoutDiacritics.replace('đ', 'd').replace('Đ', 'd');
        return withoutDiacritics.toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-+|-+$", "");
    }
}
