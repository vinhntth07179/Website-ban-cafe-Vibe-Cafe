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
    <title><c:out value="${pageTitle}" default="Thank You | Vibe Cafe"/></title>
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

<main class="success-main">
    <section class="success-card">
        <div class="success-mark">✓</div>
        <p class="checkout-eyebrow">VIBE CAFE</p>
        <h1>Thank you for purchasing our product!</h1>
        <p class="success-message">Your order has been received. We appreciate your support and hope you enjoy every cup.</p>
        <div class="success-order-details">
            <div><span>Order number</span><strong><c:out value="${order.orderCode}"/></strong></div>
            <div><span>Payment method</span><strong><c:choose>
                <c:when test="${order.paymentMethod eq 'COD'}">COD</c:when>
                <c:when test="${order.paymentMethod eq 'BANKING'}">Banking</c:when>
                <c:when test="${order.paymentMethod eq 'ZALOPAY'}">ZaloPay</c:when>
                <c:when test="${order.paymentMethod eq 'MOMO'}">MoMo</c:when>
                <c:otherwise>VNPay</c:otherwise>
            </c:choose></strong></div>
            <div><span>Order total</span><strong><fmt:formatNumber value="${order.totalAmount}" type="currency" currencyCode="VND" maxFractionDigits="0"/></strong></div>
            <div><span>Payment status</span><strong><c:choose><c:when test="${order.paymentMethod eq 'COD'}">Pay on delivery</c:when><c:otherwise>Awaiting payment confirmation</c:otherwise></c:choose></strong></div>
        </div>
        <p class="success-payment-note">This project demonstration does not verify or record real online payments.</p>
        <a class="checkout-submit-button success-home-button" href="${pageContext.request.contextPath}/home">Back to homepage</a>
    </section>
</main>

<footer class="store-footer">
    <a class="store-brand footer-brand" href="${pageContext.request.contextPath}/home">VIBE <span>CAFE</span></a>
    <p>&copy; 2026 Vibe Cafe. All rights reserved.</p>
</footer>
</body>
</html>
