<%@ page isErrorPage="true" language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light text-center">
    <div class="container mt-5">
        <h1 class="display-1 fw-bold text-danger">Oops!</h1>
        <h3 class="mb-4">Something went wrong.</h3>
        <p class="text-muted mb-5">We couldn't process your request. Please try again or go back to home.</p>
        <a href="TicketServlet?action=list" class="btn btn-primary px-4 py-2" style="background-color: #1a237e;">Back to Dashboard</a>
    </div>
</body>
</html>
