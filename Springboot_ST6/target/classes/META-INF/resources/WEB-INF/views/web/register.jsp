<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng ký tài khoản</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow">
                <div class="card-header bg-success text-white text-center">
                    <h5>Đăng ký tài khoản</h5>
                </div>

                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/register" method="post">
                        <div class="mb-3">
                            <label>Username</label>
                            <input name="username" class="form-control" required />
                        </div>
                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password" class="form-control" required />
                        </div>
                        <div class="mb-3">
                            <label>Họ tên</label>
                            <input name="fullname" class="form-control" required />
                        </div>
                        <div class="mb-3">
                            <label>Email</label>
                            <input name="email" type="email" class="form-control" required />
                        </div>

                        <span class="text-danger">${message}</span><br>

                        <button class="btn btn-success w-100">Đăng ký</button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="${pageContext.request.contextPath}/login">Quay lại đăng nhập</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
