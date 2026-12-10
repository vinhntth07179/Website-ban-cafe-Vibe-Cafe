<%-- 
    Document   : staff-footer
    Created on : Dec 9, 2026, 1:42:11 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<style>
    .staff-footer {
        margin-top: 28px;
        padding: 16px 24px;
        border-top: 1px solid #e6ddd6;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: center;
        gap: 10px;
        font-size: 13px;
        color: #6d5d53;
    }

    .staff-footer strong {
        color: #3e2723;
    }

    .staff-footer-meta {
        font-size: 12px;
        color: #8d6e63;
    }
</style>

<footer class="staff-footer">
    <div>
        &copy; 2026 <strong>Vibe Cafe</strong> &mdash; Khu vực vận hành nhân viên
    </div>
    <div class="staff-footer-meta">
        Java 21 &middot; Jakarta EE &middot; Tomcat 10.1 &middot; SQL Server
    </div>
</footer>