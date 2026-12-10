<%-- 
    Document   : staff-header
    Created on : Dec 9, 2026, 1:39:10 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="sessionUser" value="${not empty sessionScope.user ? sessionScope.user : sessionScope.currentUser}" />

<style>
    .staff-topbar {
        background-color: #ffffff;
        padding: 14px 24px;
        margin-bottom: 22px;
        border-radius: 10px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 12px;
    }

    .staff-topbar-title {
        font-size: 16px;
        font-weight: 700;
        color: #2c1e18;
    }

    .staff-topbar-user {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 14px;
        color: #3e2723;
    }

    .staff-avatar-badge {
        width: 34px;
        height: 34px;
        border-radius: 50%;
        background-color: #6F4E37;
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 700;
        font-size: 13px;
        text-transform: uppercase;
    }

    .staff-role-tag {
        background-color: #efebe9;
        color: #5d4037;
        padding: 3px 9px;
        border-radius: 10px;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
    }

    .staff-topbar-logout {
        color: #6d5d53;
        text-decoration: none;
        font-size: 13px;
        font-weight: 600;
        margin-left: 6px;
    }

    .staff-topbar-logout:hover {
        color: #2c1e18;
        text-decoration: underline;
    }
</style>

<header class="staff-topbar">
    <div class="staff-topbar-title">
        <c:out value="${not empty pageTitle ? pageTitle : 'Khu Vực Nhân Viên - Vibe Cafe'}" />
    </div>

    <div class="staff-topbar-user">
        <c:set var="displayName" value="${not empty sessionUser and not empty sessionUser.fullName ? sessionUser.fullName : 'Nhân Viên'}" />
        <span class="staff-avatar-badge">
            <c:out value="${displayName.substring(0, 1)}" />
        </span>
        <span>Xin chào, <strong><c:out value="${displayName}" /></strong></span>
        <span class="staff-role-tag">
            <c:out value="${not empty sessionUser and not empty sessionUser.roleName ? sessionUser.roleName : 'STAFF'}" />
        </span>
    </div>
</header>