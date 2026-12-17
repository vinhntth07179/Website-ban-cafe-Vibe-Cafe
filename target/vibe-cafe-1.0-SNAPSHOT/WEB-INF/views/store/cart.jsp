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
    <title><c:out value="${pageTitle}" default="Your Cart | Vibe Cafe"/></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/storefront.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cart.css">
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

<main class="cart-main">
    <div class="cart-heading">
        <div>
            <p class="cart-eyebrow">YOUR SELECTION</p>
            <h1>Shopping cart</h1>
            <p class="cart-intro">Review your coffee selection before continuing.</p>
        </div>
        <a class="cart-continue-link" href="${pageContext.request.contextPath}/home">← Continue shopping</a>
    </div>

    <c:if test="${not empty cartMessage}">
        <div class="cart-alert ${cartMessageType}"><c:out value="${cartMessage}"/></div>
    </c:if>

    <c:choose>
        <c:when test="${not empty cartItems}">
            <div class="cart-layout">
                <section class="cart-items-panel" aria-label="Cart items">
                    <div class="cart-items-heading">
                        <span>Product</span>
                        <span>Quantity</span>
                        <span>Subtotal</span>
                    </div>
                    <c:forEach var="item" items="${cartItems}">
                        <article class="cart-item">
                            <div class="cart-product-cell">
                                <a class="cart-product-image" href="${pageContext.request.contextPath}/product?id=${item.productId}">
                                    <c:choose>
                                        <c:when test="${not empty item.imageUrl}">
                                            <img src="${pageContext.request.contextPath}${item.imageUrl}" alt="<c:out value='${item.productName}'/>" onerror="this.style.display='none';this.nextElementSibling.style.display='grid';">
                                            <span class="cart-image-fallback" style="display:none">VIBE CAFE</span>
                                        </c:when>
                                        <c:otherwise><span class="cart-image-fallback">VIBE CAFE</span></c:otherwise>
                                    </c:choose>
                                </a>
                                <div class="cart-product-copy">
                                    <h2><c:out value="${item.productName}"/></h2>
                                    <p><c:out value="${item.variantName}"/></p>
                                    <c:if test="${not empty item.sku}"><small>SKU: <c:out value="${item.sku}"/></small></c:if>
                                    <span class="cart-unit-price">
                                        <fmt:formatNumber value="${item.unitPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                        <span> / item</span>
                                    </span>
                                </div>
                            </div>

                            <div class="cart-quantity-cell">
                                <form class="cart-update-form" action="${pageContext.request.contextPath}/cart" method="post">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="itemId" value="${item.id}">
                                    <label class="visually-hidden" for="quantity-${item.id}">Quantity for <c:out value="${item.productName}"/></label>
                                    <input id="quantity-${item.id}" type="number" name="quantity" min="1" max="99" value="${item.quantity}" required>
                                    <button type="submit" class="cart-update-button">Update</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/cart" method="post" class="cart-remove-form">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="itemId" value="${item.id}">
                                    <button type="submit" class="cart-remove-button">Remove</button>
                                </form>
                            </div>

                            <div class="cart-subtotal-cell">
                                <strong><fmt:formatNumber value="${item.subtotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong>
                            </div>
                        </article>
                    </c:forEach>
                </section>

                <aside class="cart-summary">
                    <p class="cart-summary-eyebrow">ORDER OVERVIEW</p>
                    <h2>Cart summary</h2>
                    <div class="cart-summary-line">
                        <span>Subtotal</span>
                        <strong><fmt:formatNumber value="${cartTotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong>
                    </div>
                    <div class="cart-summary-line cart-summary-muted">
                        <span>Shipping</span>
                        <span>Calculated at checkout</span>
                    </div>
                    <div class="cart-summary-total">
                        <span>Estimated total</span>
                        <strong><fmt:formatNumber value="${cartTotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong>
                    </div>
                    <p class="cart-summary-note">Shipping fees and final order details will be confirmed during checkout.</p>
                    <a class="cart-checkout-button" href="${pageContext.request.contextPath}/checkout">Proceed to checkout</a>
                </aside>
            </div>
        </c:when>
        <c:otherwise>
            <section class="cart-empty">
                <div class="cart-empty-mark">VC</div>
                <p class="cart-eyebrow">NOTHING HERE JUST YET</p>
                <h2>Your cart is waiting for good coffee.</h2>
                <p>Explore the collection and add something you love.</p>
                <a class="cart-empty-button" href="${pageContext.request.contextPath}/home">Explore coffee</a>
            </section>
        </c:otherwise>
    </c:choose>
</main>

<footer class="store-footer">
    <a class="store-brand footer-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <p>&copy; 2026 Vibe Cafe. All rights reserved.</p>
</footer>
</body>
</html>
