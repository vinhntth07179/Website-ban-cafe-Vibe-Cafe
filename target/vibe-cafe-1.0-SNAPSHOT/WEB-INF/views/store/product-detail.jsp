<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="resolvedUser" value="${not empty authUser ? authUser : (not empty sessionScope.currentUser ? sessionScope.currentUser : sessionScope.user)}" />
<c:set var="displayName" value="${not empty resolvedUser.fullName ? resolvedUser.fullName : resolvedUser.email}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle}" default="Product | Vibe Cafe"/></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/storefront.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/product-detail.css">
</head>
<body>
<header class="store-header">
    <a class="store-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <nav class="main-nav" aria-label="Main navigation">
        <a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/home#trending">Trending</a>
        <a class="nav-link" href="${pageContext.request.contextPath}/home#categories">Categories</a>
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

<main class="product-detail-main">
    <p class="breadcrumb"><a href="${pageContext.request.contextPath}/home">Home</a> / <c:out value="${product.categoryName}" default="Coffee"/> / <c:out value="${product.name}"/></p>
    <section class="product-detail-layout">
        <div class="detail-image-panel">
            <c:choose>
                <c:when test="${not empty product.imageUrl}">
                    <img class="detail-product-image" src="${pageContext.request.contextPath}${product.imageUrl}" alt="<c:out value='${product.name}'/>" onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
                    <div class="detail-image-placeholder" style="display:none">VIBE CAFE</div>
                </c:when>
                <c:otherwise>
                    <div class="detail-image-placeholder">VIBE CAFE</div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="detail-information">
            <p class="detail-eyebrow"><c:out value="${product.categoryName}" default="COFFEE"/></p>
            <h1><c:out value="${product.name}"/></h1>
            <c:if test="${not empty product.brandName}">
                <p class="detail-brand">By <c:out value="${product.brandName}"/></p>
            </c:if>
            <p class="detail-description"><c:out value="${product.description}" default="Discover this coffee from Vibe Cafe."/></p>

            <c:if test="${not empty product.origin}">
                <p class="detail-origin"><strong>Origin:</strong> <c:out value="${product.origin}"/></p>
            </c:if>

            <c:choose>
                <c:when test="${not empty variants}">
                    <form class="detail-purchase-form" action="${pageContext.request.contextPath}/cart" method="post">
                        <input type="hidden" name="action" value="add">
                        <label for="variantId">Choose an option</label>
                        <select id="variantId" name="variantId" required>
                            <c:forEach var="variant" items="${variants}">
		<option value="${variant.id}">
                                    <c:out value="${variant.variantName}"/> —
                                    <c:choose>
                                        <c:when test="${variant.salePrice != null}">
			<fmt:formatNumber value="${variant.salePrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
		    </c:when>
                                        <c:otherwise>
			<fmt:formatNumber value="${variant.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
		    </c:otherwise>
                                    </c:choose>
                                </option>
                            </c:forEach>
                        </select>
                        <label for="quantity">Quantity</label>
                        <input id="quantity" type="number" name="quantity" min="1" value="1" required>
                        <button class="detail-add-button" type="submit">Add to cart</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="detail-unavailable">This product currently has no available options.</div>
                </c:otherwise>
            </c:choose>
            <a class="detail-back-link" href="${pageContext.request.contextPath}/home">← Back to shopping</a>
        </div>
    </section>
</main>
<footer class="store-footer">
    <a class="store-brand footer-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <p>&copy; 2026 Vibe Cafe. All rights reserved.</p>
</footer>
</body>
</html>