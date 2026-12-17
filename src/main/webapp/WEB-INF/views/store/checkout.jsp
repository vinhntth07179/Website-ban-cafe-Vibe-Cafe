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
    <title><c:out value="${pageTitle}" default="Checkout | Vibe Cafe"/></title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/storefront.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/checkout.css">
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

<main class="checkout-main">
    <div class="checkout-heading">
        <div>
            <p class="checkout-eyebrow">ALMOST YOURS</p>
            <h1>Checkout</h1>
            <p class="checkout-intro">Add your delivery details and choose how you'd like to pay.</p>
        </div>
        <a class="checkout-back-link" href="${pageContext.request.contextPath}/cart">← Back to cart</a>
    </div>

    <c:if test="${not empty checkoutError}">
        <div class="checkout-alert"><c:out value="${checkoutError}"/></div>
    </c:if>

    <form class="checkout-layout" action="${pageContext.request.contextPath}/checkout" method="post">
        <div class="checkout-left-column">
            <section class="checkout-panel">
                <div class="checkout-section-heading">
                    <span class="checkout-step">01</span>
                    <div><h2>Shipping information</h2><p>Where should we deliver your order?</p></div>
                </div>
                <div class="checkout-fields">
                    <div class="checkout-field full-width">
                        <label for="recipientName">Recipient name</label>
                        <input id="recipientName" name="recipientName" type="text" maxlength="150" value="<c:out value='${customer.fullName}'/>" required>
                    </div>
                    <div class="checkout-field full-width">
                        <label for="phone">Phone number</label>
                        <input id="phone" name="phone" type="tel" maxlength="20" value="<c:out value='${customer.phone}'/>" placeholder="Your contact number" required>
                    </div>
                    <div class="checkout-field">
                        <label for="province">Province / City</label>
                        <input id="province" name="province" type="text" maxlength="100" placeholder="e.g. Hai Phong" required>
                    </div>
                    <div class="checkout-field">
                        <label for="district">District</label>
                        <input id="district" name="district" type="text" maxlength="100" placeholder="Your district" required>
                    </div>
                    <div class="checkout-field full-width">
                        <label for="ward">Ward / Commune</label>
                        <input id="ward" name="ward" type="text" maxlength="100" placeholder="Your ward or commune" required>
                    </div>
                    <div class="checkout-field full-width">
                        <label for="addressDetail">Street address</label>
                        <textarea id="addressDetail" name="addressDetail" rows="3" maxlength="255" placeholder="House number, street name, building..." required></textarea>
                    </div>
                </div>
            </section>

            <section class="checkout-panel payment-panel">
                <div class="checkout-section-heading">
                    <span class="checkout-step">02</span>
                    <div><h2>Payment method</h2><p>Choose your preferred payment option.</p></div>
                </div>
                <div class="payment-options">
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="COD" checked required>
                        <span class="payment-option-copy"><strong>COD</strong></span>
                    </label>
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="BANKING">
                        <span class="payment-option-copy"><strong>Banking</strong></span>
                    </label>
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="ZALOPAY">
                        <span class="payment-option-copy"><strong>ZaloPay</strong></span>
                    </label>
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="MOMO">
                        <span class="payment-option-copy"><strong>MoMo</strong></span>
                    </label>
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="VNPAY">
                        <span class="payment-option-copy"><strong>VNPay</strong></span>
                    </label>
                </div>
            </section>
        </div>

        <aside class="checkout-summary">
            <p class="checkout-summary-eyebrow">YOUR ORDER</p>
            <h2>Order summary</h2>
            <div class="checkout-summary-items">
                <c:forEach var="item" items="${cartItems}">
                    <div class="checkout-summary-item">
                        <div><strong><c:out value="${item.productName}"/></strong><small><c:out value="${item.variantName}"/> × ${item.quantity}</small></div>
                        <span><fmt:formatNumber value="${item.subtotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                    </div>
                </c:forEach>
            </div>
            <div class="checkout-total-line"><span>Subtotal</span><strong><fmt:formatNumber value="${cartSubtotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong></div>
            <div class="checkout-total-line muted"><span>Shipping</span><span>Free</span></div>
            <div class="checkout-grand-total"><span>Total</span><strong><fmt:formatNumber value="${cartSubtotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong></div>
            <p class="checkout-summary-note">Shipping is free for this project demonstration. Your order total is recalculated by the server when you confirm.</p>
            <button class="checkout-submit-button" type="submit">Confirm purchase</button>
        </aside>
    </form>
</main>

<footer class="store-footer">
    <a class="store-brand footer-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <p>&copy; 2026 Vibe Cafe. All rights reserved.</p>
</footer>
</body>
</html>
