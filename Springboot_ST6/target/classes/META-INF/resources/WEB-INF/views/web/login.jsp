<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="container mt-5" style="max-width: 450px;">

    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white text-center">
            <h4>🔐 Đăng nhập hệ thống</h4>
        </div>

        <div class="card-body">

            <c:if test="${not empty message}">
                <div class="alert alert-danger">${message}</div>
            </c:if>

            <form method="post" action="<c:url value='/login' />">
                <div class="mb-3">
                    <label class="form-label">Tên đăng nhập:</label>
                    <input type="text" class="form-control" name="username"
                           required placeholder="Nhập username">
                </div>

                <div class="mb-3">
                    <label class="form-label">Mật khẩu:</label>
                    <input type="password" class="form-control" name="password"
                           required placeholder="Nhập password">
                </div>

                <div class="d-grid">
                    <button class="btn btn-success" type="submit">Đăng nhập</button>
                </div>
            </form>
        </div>

        <div class="card-footer text-center">
            <a href="<c:url value='/register'/>">Tạo tài khoản mới</a>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
