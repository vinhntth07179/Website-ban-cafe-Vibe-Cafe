<%-- 
    Document   : staff-sidebar.jsp
    Created on : Dec 9, 2026, 1:36:52 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="uri" value="${pageContext.request.requestURI}" />

<style>
    .staff-sidebar {
        width: 245px;
        min-height: 100vh;
        background-color: #2c1b12;
        color: #f5ebe0;
        position: fixed;
        top: 0;
        left: 0;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        box-shadow: 2px 0 8px rgba(0, 0, 0, 0.12);
        z-index: 100;
    }

    .staff-sidebar-brand {
        padding: 22px 20px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.08);
    }

    .staff-sidebar-brand h2 {
        margin: 0;
        font-size: 20px;
        font-weight: 700;
        color: #ffffff;
        letter-spacing: 0.3px;
    }

    .staff-sidebar-brand p {
        margin: 4px 0 0 0;
        font-size: 12px;
        color: #d7ccc8;
    }

    .staff-nav-group-title {
        padding: 16px 20px 8px 20px;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.8px;
        color: #bcaaa4;
    }

    .staff-nav-list {
        list-style: none;
        margin: 0;
        padding: 0 10px;
    }

    .staff-nav-item {
        margin-bottom: 4px;
    }

    .staff-nav-link {
        display: flex;
        align-items: center;
        gap: 11px;
        padding: 11px 14px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 14px;
        font-weight: 500;
        color: #efebe9;
        transition: background-color 0.2s ease, color 0.2s ease;
    }

    .staff-nav-link svg,
    .staff-logout-link svg {
        width: 18px;
        height: 18px;
        flex-shrink: 0;
        stroke: currentColor;
        fill: none;
        stroke-width: 1.9;
        stroke-linecap: round;
        stroke-linejoin: round;
    }

    .staff-nav-link:hover {
        background-color: rgba(111, 78, 55, 0.45);
        color: #ffffff;
    }

    .staff-nav-link.active {
        background-color: #6F4E37;
        color: #ffffff;
        font-weight: 600;
    }

    .staff-sidebar-footer {
        padding: 14px 10px 18px 10px;
        border-top: 1px solid rgba(255, 255, 255, 0.08);
    }

    .staff-logout-link {
        display: flex;
        align-items: center;
        gap: 11px;
        padding: 10px 14px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 14px;
        color: #ffab91;
        transition: background-color 0.2s ease, color 0.2s ease;
    }

    .staff-logout-link:hover {
        background-color: rgba(211, 47, 47, 0.18);
        color: #ffffff;
    }

    .main-content {
        margin-left: 245px;
    }

    @media (max-width: 900px) {
        .staff-sidebar {
            position: static;
            width: 100%;
            min-height: auto;
        }
        .main-content {
            margin-left: 0;
        }
    }
</style>

<aside class="staff-sidebar">
    <div>
        <div class="staff-sidebar-brand">
            <h2>Vibe Cafe Staff</h2>
            <p>Quầy &amp; vận hành nhân viên</p>
        </div>

        <div class="staff-nav-group-title">Tổng quan</div>
        <ul class="staff-nav-list">
            <li class="staff-nav-item">
                <a href="${ctx}/staff/dashboard"
                   class="staff-nav-link ${uri.contains('/staff/dashboard') ? 'active' : ''}">
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                    <rect x="3" y="3" width="7" height="9" rx="1.5"></rect>
                    <rect x="14" y="3" width="7" height="5" rx="1.5"></rect>
                    <rect x="14" y="12" width="7" height="9" rx="1.5"></rect>
                    <rect x="3" y="16" width="7" height="5" rx="1.5"></rect>
                    </svg>
                    <span>Dashboard</span>
                </a>
            </li>
        </ul>

        <div class="staff-nav-group-title">Nghiệp vụ</div>
        <ul class="staff-nav-list">
            <li class="staff-nav-item">
                <a href="${ctx}/staff/orders"
                   class="staff-nav-link ${uri.contains('/staff/orders') or uri.contains('/admin/orders') ? 'active' : ''}">
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"></path>
                    <rect x="9" y="3" width="6" height="4" rx="1"></rect>
                    <line x1="9" y1="12" x2="15" y2="12"></line>
                    <line x1="9" y1="16" x2="13" y2="16"></line>
                    </svg>
                    <span>Đơn hàng</span>
                </a>
            </li>
            <li class="staff-nav-item">
                <a href="${ctx}/staff/customers"
                   class="staff-nav-link ${uri.contains('/staff/customers') or uri.contains('/admin/users') ? 'active' : ''}">
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"></path>
                    <circle cx="9" cy="7" r="4"></circle>
                    <path d="M22 21v-2a4 4 0 0 0-3-3.87"></path>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                    </svg>
                    <span>Khách hàng & Hỗ trợ</span>
                </a>
            </li>
        </ul>
    </div>

    <div class="staff-sidebar-footer">
        <a href="${ctx}/logout" class="staff-logout-link">
            <svg viewBox="0 0 24 24" aria-hidden="true">
            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
            <polyline points="16 17 21 12 16 7"></polyline>
            <line x1="21" y1="12" x2="9" y2="12"></line>
            </svg>
            <span>Đăng xuất</span>
        </a>
    </div>
</aside>