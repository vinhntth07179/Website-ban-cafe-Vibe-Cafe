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
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 10 * 1024 * 1024
)

public class ProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final BrandDAO brandDAO = new BrandDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Product product = productDAO.findById(id);
            if (product != null) {
                req.setAttribute("pageTitle", "Sửa Sản Phẩm #" + product.getId() + " - Vibe Cafe");
                req.setAttribute("product", product);
                req.setAttribute("categories", categoryDAO.findAll(null, null));
                req.setAttribute("brands", brandDAO.findAll(null, null));
                req.getRequestDispatcher("/WEB-INF/views/admin/products/form.jsp").forward(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/admin/products");
            return;
        }
        if ("delete".equals(action)) {
            productDAO.delete(Integer.parseInt(req.getParameter("id")));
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

            String uploadDirPath = req.getServletContext().getRealPath("/assets/images");
            if (uploadDirPath == null) {
                uploadDirPath = "src/main/webapp/assets/images";
            }
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            filePart.write(new File(uploadDir, fileName).getAbsolutePath());
            imagePath = "/assets/images/" + fileName;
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
