package com.vibecafe.controller.admin;

import com.vibecafe.dao.BrandDAO;
import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.dao.ProductDAO;
import com.vibecafe.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;

import java.io.IOException;
import java.nio.file.Path;

@WebServlet("/admin/products")

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,      // 1MB
    maxFileSize = 1024 * 1024 * 5,        // 5MB
    maxRequestSize = 1024 * 1024 * 10     // 10MB
)

public class ProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final BrandDAO brandDAO = new BrandDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                int id = Integer.parseInt(idParam.trim());
                Product product = productDAO.findById(id);
                if (product != null) {
                    req.setAttribute("pageTitle", "Sửa Sản Phẩm #" + product.getId() + " - Vibe Cafe");
                    req.setAttribute("product", product);
                    req.setAttribute("categories", categoryDAO.findAll(null, null));
                    req.setAttribute("brands", brandDAO.findAll(null, null));
                    req.getRequestDispatcher("/WEB-INF/views/admin/products/form.jsp").forward(req, resp);
                    return;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/admin/products");
            return;
        }
        if ("delete".equals(action)) {
            String idParam = req.getParameter("id");
            if (idParam != null && !idParam.isBlank()) {
                productDAO.delete(Integer.parseInt(idParam.trim()));
            }
            resp.sendRedirect(req.getContextPath() + "/admin/products");
            return;
        }
        req.setAttribute("pageTitle", "Quản Lý Sản Phẩm - Vibe Cafe");
        req.setAttribute("products", productDAO.findAll(
                req.getParameter("q"),
                req.getParameter("categoryId"),
                req.getParameter("brandId"),
                req.getParameter("status")));
        req.setAttribute("categories", categoryDAO.findAll(null, null));
        req.setAttribute("brands", brandDAO.findAll(null, null));
        req.getRequestDispatcher("/WEB-INF/views/admin/products/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String name = req.getParameter("name");
        String slug = req.getParameter("slug");
        int categoryId = Integer.parseInt(req.getParameter("categoryId"));
        String brandIdStr = req.getParameter("brandId");
        Integer brandId = (brandIdStr != null && !brandIdStr.isBlank()) ? Integer.parseInt(brandIdStr) : null;
        String origin = req.getParameter("origin");
        String description = req.getParameter("description");
        String status = req.getParameter("status");
        boolean featured = req.getParameter("featured") != null;

        String existingImage = req.getParameter("existingImage");
        String imagePath = (existingImage != null && !existingImage.isBlank()) ? existingImage : null;

        Part filePart = null;
        try {
            filePart = req.getPart("imageFile");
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
            String fileName = "prod-" + System.currentTimeMillis() + ext;

            String uploadDirPath = req.getServletContext().getRealPath("/assets/images/products");
            if (uploadDirPath == null) {
                uploadDirPath = "src/main/webapp/assets/images/products";
            }
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            filePart.write(new File(uploadDir, fileName).getAbsolutePath());
            imagePath = "/assets/images/products/" + fileName;
        }

        Product p = new Product();
        p.setName(name);
        p.setSlug(slug);
        p.setCategoryId(categoryId);
        p.setBrandId(brandId);
        p.setOrigin(origin);
        p.setDescription(description);
        p.setStatus(status);
        p.setFeatured(featured);
        p.setImageUrl(imagePath);

        if (idStr != null && !idStr.isBlank()) {
            p.setId(Integer.parseInt(idStr));
            productDAO.update(p);
        } else {
            productDAO.insert(p);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/products");
    }
}
