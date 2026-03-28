<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo"><i class="fa-solid fa-headset"></i></div>
        <h1 class="auth-title">Welcome Back</h1>
        <p class="auth-subtitle">Sign in to the HSTA Support Portal</p>

        <c:if test="${not empty error}">
            <div class="alert-hsta alert-hsta-danger mb-3">
                <i class="fa-solid fa-circle-exclamation"></i>
                <span>${error}</span>
            </div>
        </c:if>
        <c:if test="${not empty param.msg}">
            <div class="alert-hsta alert-hsta-success mb-3">
                <i class="fa-solid fa-circle-check"></i>
                <span>${param.msg}</span>
            </div>
        </c:if>

        <form action="LoginServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control"
                       placeholder="you@hsta.com" required autocomplete="email">
            </div>
            <div class="mb-4">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="••••••••" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn-hsta-primary w-100 justify-content-center">
                <i class="fa-solid fa-right-to-bracket"></i> Sign In
            </button>
        </form>

        <hr class="divider">
        <p class="text-center mb-0" style="color: var(--text-muted); font-size:0.85rem;">
            New here?
            <a href="register.jsp" style="color: var(--accent); font-weight:600; text-decoration:none;">
                Create an account
            </a>
        </p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
