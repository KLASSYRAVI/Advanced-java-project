<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card" style="max-width:480px;">
        <div class="auth-logo"><i class="fa-solid fa-user-plus"></i></div>
        <h1 class="auth-title">Create Account</h1>
        <p class="auth-subtitle">Join the HSTA Support Portal today</p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert-hsta alert-hsta-danger mb-3">
                <i class="fa-solid fa-circle-exclamation"></i>
                <span><%= request.getAttribute("error") %></span>
            </div>
        <% } %>

        <form action="RegisterServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="John Doe" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="you@hsta.com" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Min. 6 characters" required>
            </div>
            <div class="mb-4">
                <label class="form-label">Account Role</label>
                <select name="role" class="form-select">
                    <option value="USER">Student / End User</option>
                </select>
                <div style="font-size:0.75rem; color:var(--text-muted); margin-top:5px;">
                    Agent/Admin accounts are provisioned by your administrator.
                </div>
            </div>
            <button type="submit" class="btn-hsta-primary w-100 justify-content-center">
                <i class="fa-solid fa-check"></i> Register Now
            </button>
        </form>

        <hr class="divider">
        <p class="text-center mb-0" style="color:var(--text-muted); font-size:0.85rem;">
            Already have an account?
            <a href="login.jsp" style="color:var(--accent); font-weight:600; text-decoration:none;">Sign in here</a>
        </p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
