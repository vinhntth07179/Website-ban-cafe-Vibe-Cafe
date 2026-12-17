package com.vibecafe.controller.admin;

import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.model.Category;
import com.vibecafe.util.AlertHelper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.text.Normalizer;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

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
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");
        try {
            if ("edit".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isBlank()) {
                    int id = Integer.parseInt(idParam.trim());
                    Category category = dao.findById(id);
                    if (category != null) {
                        req.setAttribute("pageTitle", "Sửa Danh Mục #" + category.getId() + " - Vibe Cafe");
                        req.setAttribute("category", category);
                        req.getRequestDispatcher("/WEB-INF/views/admin/categories/form.jsp").forward(req, resp);
                        return;
                    }
                }
                AlertHelper.setError(req, "Không tìm thấy danh mục cần sửa.");
                resp.sendRedirect(req.getContextPath() + "/admin/categories");
                return;
            }

            if ("delete".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isBlank()) {
                    int id = Integer.parseInt(idParam.trim());
                    boolean ok = dao.deleteIfUnused(id);
                    if (ok) {
                        AlertHelper.setSuccess(req, "Đã xóa danh mục #" + id + " thành công.");
                    } else {
                        AlertHelper.setError(req, "Không thể xóa danh mục #" + id + " vì đang có sản phẩm thuộc danh mục này.");
                    }
                } else {
                    AlertHelper.setError(req, "ID danh mục không hợp lệ.");
                }
                resp.sendRedirect(req.getContextPath() + "/admin/categories");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            AlertHelper.setError(req, "Đã xảy ra lỗi khi xử lý thao tác danh mục.");
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
            return;
        }

        req.setAttribute("pageTitle", "Quản Lý Danh Mục - Vibe Cafe");
        try {
            List<Category> categories = dao.findAll(req.getParameter("q"), req.getParameter("status"));
            req.setAttribute("categories", categories != null ? categories : Collections.emptyList());
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("categories", Collections.emptyList());
            AlertHelper.setError(req, "Không thể tải danh sách danh mục.");
        }

        req.getRequestDispatcher("/WEB-INF/views/admin/categories/list.jsp").forward(req, resp);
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
            AlertHelper.setError(req, "Tên danh mục không được để trống.");
            resp.sendRedirect(req.getContextPath() + "/admin/categories");
            return;
        }

        if (slug.isBlank()) {
            slug = toSlug(name);
        }

        String existingImage = req.getParameter("existingImage");
        String imagePath = (existingImage != null && !existingImage.isBlank()) ? existingImage.trim() : null;

        Part filePart = null;
        try {
            String contentType = req.getContentType();
            if (contentType != null && contentType.toLowerCase(Locale.ROOT).startsWith("multipart/")) {
                filePart = req.getPart("imageFile");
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

            String fileName = "cat-" + System.currentTimeMillis() + ext;

            String uploadDirPath = req.getServletContext().getRealPath("/assets/images/categories");
            if (uploadDirPath == null) {
                uploadDirPath = "src/main/webapp/assets/images/categories";
            }
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            File savedFile = new File(uploadDir, fileName);
            filePart.write(savedFile.getAbsolutePath());
            imagePath = "/assets/images/categories/" + fileName;

            try {
                File sourceWebDir = new File(System.getProperty("user.dir"), "web/assets/images/categories");
                if (sourceWebDir.getParentFile() == null || !sourceWebDir.getParentFile().exists()) {
                    sourceWebDir = new File(System.getProperty("user.dir"), "src/main/webapp/assets/images/categories");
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

        Category c = new Category();
        c.setName(name);
        c.setSlug(slug);
        c.setDescription(description);
        c.setImage(imagePath);
        c.setStatus(status);

        try {
            if (idStr != null && !idStr.isBlank()) {
                int id = Integer.parseInt(idStr.trim());
                c.setId(id);
                boolean ok = dao.update(c);
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã cập nhật danh mục #" + id + " thành công.");
                } else {
                    AlertHelper.setError(req, "Cập nhật danh mục #" + id + " thất bại.");
                }
            } else {
                boolean ok = dao.insert(c);
                if (ok) {
                    AlertHelper.setSuccess(req, "Đã thêm danh mục \"" + name + "\" thành công.");
                } else {
                    AlertHelper.setError(req, "Thêm danh mục mới thất bại.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            AlertHelper.setError(req, "Lỗi khi lưu danh mục.");
        }

        resp.sendRedirect(req.getContextPath() + "/admin/categories");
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
