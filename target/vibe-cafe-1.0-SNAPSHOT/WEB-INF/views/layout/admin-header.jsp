<%-- 
    Document   : admin-header
    Created on : Dec 4, 2026, 12:25:06 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header class="admin-topbar" style="display:flex; justify-content:space-between; align-items:center; background:#fff; padding:14px 24px; border-radius:8px; box-shadow:0 2px 6px rgba(0,0,0,0.05); margin-bottom:24px;">
    <div class="topbar-title">
        <strong>${not empty pageTitle ? pageTitle : 'Vibe Cafe Admin'}</strong>
    </div>
    <div class="topbar-user" style="display:flex; align-items:center; gap:14px; font-size:14px;">
        <c:if test="${not empty sessionScope.USER_SESSION}">
            <span>Xin chào, <strong>${sessionScope.USER_SESSION.fullName}</strong> (${sessionScope.USER_SESSION.roleName})</span>
            <a href="${pageContext.request.contextPath}/logout" style="color:#6F4E37; font-weight:600; text-decoration:none;">Đăng xuất</a>
        </c:if>
    </div>
</header>