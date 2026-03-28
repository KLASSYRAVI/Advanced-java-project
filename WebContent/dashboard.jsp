<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HSTA – Welcome</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card text-center" style="max-width:400px;">
        <div class="auth-logo"><i class="fa-solid fa-circle-check" style="color:#69f0ae;"></i></div>
        <h2 style="color:var(--text);font-weight:800;">Login Successful!</h2>
        <p style="color:var(--text-muted);margin:0.5rem 0 1.5rem;">
            Welcome back, <strong style="color:var(--accent);">${userName}</strong>!<br>
            You have been logged into the HSTA system.
        </p>
        <a href="${pageContext.request.contextPath}/TicketServlet?action=list" class="btn-hsta-primary w-100 justify-content-center">
            <i class="fa-solid fa-arrow-right"></i> Go to Dashboard
        </a>
        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/login.jsp" class="btn-hsta-outline w-100 justify-content-center" style="margin-top:8px;">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
