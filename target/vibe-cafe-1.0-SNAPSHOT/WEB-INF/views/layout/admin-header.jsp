<%-- 
    Document   : admin-header
    Created on : Dec 4, 2026, 12:25:06 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    .vibe-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #ffffff;
        padding: 12px 24px;
        border-radius: 8px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
        margin-bottom: 24px;
        gap: 16px;
    }

    .vibe-header-title {
        font-size: 16px;
        font-weight: 700;
        color: #2c1e18;
        white-space: nowrap;
    }

    .vibe-header-right {
        display: flex;
        align-items: center;
        gap: 16px;
        flex-shrink: 0;
    }

    .vibe-user-box {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .vibe-avatar-img,
    .vibe-avatar-placeholder {
        width: 36px;
        height: 36px;
        min-width: 36px;
        min-height: 36px;
        max-width: 36px;
        max-height: 36px;
        border-radius: 50%;
        object-fit: cover;
        border: 2px solid #d7ccc8;
        display: block;
    }

    .vibe-avatar-placeholder {
        display: flex;
        align-items: center;
        justify-content: center;
        background-color: #efebe9;
    }

    .vibe-avatar-placeholder svg {
        width: 20px;
        height: 20px;
        fill: #6f4e37;
    }

    .vibe-user-meta {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 14px;
        color: #3e2723;
        white-space: nowrap;
    }

    .vibe-role-tag {
        background-color: #efebe9;
        color: #6f4e37;
        font-size: 11px;
        font-weight: 700;
        padding: 2px 8px;
        border-radius: 10px;
    }

    .vibe-logout-btn {
        color: #6f4e37;
        font-size: 14px;
        font-weight: 600;
        text-decoration: none;
        white-space: nowrap;
    }

    .vibe-logout-btn:hover {
        color: #3e2723;
        text-decoration: underline;
    }
</style>

<header class="vibe-header">
    <div class="vibe-header-title">
        <span>${not empty pageTitle ? pageTitle : 'Vibe Cafe Admin'}</span>
    </div>

    <div class="vibe-header-right">
        <c:if test="${not empty sessionScope.USER_SESSION}">
            <div class="vibe-user-box">
                <c:choose>
                    <c:when test="${not empty sessionScope.USER_SESSION.avatar}">
                        <img src="${pageContext.request.contextPath}${sessionScope.USER_SESSION.avatar}"
                             alt="Avatar"
                             class="vibe-avatar-img"
                             onerror="this.style.display='none'; if(this.nextElementSibling) this.nextElementSibling.style.display='flex';">
                        <span class="vibe-avatar-placeholder" style="display:none;">
                            <svg viewBox="0 0 24 24">
                            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                            </svg>
                        </span>
                    </c:when>
                    <c:otherwise>
                        <span class="vibe-avatar-placeholder">
                            <svg viewBox="0 0 24 24">
                            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                            </svg>
                        </span>
                    </c:otherwise>
                </c:choose>

                <div class="vibe-user-meta">
                    <span>Xin chào, <strong>${sessionScope.USER_SESSION.fullName}</strong></span>
                    <span class="vibe-role-tag">${sessionScope.USER_SESSION.roleName}</span>
                </div>
            </div>

            <a href="${pageContext.request.contextPath}/logout" class="vibe-logout-btn">Đăng xuất</a>
        </c:if>
    </div>
</header>