<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.hsta.model.SLAPolicyBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SLA Configuration – HSTA Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<!-- NAVBAR -->
<nav class="hsta-navbar navbar navbar-expand-lg">
    <div class="container-fluid px-3">
        <a class="navbar-brand" href="#">
            <span class="brand-icon"><i class="fa-solid fa-shield-halved"></i></span>
            HSTA&nbsp;<span style="font-weight:300;opacity:.65;">Admin</span>
        </a>
        <div class="d-flex align-items-center gap-2 ms-auto">
            <div class="user-chip">
                <i class="fa-solid fa-circle-user"></i>
                <span><%= session.getAttribute("userName") %></span>
                <span style="opacity:.5;">&#xB7;</span>
                <span style="color:var(--accent);font-weight:700;">ADMIN</span>
            </div>
            <a href="${pageContext.request.contextPath}/LoginServlet?action=logout" class="btn-logout">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid">
    <div class="row g-0">
        <!-- SIDEBAR -->
        <div class="col-md-2 hsta-sidebar d-none d-md-flex flex-column">
            <div class="sidebar-label">Main Menu</div>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=list">
                <i class="fa-solid fa-gauge"></i> Dashboard
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=listUsers">
                <i class="fa-solid fa-users"></i> Manage Agents
            </a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/AdminServlet?action=slaConfig">
                <i class="fa-solid fa-stopwatch"></i> SLA Config
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=reports">
                <i class="fa-solid fa-chart-line"></i> Reports
            </a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 p-4 p-md-5">
            <div class="page-header animate-in">
                <div>
                    <h2><i class="fa-solid fa-stopwatch" style="color:var(--accent);margin-right:8px;"></i>SLA Configuration</h2>
                    <p style="color:var(--text-muted);font-size:0.83rem;margin:0;">Set response &amp; resolution time limits per priority level</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/AdminServlet?action=list">Admin</a></li>
                        <li class="breadcrumb-item active">SLA Config</li>
                    </ol>
                </nav>
            </div>

            <% if (request.getParameter("msg") != null) { %>
                <div class="alert-hsta alert-hsta-success mb-4 animate-in">
                    <i class="fa-solid fa-circle-check"></i>
                    <span><%= request.getParameter("msg") %></span>
                </div>
            <% } %>

            <div class="hsta-card animate-in">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-table-list"></i> Priority SLA Rules</h5>
                </div>
                <div class="table-responsive">
                    <table class="hsta-table">
                        <thead>
                            <tr>
                                <th style="width:160px;">Priority</th>
                                <th>Response Time (hrs)</th>
                                <th>Resolution Time (hrs)</th>
                                <th class="text-end" style="padding-right:1.4rem;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<SLAPolicyBean> policies = (List<SLAPolicyBean>) request.getAttribute("policies");
                                if (policies != null && !policies.isEmpty()) {
                                    for (SLAPolicyBean p : policies) {
                                        String prio = p.getPriority();
                                        String badgeCls = prio.equals("CRITICAL") ? "badge-critical"
                                                        : prio.equals("HIGH")     ? "badge-high"
                                                        : prio.equals("MEDIUM")   ? "badge-medium" : "badge-low";
                            %>
                            <tr>
                                <td>
                                    <span class="badge-hsta <%= badgeCls %>">
                                        <i class="fa-solid fa-circle" style="font-size:.45em;"></i>
                                        <%= prio %>
                                    </span>
                                </td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/AdminServlet" method="POST" class="d-flex align-items-center gap-2">
                                        <input type="hidden" name="action" value="updateSLA">
                                        <input type="hidden" name="priority" value="<%= prio %>">
                                        <input type="number" name="responseTime" value="<%= p.getResponseTimeHours() %>"
                                               class="form-control" style="max-width:100px;" required min="1">
                                </td>
                                <td>
                                        <input type="number" name="resolutionTime" value="<%= p.getResolutionTimeHours() %>"
                                               class="form-control" style="max-width:100px;" required min="1">
                                </td>
                                <td class="text-end" style="padding-right:1.4rem;">
                                        <button type="submit" class="btn-hsta-primary" style="padding:0.4rem 1rem;font-size:0.8rem;">
                                            <i class="fa-solid fa-floppy-disk"></i> Save
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <% } } else { %>
                            <tr>
                                <td colspan="4">
                                    <div class="empty-state" style="padding:2rem;">
                                        <i class="fa-solid fa-database"></i>
                                        <div style="font-weight:600;">No SLA policies found</div>
                                        <div style="font-size:0.82rem;">Seed your database with the SQL script to see policies here.</div>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="sla-info-box mt-4 animate-in">
                <h5><i class="fa-solid fa-circle-info"></i> What is SLA?</h5>
                <p>SLA defines the expected <strong>response</strong> and <strong>resolution</strong> deadlines per priority.
                   Response Time = time to acknowledge; Resolution Time = time to fully resolve (both in hours from creation).</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
