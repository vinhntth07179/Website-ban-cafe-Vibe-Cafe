<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="resolvedUser" value="${not empty authUser ? authUser : (not empty sessionScope.currentUser ? sessionScope.currentUser : sessionScope.user)}" />
<c:set var="displayName" value="${not empty resolvedUser.fullName ? resolvedUser.fullName : resolvedUser.email}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle}" default="Vibe Cafe"/></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/storefront.css">

</head>
<body>
<header class="store-header">
    <a class="store-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>

    <nav class="main-nav" aria-label="Main navigation">
        <a class="nav-link active" href="${pageContext.request.contextPath}/home">Home</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/home#trending">Trending</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/home#categories">Categories</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/home#about">About</a>
    </nav>

    <div class="header-actions" style="display:flex; align-items:center; gap:12px;">
    <c:choose>
        <c:when test="${not empty resolvedUser}">
            <div class="user-profile-chip" style="display:inline-flex; align-items:center; gap:8px;">
                <span class="user-avatar"
                      style="width:30px; height:30px; border-radius:50%; background:linear-gradient(135deg, #6f4e37 0%, #3e2723 100%); color:#ffffff; font-size:12.5px; font-weight:700; display:inline-flex; align-items:center; justify-content:center; flex-shrink:0; text-transform:uppercase; box-shadow:0 2px 6px rgba(62,39,35,0.2);">
                    <c:out value="${fn:substring(displayName, 0, 1)}" />
                </span>
                <span class="header-link" style="font-weight:600; color:#3e2723; white-space:nowrap;">
                    <c:out value="${displayName}" />
                </span>
            </div>
            <a class="header-button" href="${pageContext.request.contextPath}/logout">Logout</a>
        </c:when>
        <c:otherwise>
            <a class="header-link" href="${pageContext.request.contextPath}/login">Login</a>
            <a class="header-button" href="${pageContext.request.contextPath}/register">Sign up</a>
        </c:otherwise>
    </c:choose>
    <a class="cart-link" href="${pageContext.request.contextPath}/cart" aria-label="Shopping cart">Cart</a>
    </div>
</header>

<main class="store-main">
    <section class="promotion-banner">
        <div class="promotion-copy">
            <p class="eyebrow">A BETTER CUP STARTS HERE</p>
            <h1><c:out value="${promotionTitle}" default="Find Your Perfect Coffee"/></h1>
            <p class="promotion-subtitle">
                <c:out value="${promotionSubtitle}" default="Discover coffee for every moment."/>
            </p>
            <a class="primary-button" href="${pageContext.request.contextPath}/home#trending">
                <c:out value="${promotionButtonText}" default="Explore coffee"/>
            </a>
        </div>
        <div class="promotion-mark" aria-hidden="true">VC</div>
    </section>

    <section class="content-section" id="trending">
        <div class="section-heading">
            <div>
                <p class="eyebrow">CUSTOMER FAVOURITES</p>
                <h2>Top trending products</h2>
                <p class="section-description">The coffees customers are choosing most.</p>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty trendingProducts}">
                <div class="product-grid">
                    <c:forEach var="product" items="${trendingProducts}">
                        <article class="product-card">
                            <a class="product-image-link"
                               href="${pageContext.request.contextPath}/product?id=${product.id}">
                                <c:choose>
                                    <c:when test="${not empty product.imageUrl}">
                                        <img class="product-image"
                                             src="${pageContext.request.contextPath}${product.imageUrl}"
                                             alt="<c:out value='${product.name}'/>">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="image-placeholder">VIBE CAFE</div>
                                    </c:otherwise>
                                </c:choose>
                            </a>
                            <div class="product-info">
                                <p class="product-category"><c:out value="${product.categoryName}" default="Coffee"/></p>
                                <h3><c:out value="${product.name}"/></h3>
                                <p class="product-description">
                                    <c:out value="${product.description}" default="Explore this coffee and its available variants."/>
                                </p>
                                <a class="text-link" href="${pageContext.request.contextPath}/product?id=${product.id}">
                                    View product <span aria-hidden="true">→</span>
                                </a>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <p class="empty-state">Trending products will appear here once customer orders are recorded.</p>
            </c:otherwise>
        </c:choose>
    </section>

    <section class="content-section category-section" id="categories">
        <div class="section-heading">
            <div>
                <p class="eyebrow">FIND YOUR FAVOURITE</p>
                <h2>Explore by category</h2>
                <p class="section-description">A noteworthy pick from each coffee category.</p>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty categoryHighlights}">
                <div class="category-grid">
                    <c:forEach var="entry" items="${categoryHighlights}">
                        <c:set var="product" value="${entry.value}"/>
                        <article class="category-card" id="category-${product.categoryId}">
                            <div class="category-card-heading">
                                <span class="category-label">CATEGORY SPOTLIGHT</span>
                                <h3><c:out value="${product.categoryName}" default="Featured category"/></h3>
                            </div>
                            <div class="category-product">
                                <c:choose>
                                    <c:when test="${not empty product.imageUrl}">
                                        <img class="category-image"
                                             src="${pageContext.request.contextPath}${product.imageUrl}"
                                             alt="<c:out value='${product.name}'/>">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="category-image image-placeholder">VIBE CAFE</div>
                                    </c:otherwise>
                                </c:choose>
                                <div class="category-product-info">
                                    <p class="eyebrow">OUR NOTABLE PICK</p>
                                    <h4><c:out value="${product.name}"/></h4>
                                    <p><c:out value="${product.description}" default="Discover more about this category highlight."/></p>
                                    <a class="text-link" href="${pageContext.request.contextPath}/product?id=${product.id}">
                                        Discover product <span aria-hidden="true">→</span>
                                    </a>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <p class="empty-state">Category highlights will appear when active categories have products.</p>
            </c:otherwise>
        </c:choose>
    </section>

    <section class="about-strip" id="about">
        <h2>Good coffee, good moments.</h2>
        <p>Vibe Cafe brings together coffees selected for your everyday rituals.</p>
    </section>
</main>

<footer class="store-footer">
    <a class="store-brand footer-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <p>&copy; 2026 Vibe Cafe. All rights reserved.</p>
</footer>
</body>
</html>
