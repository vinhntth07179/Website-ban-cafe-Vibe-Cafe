package com.vibecafe.controller.admin;

import com.vibecafe.dao.BrandDAO;
import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.dao.ProductDAO;
import com.vibecafe.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/products")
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
                req.getParameter("q"), req.getParameter("categoryId"),
                req.getParameter("brandId"), req.getParameter("status")));
        req.setAttribute("categories", categoryDAO.findAll(null, null));
        req.setAttribute("brands", brandDAO.findAll(null, null));
        req.getRequestDispatcher("/WEB-INF/views/admin/products/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.setCharacterEncoding("UTF-8");
        Product p = new Product();
        p.setName(req.getParameter("name"));
        p.setSlug(req.getParameter("slug"));
        p.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        String bId = req.getParameter("brandId");
        p.setBrandId((bId != null && !bId.isBlank()) ? Integer.parseInt(bId) : null);
        p.setOrigin(req.getParameter("origin"));
        p.setDescription(req.getParameter("description"));
        p.setStatus(req.getParameter("status"));
        p.setFeatured("on".equals(req.getParameter("featured")));
        String idStr = req.getParameter("id");
        if (idStr != null && !idStr.isBlank()) {
            p.setId(Integer.parseInt(idStr));
            productDAO.update(p);
        } else {
            productDAO.insert(p);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/products");
    }
}
