<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="container mt-4">

    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <strong>
                <c:choose>
                    <c:when test="${category.isEdit}">✏ Sửa Category</c:when>
                    <c:otherwise>➕ Thêm Category mới</c:otherwise>
                </c:choose>
            </strong>
        </div>

        <div class="card-body">

            <form action="<c:url value='/admin/categories/saveOrUpdate' />" method="POST" class="needs-validation" novalidate>

                <input type="hidden" name="isEdit" value="${category.isEdit}" />

                <div class="mb-3">
                    <label class="form-label">ID:</label>
                    <input type="text" class="form-control" name="id" value="${category.id}"
                           readonly="${category.isEdit}" />
                </div>

                <div class="mb-3">
                    <label class="form-label">Tên Category:</label>
                    <input type="text" class="form-control" name="categoryName"
                           value="${category.categoryName}" placeholder="Nhập tên category" required>
                </div>

                <div class="text-end">
                    <a href="<c:url value='/admin/categories' />" class="btn btn-outline-dark">⬅ Quay về</a>

                    <button type="submit" class="btn btn-success">
                        <c:choose>
                            <c:when test="${category.isEdit}">💾 Cập nhật</c:when>
                            <c:otherwise>📌 Lưu lại</c:otherwise>
                        </c:choose>
                    </button>
                </div>

            </form>

        </div>
    </div>

</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
