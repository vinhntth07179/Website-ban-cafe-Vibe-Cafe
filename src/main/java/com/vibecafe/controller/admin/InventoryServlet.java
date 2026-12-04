package com.vibecafe.controller.admin;

import com.vibecafe.dao.InventoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/inventories")
public class InventoryServlet extends HttpServlet {

    private final InventoryDAO dao = new InventoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        boolean lowStock = "1".equals(req.getParameter("lowStock"));
        req.setAttribute("pageTitle", "Quản Lý Kho Hàng - Vibe Cafe");
        req.setAttribute("inventories", dao.findAll(req.getParameter("q"), lowStock));
        req.getRequestDispatcher("/WEB-INF/views/admin/inventories/list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int variantId = Integer.parseInt(req.getParameter("variantId"));
        String mode = req.getParameter("mode"); // in | out | set
        int qty = Integer.parseInt(req.getParameter("quantity"));
        dao.adjustStock(variantId, mode, qty);
        resp.sendRedirect(req.getContextPath() + "/admin/inventories");
    }
}
