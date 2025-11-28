<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="/WEB-INF/views/common/header.jspf" %>

<h3 class="mb-3">Danh sách Category</h3>

<!-- Hiển thị thông báo -->
<c:if test="${not empty message}">
    <div class="alert alert-info" role="alert">
        ${message}
    </div>
</c:if>
<!-- Hết thông báo -->

<div class="mb-3 text-end">
    <a href="<c:url value='/admin/categories/add' />" class="btn btn-success">
        + Thêm Category
    </a>
</div>

<table class="table table-bordered table-hover">
    <thead class="table-dark">
        <tr>
            <th width="15%">ID</th>
            <th width="55%">Tên Category</th>
            <th width="30%">Chức năng</th>
        </tr>
    </thead>

    <tbody>
        <c:forEach items="${categories}" var="category">
            <tr>
                <td>${category.id}</td>
                <td>${category.categoryName}</td>
                <td>
                    <a href="<c:url value='/admin/categories/edit/${category.id}'/>" class="btn btn-warning btn-sm">
                        Sửa
                    </a>

                    <a href="<c:url value='/admin/categories/delete/${category.id}'/>"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Bạn chắc chắn muốn xóa?');">
                        Xóa
                    </a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
