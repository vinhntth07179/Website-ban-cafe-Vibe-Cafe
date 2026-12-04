<%-- 
    Document   : admin-sidebar
    Created on : Dec 4, 2026, 11:14:00 AM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="uri" value="${pageContext.request.requestURI}" />

<aside class="sidebar">
    <div class="sidebar-brand">
        <h2>Vibe Cafe Admin</h2>
        <span class="sidebar-sub">Hệ thống quản trị</span>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-group-title">Tổng quan</div>
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="${fn:contains(uri, '/admin/dashboard') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M3 13h8V3H3v10zm0 8h8v-6H3v6zm10 0h8V11h-8v10zm0-18v6h8V3h-8z"/>
                    </svg>
                    <span>Dashboard</span>
                </a>
            </li>
        </ul>

        <div class="nav-group-title">Danh mục &amp; Sản phẩm</div>
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/admin/categories"
                   class="${fn:contains(uri, '/admin/categories') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M4 6h16v2H4V6zm0 5h16v2H4v-2zm0 5h16v2H4v-2z"/>
                    </svg>
                    <span>Quản lý Danh mục</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/brands"
                   class="${fn:contains(uri, '/admin/brands') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M21.41 11.58l-9-9C12.05 2.22 11.55 2 11 2H4c-1.1 0-2 .9-2 2v7c0 .55.22 1.05.59 1.42l9 9c.36.36.86.58 1.41.58.55 0 1.05-.22 1.41-.59l7-7c.37-.36.59-.86.59-1.41 0-.55-.23-1.06-.59-1.42zM5.5 7C4.67 7 4 6.33 4 5.5S4.67 4 5.5 4 7 4.67 7 5.5 6.33 7 5.5 7z"/>
                    </svg>
                    <span>Quản lý Thương hiệu</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/attributes"
                   class="${fn:contains(uri, '/admin/attributes') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M3 17v2h6v-2H3zM3 5v2h10V5H3zm10 16v-2h8v-2h-8v-2h-2v6h2zM7 9v2H3v2h4v2h2V9H7zm14 4v-2H11v2h10zm-6-4h2V7h4V5h-4V3h-2v6z"/>
                    </svg>
                    <span>Quản lý Thuộc tính</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/products"
                   class="${fn:contains(uri, '/admin/products') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm-5 14H4v-4h11v4zm0-5H4V9h11v4zm5 5h-4V9h4v9z"/>
                    </svg>
                    <span>Quản lý Sản phẩm</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/variants"
                   class="${fn:contains(uri, '/admin/variants') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M12 2l-5.5 9h11L12 2zm0 3.84L13.93 9h-3.86L12 5.84zM17.5 13c-2.48 0-4.5 2.02-4.5 4.5s2.02 4.5 4.5 4.5 4.5-2.02 4.5-4.5-2.02-4.5-4.5-4.5zm0 7c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5zM3 13.5h8v8H3v-8zm2 2v4h4v-4H5z"/>
                    </svg>
                    <span>Quản lý Biến thể sản phẩm</span>
                </a>
            </li>
        </ul>

        <div class="nav-group-title">Vận hành &amp; Tài khoản</div>
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/admin/inventories"
                   class="${fn:contains(uri, '/admin/inventories') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M20 13H4c-.55 0-1 .45-1 1v6c0 .55.45 1 1 1h16c.55 0 1-.45 1-1v-6c0-.55-.45-1-1-1zm-1 6H5v-4h14v4zM20 3H4c-.55 0-1 .45-1 1v6c0 .55.45 1 1 1h16c.55 0 1-.45 1-1V4c0-.55-.45-1-1-1zm-1 6H5V5h14v4z"/>
                    </svg>
                    <span>Quản lý Kho hàng</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/orders"
                   class="${fn:contains(uri, '/admin/orders') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M19 3H5c-1.11 0-2 .9-2 2v14c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V5h14v14zm-2-7h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
                    </svg>
                    <span>Quản lý Đơn hàng</span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/users"
                   class="${fn:contains(uri, '/admin/users') ? 'active' : ''}">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg>
                    <span>Quản lý Người dùng</span>
                </a>
            </li>
        </ul>

        <div class="nav-divider"></div>
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/logout" class="logout-link">
                    <svg class="nav-icon" viewBox="0 0 24 24">
                    <path d="M17 7l-1.41 1.41L18.17 11H8v2h10.17l-2.58 2.58L17 17l5-5zM4 5h8V3H4c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h8v-2H4V5z"/>
                    </svg>
                    <span>Đăng xuất</span>
                </a>
            </li>
        </ul>
    </nav>
</aside>