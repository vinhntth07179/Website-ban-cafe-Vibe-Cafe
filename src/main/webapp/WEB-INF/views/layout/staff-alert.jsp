<%-- 
    Document   : staff-alert
    Created on : Dec 15, 2026, 11:12:02 PM
    Author     : Admin
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="resolvedStaffError" value="${not empty sessionScope.flashError ? sessionScope.flashError : (not empty requestScope.flashError ? requestScope.flashError : (not empty sessionScope.staffFlashError ? sessionScope.staffFlashError : requestScope.staffFlashError))}" />
<c:set var="resolvedStaffSuccess" value="${not empty sessionScope.flashSuccess ? sessionScope.flashSuccess : (not empty requestScope.flashSuccess ? requestScope.flashSuccess : (not empty sessionScope.staffFlashSuccess ? sessionScope.staffFlashSuccess : requestScope.staffFlashSuccess))}" />

<c:if test="${not empty sessionScope.flashError}">
    <c:remove var="flashError" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.flashSuccess}">
    <c:remove var="flashSuccess" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.staffFlashError}">
    <c:remove var="staffFlashError" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.staffFlashSuccess}">
    <c:remove var="staffFlashSuccess" scope="session" />
</c:if>

<style>
    .vc-staff-alert {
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
    .vc-staff-alert-success {
        background-color: #e8f5e9;
        color: #1b5e20;
        border-color: #c8e6c9;
    }
    .vc-staff-alert-error {
        background-color: #fdecea;
        color: #b71c1c;
        border-color: #f5c6cb;
    }
    .vc-staff-alert-warning {
        background-color: #fff8e1;
        color: #8d5500;
        border-color: #ffe082;
    }
    .vc-staff-alert-close {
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
    .vc-staff-alert-close:hover {
        opacity: 1;
    }
</style>

<c:choose>
    <c:when test="${not empty resolvedStaffError}">
        <div class="vc-staff-alert vc-staff-alert-error" role="alert">
            <span>
                <c:choose>
                    <c:when test="${resolvedStaffError == 'order_not_found'}">Không tìm thấy đơn hàng yêu cầu.</c:when>
                    <c:when test="${resolvedStaffError == 'order_update_failed'}">Cập nhật trạng thái đơn hàng thất bại. Vui lòng thử lại.</c:when>
                    <c:when test="${resolvedStaffError == 'invalid_order_status'}">Trạng thái đơn hàng hoặc thanh toán không hợp lệ.</c:when>
                    <c:when test="${resolvedStaffError == 'user_not_found'}">Không tìm thấy tài khoản người dùng.</c:when>
                    <c:when test="${resolvedStaffError == 'user_create_failed'}">Không thể tạo tài khoản (email có thể đã tồn tại hoặc dữ liệu chưa hợp lệ).</c:when>
                    <c:when test="${resolvedStaffError == 'user_update_failed'}">Cập nhật thông tin tài khoản thất bại.</c:when>
                    <c:when test="${resolvedStaffError == 'invalid_pw'}">Mật khẩu mới phải có ít nhất 6 ký tự.</c:when>
                    <c:when test="${resolvedStaffError == 'pw_update_failed'}">Đổi mật khẩu thất bại. Vui lòng thử lại.</c:when>
                    <c:when test="${resolvedStaffError == 'status_toggle_failed'}">Không thể thay đổi trạng thái tài khoản.</c:when>
                    <c:when test="${resolvedStaffError == 'cannot_modify_staff_or_admin'}">Nhân viên không có quyền thao tác trên tài khoản ADMIN hoặc STAFF khác.</c:when>
                    <c:when test="${resolvedStaffError == 'delete_forbidden'}">Bạn không có quyền xóa tài khoản này.</c:when>
                    <c:otherwise><c:out value="${resolvedStaffError}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-staff-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
    <c:when test="${not empty resolvedStaffSuccess}">
        <div class="vc-staff-alert vc-staff-alert-success" role="status">
            <span>
                <c:choose>
                    <c:when test="${resolvedStaffSuccess == 'order_updated'}">Đã cập nhật trạng thái đơn hàng thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'invoice_ready'}">Đã tải dữ liệu hóa đơn sẵn sàng để in.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'user_created'}">Đã tạo tài khoản khách hàng mới thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'user_updated'}">Đã cập nhật thông tin tài khoản thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'pw_updated'}">Đã cập nhật mật khẩu tài khoản thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'user_locked'}">Đã khóa tài khoản thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'user_unlocked'}">Đã mở khóa tài khoản thành công.</c:when>
                    <c:when test="${resolvedStaffSuccess == 'user_deleted'}">Đã xóa tài khoản thành công.</c:when>
                    <c:otherwise><c:out value="${resolvedStaffSuccess}"/></c:otherwise>
                </c:choose>
            </span>
            <button type="button" class="vc-staff-alert-close" onclick="this.parentElement.style.display = 'none'" aria-label="Đóng">&times;</button>
        </div>
    </c:when>
</c:choose>