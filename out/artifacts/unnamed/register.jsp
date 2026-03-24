<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; }
        .reg-card { max-width: 450px; margin-top: 60px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .btn-primary { background-color: #1a237e; border: none; }
    </style>
</head>
<body>
    <div class="container d-flex justify-content-center">
        <div class="card reg-card p-4 border-0">
            <h3 class="fw-bold mb-3 text-center" style="color: #1a237e;">Register</h3>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger py-2 small"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="RegisterServlet" method="post">
                <div class="mb-3">
                    <label class="form-label small fw-bold">Full Name</label>
                    <input type="text" name="name" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold">Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold">Role</label>
                    <select name="role" class="form-select">
                        <option value="USER">Student / User</option>
                    </select>
                </div>
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary py-2 fw-bold text-uppercase">Register</button>
                </div>
            </form>
            <div class="text-center mt-3 small">
                Already have an account? <a href="login.jsp" style="color: #1a237e;">Login here</a>
            </div>
        </div>
    </div>
</body>
</html>
