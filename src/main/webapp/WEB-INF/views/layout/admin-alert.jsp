<%-- 
    Document   : admin-alert
    Created on : Dec 15, 2026, 10:53:00 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:if test="${not empty sessionScope.flashError}">
    <div style="padding:11px 16px; border-radius:8px; margin-bottom:16px; font-size:13.5px; font-weight:500; background:#fdecea; color:#b71c1c; border:1px solid #f5c6cb;">
        <c:out value="${sessionScope.flashError}" />
    </div>
    <c:remove var="flashError" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.flashSuccess}">
    <div style="padding:11px 16px; border-radius:8px; margin-bottom:16px; font-size:13.5px; font-weight:500; background:#e8f5e9; color:#1b5e20; border:1px solid #c8e6c9;">
        <c:out value="${sessionScope.flashSuccess}" />
    </div>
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
        font-size: 16px;
        line-height: 1;
        cursor: pointer;
        color: inherit;
        opacity: 0.75;
        padding: 0 4px;
    }
    .vc-admin-alert-close:hover {
        opacity: 1;
    }
</style>

<c:choose>
    <c:when test="${not empty flashError}">
        <div class="vc-admin-alert vc-admin-alert-error" role="alert">
            <span>
                <c:choose>
                    <c:when test="${flashError == 'delete_failed'}">Không thể xóa bản ghi do đang có dữ liệu liên quan.</c:when>
                    <c:when test="${flashError == 'save_failed'}">Lưu dữ liệu thất bại. Vui lòng kiểm tra lại thông tin.</c:when>
                    <c:when test="${flashError == 'not_found'}">Không tìm thấy bản ghi yêu cầu.</c:when>
                    <c:when test="${flashError == 'invalid_input'}">Dữ liệu nhập chưa hợp lệ hoặc còn thiếu thông tin bắt buộc.</c:when>
                    <c:when test="${flashError == 'cannot_delete_self'}">Không thể xóa tài khoản đang đăng nhập.</c:when>
                    <c:when test="${flashError == 'invalid_pw'}">Mật khẩu mới phải có ít nhất 6 ký tự.</c:when>
                    <c:otherwise><c:out value="${flashError}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-admin-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
    <c:when test="${not empty flashSuccess}">
        <div class="vc-admin-alert vc-admin-alert-success" role="status">
            <span>
                <c:choose>
                    <c:when test="${flashSuccess == 'created'}">Thêm mới thành công.</c:when>
                    <c:when test="${flashSuccess == 'updated'}">Cập nhật thành công.</c:when>
                    <c:when test="${flashSuccess == 'deleted'}">Xóa bản ghi thành công.</c:when>
                    <c:when test="${flashSuccess == 'status_toggled'}">Đã cập nhật trạng thái thành công.</c:when>
                    <c:when test="${flashSuccess == 'pw_updated'}">Đổi mật khẩu thành công.</c:when>
                    <c:when test="${flashSuccess == 'order_updated'}">Đã cập nhật trạng thái đơn hàng.</c:when>
                    <c:otherwise><c:out value="${flashSuccess}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-admin-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
</c:choose>