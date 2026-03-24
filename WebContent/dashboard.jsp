<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card p-5 text-center shadow-sm">
            <h1 class="text-success">Login Successful!</h1>
            <p class="lead">Welcome, <strong>${userName}</strong>. You have successfully logged into the HSTA system.</p>
            <hr>
            <a href="login.jsp" class="btn btn-primary">Logout</a>
        </div>
    </div>
</body>
</html>
