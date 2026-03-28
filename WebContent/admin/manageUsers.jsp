<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Agents – HSTA Admin</title>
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
                <span>${sessionScope.userName}</span>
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
            <a class="nav-link active" href="${pageContext.request.contextPath}/AdminServlet?action=listUsers">
                <i class="fa-solid fa-users"></i> Manage Agents
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=slaConfig">
                <i class="fa-solid fa-stopwatch"></i> SLA Config
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=reports">
                <i class="fa-solid fa-chart-line"></i> Reports
            </a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 p-4 p-md-5">

            <!-- Page Header -->
            <div class="page-header animate-in">
                <div>
                    <h2><i class="fa-solid fa-users" style="color:var(--accent);margin-right:8px;"></i>Manage Agents</h2>
                    <p style="color:var(--text-muted);font-size:0.83rem;margin:0;">Add, view and manage support agents</p>
                </div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/AdminServlet?action=list">Admin</a></li>
                        <li class="breadcrumb-item active">Manage Agents</li>
                    </ol>
                </nav>
            </div>

            <!-- Alerts -->
            <c:if test="${not empty param.msg}">
                <div class="alert-hsta alert-hsta-success mb-4 animate-in">
                    <i class="fa-solid fa-circle-check"></i><span>${param.msg}</span>
                </div>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="alert-hsta alert-hsta-danger mb-4 animate-in">
                    <i class="fa-solid fa-circle-exclamation"></i><span>${param.error}</span>
                </div>
            </c:if>

            <div class="row g-4">

                <!-- ===== ADD AGENT FORM ===== -->
                <div class="col-md-4">
                    <div class="hsta-card animate-in h-100">
                        <div class="hsta-card-header">
                            <h5><i class="fa-solid fa-user-plus"></i> Add New Agent</h5>
                        </div>
                        <div class="hsta-card-body">
                            <form action="${pageContext.request.contextPath}/AdminServlet" method="post">
                                <input type="hidden" name="action" value="addAgent">
                                <div class="mb-3">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" name="name" class="form-control"
                                           placeholder="e.g. Rahul Kumar" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" name="email" class="form-control"
                                           placeholder="agent@hsta.com" required>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label">Password</label>
                                    <input type="password" name="password" class="form-control"
                                           placeholder="Min. 6 characters" required minlength="6">
                                </div>
                                <div class="alert-hsta alert-hsta-info mb-4" style="font-size:0.78rem;">
                                    <i class="fa-solid fa-circle-info"></i>
                                    <span>The new account will have <strong>AGENT</strong> role and can be used to login immediately.</span>
                                </div>
                                <button type="submit" class="btn-hsta-primary w-100 justify-content-center">
                                    <i class="fa-solid fa-user-plus"></i> Create Agent Account
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- ===== AGENTS TABLE ===== -->
                <div class="col-md-8">
                    <div class="hsta-card animate-in">
                        <div class="hsta-card-header">
                            <h5><i class="fa-solid fa-id-badge"></i> Agent Roster</h5>
                            <span style="color:var(--text-muted);font-size:0.8rem;">
                                ${not empty users ? users.size() : 0} agent(s)
                            </span>
                        </div>
                        <div class="table-responsive">
                            <table class="hsta-table">
                                <thead>
                                    <tr>
                                        <th style="width:50px;">ID</th>
                                        <th>Agent</th>
                                        <th>Email</th>
                                        <th>Joined</th>
                                        <th class="text-end" style="padding-right:1.4rem;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="u" items="${users}">
                                        <tr>
                                            <td style="color:var(--text-muted);font-weight:700;">#${u.userId}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width:34px;height:34px;border-radius:50%;
                                                                background:linear-gradient(135deg,var(--primary),var(--primary-light));
                                                                display:flex;align-items:center;justify-content:center;
                                                                font-size:0.82rem;font-weight:700;color:#fff;flex-shrink:0;">
                                                        ${fn:substring(u.name,0,1)}
                                                    </div>
                                                    <div>
                                                        <div style="font-weight:600;">${u.name}</div>
                                                        <div><span class="badge-hsta badge-assigned" style="font-size:0.65rem;">AGENT</span></div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="color:var(--text-muted);font-size:0.84rem;">${u.email}</td>
                                            <td style="color:var(--text-muted);font-size:0.83rem;">
                                                <fmt:formatDate value="${u.createdAt}" pattern="dd MMM yyyy"/>
                                            </td>
                                            <td class="text-end" style="padding-right:1.4rem;">
                                                <a href="${pageContext.request.contextPath}/TicketServlet?action=list"
                                                   class="btn-hsta-outline" style="padding:0.3rem 0.8rem;font-size:0.78rem;">
                                                    <i class="fa-solid fa-ticket"></i> Tickets
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty users}">
                                        <tr><td colspan="5">
                                            <div class="empty-state" style="padding:2rem;">
                                                <i class="fa-solid fa-users-slash"></i>
                                                <div style="font-weight:600;">No agents yet</div>
                                                <div style="font-size:0.82rem;">Use the form on the left to add your first agent.</div>
                                            </div>
                                        </td></tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </div><!-- /row -->
        </div><!-- /main -->
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
