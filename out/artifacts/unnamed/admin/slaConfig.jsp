<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.hsta.model.SLAPolicyBean"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SLA Configuration - HSTA Admin</title>
    <!-- Bootstrap CSS for premium look -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar-custom { background-color: #1a237e; }
        .card { border-radius: 15px; border: none; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
        .table thead { background-color: #f8f9fa; }
        .btn-primary { background-color: #3f51b5; border: none; }
        .btn-primary:hover { background-color: #303f9f; }
        .sidebar { height: 100vh; background: white; border-right: 1px solid #dee2e6; }
        .nav-link { color: #555; padding: 12px 20px; border-radius: 8px; margin: 4px 10px; }
        .nav-link.active { background-color: rgba(63, 81, 181, 0.1); color: #3f51b5; font-weight: 600; }
        .nav-link:hover { background-color: #f8f9fa; }
    </style>
</head>
<body>

    <!-- Simple Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom py-3">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold" href="#"><i class="fas fa-shield-alt me-2"></i>HSTA ADMIN</a>
            <div class="ms-auto">
                <span class="text-white me-3">Welcome, <%= session.getAttribute("userName") %></span>
                <a href="LoginServlet?action=logout" class="btn btn-outline-light btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar (Desktop only for now) -->
            <div class="col-md-2 d-none d-md-block sidebar py-4 ps-0">
                <nav class="nav flex-column">
                    <a class="nav-link" href="AdminServlet?action=list"><i class="fas fa-tachometer-alt me-2"></i> Dashboard</a>
                    <a class="nav-link" href="AdminServlet?action=listUsers"><i class="fas fa-users me-2"></i> Manage Agents</a>
                    <a class="nav-link active" href="AdminServlet?action=slaConfig"><i class="fas fa-clock me-2"></i> SLA Config</a>
                    <a class="nav-link" href="AdminServlet?action=reports"><i class="fas fa-chart-line me-2"></i> Reports</a>
                </nav>
            </div>

            <!-- Main Content -->
            <div class="col-md-10 p-4 p-md-5">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2 class="fw-bold text-dark">SLA Configuration</h2>
                    <nav aria-label="breadcrumb">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="AdminServlet?action=list">Admin</a></li>
                            <li class="breadcrumb-item active">SLA Config</li>
                        </ol>
                    </nav>
                </div>

                <% if (request.getParameter("msg") != null) { %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fas fa-check-circle me-2"></i> <%= request.getParameter("msg") %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <% } %>

                <div class="card p-4">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead>
                                <tr>
                                    <th>Priority Level</th>
                                    <th>Response Time (Hours)</th>
                                    <th>Resolution Time (Hours)</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                    List<SLAPolicyBean> policies = (List<SLAPolicyBean>) request.getAttribute("policies");
                                    if (policies != null && !policies.isEmpty()) {
                                        for (SLAPolicyBean p : policies) {
                                %>
                                <tr>
                                    <td>
                                        <span class="badge rounded-pill 
                                            <%= p.getPriority().equals("CRITICAL") ? "bg-danger" : 
                                               p.getPriority().equals("HIGH") ? "bg-warning text-dark" : 
                                               p.getPriority().equals("MEDIUM") ? "bg-info text-dark" : "bg-success" %>">
                                            <%= p.getPriority() %>
                                        </span>
                                    </td>
                                    <td>
                                        <form action="AdminServlet" method="POST" class="d-flex align-items-center">
                                            <input type="hidden" name="action" value="updateSLA">
                                            <input type="hidden" name="priority" value="<%= p.getPriority() %>">
                                            <input type="number" name="responseTime" value="<%= p.getResponseTimeHours() %>" class="form-control form-control-sm me-2" style="width: 80px;" required>
                                    </td>
                                    <td>
                                            <input type="number" name="resolutionTime" value="<%= p.getResolutionTimeHours() %>" class="form-control form-control-sm me-2" style="width: 80px;" required>
                                    </td>
                                    <td>
                                            <button type="submit" class="btn btn-sm btn-primary">Update</button>
                                        </form>
                                    </td>
                                </tr>
                                <% 
                                        }
                                    } else { 
                                %>
                                <tr>
                                    <td colspan="4" class="text-center py-4 text-muted">No SLA policies found in database.</td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="mt-4 p-3 bg-white rounded shadow-sm border-start border-primary border-4">
                    <h5 class="fw-bold mb-2"><i class="fas fa-info-circle me-2 text-primary"></i>What is SLA?</h5>
                    <p class="text-muted small mb-0">
                        Service Level Agreements (SLA) define the expected response and resolution times for tickets. 
                        Response time is the deadline to acknowledge the ticket, while Resolution time is the deadline to solve it.
                    </p>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
