package com.vibecafe.controller.store;

import com.vibecafe.dao.StorefrontDAO;
import com.vibecafe.model.Product;
import com.vibecafe.model.ProductVariant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {

    private final StorefrontDAO storefrontDAO = new StorefrontDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idValue = request.getParameter("id");
        int productId;
        try {
            productId = Integer.parseInt(idValue);
            if (productId <= 0) throw new NumberFormatException();
        } catch (NumberFormatException ex) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        Product product = storefrontDAO.findActiveProductById(productId);
        if (product == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        List<ProductVariant> variants = storefrontDAO.findActiveVariantsForProduct(productId);
        request.setAttribute("product", product);
        request.setAttribute("variants", variants);
        request.setAttribute("pageTitle", product.getName() + " | Vibe Cafe");
        request.getRequestDispatcher("/WEB-INF/views/store/product-detail.jsp")
                .forward(request, response);
    }
}
