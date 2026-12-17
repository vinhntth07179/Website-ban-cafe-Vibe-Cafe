package com.vibecafe.controller.store;

import com.vibecafe.dao.CategoryDAO;
import com.vibecafe.dao.StorefrontDAO;
import com.vibecafe.model.Category;
import com.vibecafe.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/**
 * Customer storefront homepage controller.
 *
 * URL: /home
 * View to be created next: /WEB-INF/views/store/home.jsp
 */
@WebServlet("/home")
public class StorefrontServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final StorefrontDAO storefrontDAO = new StorefrontDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Navigation links: only categories customers can browse.
        List<Category> categories = categoryDAO.findAll(null, "active");

        // Homepage sections.
        List<Product> trendingProducts = storefrontDAO.findTrendingProducts(8);
        Map<Integer, Product> categoryHighlights = storefrontDAO.findCategoryHighlights();

        request.setAttribute("categories", categories);
        request.setAttribute("trendingProducts", trendingProducts);
        request.setAttribute("categoryHighlights", categoryHighlights);

        // The schema has no promotions table yet, so this is editorial/static
        // homepage content. It can later be moved into a promotions table.
        request.setAttribute("promotionTitle", "Find Your Perfect Coffee");
        request.setAttribute("promotionSubtitle",
                "Discover carefully selected coffee beans and blends for every moment.");
        request.setAttribute("promotionButtonText", "Explore coffee");
        request.setAttribute("promotionButtonUrl", request.getContextPath() + "/home#trending");

        request.setAttribute("pageTitle", "Vibe Cafe | Coffee for Every Moment");
        request.getRequestDispatcher("/WEB-INF/views/store/home.jsp")
                .forward(request, response);
    }
}
