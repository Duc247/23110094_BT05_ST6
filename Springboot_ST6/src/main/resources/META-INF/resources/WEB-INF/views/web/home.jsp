<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="container mt-4">
    <div class="text-center">
        <h2>🎉 Chào mừng bạn đến Website!</h2>
        <p>Đây là trang Home dành cho tất cả người dùng.</p>

        <c:if test="${not empty message}">
            <div class="alert alert-info">${message}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty sessionScope.username}">
                <a href="<c:url value='/logout'/>" class="btn btn-danger">Đăng xuất</a>
            </c:when>
            <c:otherwise>
                <a href="<c:url value='/login'/>" class="btn btn-primary">Đăng nhập</a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
