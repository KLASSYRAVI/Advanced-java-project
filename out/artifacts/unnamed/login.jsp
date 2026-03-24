<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; }
        .login-card { max-width: 400px; margin-top: 100px; border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .btn-primary { background-color: #1a237e; border: none; }
        .btn-primary:hover { background-color: #0d124a; }
    </style>
</head>
<body>
    <div class="container d-flex justify-content-center">
        <div class="card login-card p-4">
            <div class="text-center mb-4">
                <h3 class="fw-bold" style="color: #1a237e;">HSTA Login</h3>
                <p class="text-muted">Welcome back! Please login.</p>
            </div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger py-2 small">${error}</div>
            </c:if>
            <c:if test="${not empty param.msg}">
                <div class="alert alert-success py-2 small">${param.msg}</div>
            </c:if>

            <form action="LoginServlet" method="post">
                <div class="mb-3">
                    <label class="form-label small fw-bold text-secondary">Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="user@hsta.com" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold text-secondary">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="********" required>
                </div>
                <div class="d-grid gap-2 mt-4">
                    <button type="submit" class="btn btn-primary py-2 text-uppercase fw-bold">Sign In</button>
                </div>
            </form>
            <div class="text-center mt-3 small">
                <span>New here? <a href="register.jsp" style="color: #1a237e;">Create an account</a></span>
            </div>
        </div>
    </div>
</body>
</html>
