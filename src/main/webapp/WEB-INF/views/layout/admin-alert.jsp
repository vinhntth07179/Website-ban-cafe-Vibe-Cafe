<%-- 
    Document   : admin-alert
    Created on : Dec 15, 2026, 10:53:00 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="resolvedError" value="${not empty sessionScope.flashError ? sessionScope.flashError : requestScope.flashError}" />
<c:set var="resolvedSuccess" value="${not empty sessionScope.flashSuccess ? sessionScope.flashSuccess : requestScope.flashSuccess}" />

<c:if test="${not empty sessionScope.flashError}">
    <c:remove var="flashError" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.flashSuccess}">
    <c:remove var="flashSuccess" scope="session" />
</c:if>

<style>
    .vc-admin-alert {
        padding: 11px 16px;
        border-radius: 8px;
        margin-bottom: 16px;
        font-size: 13.5px;
        font-weight: 500;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        border: 1px solid transparent;
    }
    .vc-admin-alert-success {
        background-color: #e8f5e9;
        color: #1b5e20;
        border-color: #c8e6c9;
    }
    .vc-admin-alert-error {
        background-color: #fdecea;
        color: #b71c1c;
        border-color: #f5c6cb;
    }
    .vc-admin-alert-warning {
        background-color: #fff8e1;
        color: #8d5500;
        border-color: #ffe082;
    }
    .vc-admin-alert-close {
        background: transparent;
        border: none;
        font-size: 18px;
        line-height: 1;
        cursor: pointer;
        color: inherit;
        opacity: 0.75;
        padding: 0 6px;
        flex-shrink: 0;
    }
    .vc-admin-alert-close:hover {
        opacity: 1;
    }
</style>

<c:choose>
    <c:when test="${not empty resolvedError}">
        <div class="vc-admin-alert vc-admin-alert-error" role="alert">
            <span>
                <c:choose>
                    <c:when test="${resolvedError == 'delete_failed'}">Không thể xóa bản ghi do đang có dữ liệu liên quan.</c:when>
                    <c:when test="${resolvedError == 'save_failed'}">Lưu dữ liệu thất bại. Vui lòng kiểm tra lại thông tin.</c:when>
                    <c:when test="${resolvedError == 'not_found'}">Không tìm thấy bản ghi yêu cầu.</c:when>
                    <c:when test="${resolvedError == 'invalid_input'}">Dữ liệu nhập chưa hợp lệ hoặc còn thiếu thông tin bắt buộc.</c:when>
                    <c:when test="${resolvedError == 'cannot_delete_self'}">Không thể xóa tài khoản đang đăng nhập.</c:when>
                    <c:when test="${resolvedError == 'invalid_pw'}">Mật khẩu mới phải có ít nhất 6 ký tự.</c:when>
                    <c:otherwise><c:out value="${resolvedError}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-admin-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
    <c:when test="${not empty resolvedSuccess}">
        <div class="vc-admin-alert vc-admin-alert-success" role="status">
            <span>
                <c:choose>
                    <c:when test="${resolvedSuccess == 'created'}">Thêm mới thành công.</c:when>
                    <c:when test="${resolvedSuccess == 'updated'}">Cập nhật thành công.</c:when>
                    <c:when test="${resolvedSuccess == 'deleted'}">Xóa bản ghi thành công.</c:when>
                    <c:when test="${resolvedSuccess == 'status_toggled'}">Đã cập nhật trạng thái thành công.</c:when>
                    <c:when test="${resolvedSuccess == 'pw_updated'}">Đổi mật khẩu thành công.</c:when>
                    <c:when test="${resolvedSuccess == 'order_updated'}">Đã cập nhật trạng thái đơn hàng.</c:when>
                    <c:otherwise><c:out value="${resolvedSuccess}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-admin-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
</c:choose>