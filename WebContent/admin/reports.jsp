<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>System Reports – HSTA Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .report-section-title {
            color: var(--text-muted);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 1rem;
            display: block;
        }
        .progress-compact {
            height: 6px;
            background-color: var(--border);
            border-radius: 3px;
            overflow: hidden;
            margin-top: 5px;
        }
        .progress-compact-bar {
            height: 100%;
            background-color: var(--accent);
        }
    </style>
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
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=listUsers">
                <i class="fa-solid fa-users"></i> Manage Agents
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=slaConfig">
                <i class="fa-solid fa-stopwatch"></i> SLA Config
            </a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/AdminServlet?action=reports">
                <i class="fa-solid fa-chart-line"></i> Reports
            </a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 p-4 p-md-5">
            <div class="page-header animate-in">
                <div>
                    <h2><i class="fa-solid fa-chart-pie" style="color:var(--accent);margin-right:8px;"></i>System Reports</h2>
                    <p style="color:var(--text-muted);font-size:0.83rem;margin:0;">Overview of ticket lifecycles and support performance</p>
                </div>
            </div>

            <!-- Lifecycle Statistics -->
            <span class="report-section-title animate-in">Ticket Lifecycle</span>
            <div class="row g-3 mb-4 animate-in">
                <div class="col-sm-6 col-md-4 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon stat-icon-blue"><i class="fa-solid fa-ticket"></i></div>
                        <div>
                            <div class="stat-value">${totalTickets}</div>
                            <div class="stat-label">Total Volume</div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon stat-icon-cyan"><i class="fa-solid fa-envelope-open-text"></i></div>
                        <div>
                            <div class="stat-value">${openTickets + inProgressTickets}</div>
                            <div class="stat-label">Active Support</div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon stat-icon-green"><i class="fa-solid fa-circle-check"></i></div>
                        <div>
                            <div class="stat-value">${resolvedTickets}</div>
                            <div class="stat-label">Resolved (Pending Close)</div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-4 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon stat-icon-orange"><i class="fa-solid fa-box-archive"></i></div>
                        <div>
                            <div class="stat-value">${closedTickets}</div>
                            <div class="stat-label">Verified &amp; Closed</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Health & Performance Statistics -->
            <span class="report-section-title animate-in">Health &amp; Performance</span>
            <div class="row g-3 mb-5 animate-in">
                <div class="col-md-6 col-xl-4">
                    <div class="hsta-card h-100">
                        <div class="hsta-card-header">
                            <h5><i class="fa-solid fa-clock-rotate-left"></i> Response Efficiency</h5>
                        </div>
                        <div class="hsta-card-body d-flex flex-column justify-content-center">
                            <div class="text-center">
                                <h1 style="font-weight:800;font-size:3rem;color:var(--accent);">${avgResolutionHrs}h</h1>
                                <p style="color:var(--text-muted);font-size:0.85rem;">Average Resolution Time</p>
                            </div>
                            <hr class="divider">
                            <div style="font-size:0.82rem;color:var(--text-muted);">
                                Calculated from <strong>${resolvedCount}</strong> completed tickets.
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="hsta-card h-100">
                        <div class="hsta-card-header">
                            <h5><i class="fa-solid fa-triangle-exclamation"></i> Risks &amp; Criticals</h5>
                        </div>
                        <div class="hsta-card-body">
                            <div class="mb-4">
                                <div class="d-flex justify-content-between mb-1">
                                    <span style="font-size:0.85rem;color:var(--text);">Critical Priority</span>
                                    <span style="font-weight:700;">${criticalTickets}</span>
                                </div>
                                <c:set var="criticalPct" value="${totalTickets > 0 ? (criticalTickets * 100 / totalTickets) : 0}" />
                                <div class="progress-compact">
                                    <div class="progress-compact-bar" style="width: ${criticalPct}%; background-color:#ff6b8a;"></div>
                                </div>
                            </div>
                            <div>
                                <div class="d-flex justify-content-between mb-1">
                                    <span style="font-size:0.85rem;color:var(--text);">SLA Breached</span>
                                    <span style="font-weight:700;color:#ff6b8a;">${slaBreached}</span>
                                </div>
                                <c:set var="slaPct" value="${totalTickets > 0 ? (slaBreached * 100 / totalTickets) : 0}" />
                                <div class="progress-compact">
                                    <div class="progress-compact-bar" style="width: ${slaPct}%; background-color:#ff6b8a;"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xl-4">
                    <div class="hsta-card h-100">
                        <div class="hsta-card-header">
                            <h5><i class="fa-solid fa-user-gear"></i> Support Load</h5>
                        </div>
                        <div class="hsta-card-body">
                            <div style="font-size:0.85rem;color:var(--text-muted);margin-bottom:1rem;">
                                Active tickets across <strong>${agentList.size()}</strong> agents.
                            </div>
                            <c:forEach var="a" items="${agentList}">
                                <div class="d-flex align-items-center mb-3">
                                    <div style="width:28px;height:28px;border-radius:50%;background:var(--border);display:flex;align-items:center;justify-content:center;font-size:0.7rem;font-weight:700;margin-right:10px;">
                                        ${a.name.substring(0,1)}
                                    </div>
                                    <div style="flex-grow:1;font-size:0.82rem;font-weight:600;">${a.name}</div>
                                    <span class="badge" style="background:var(--border);color:var(--text);font-size:0.7rem;">Active: ${a.password}</span>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Ticket Distribution Table (Small) -->
            <div class="hsta-card animate-in">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-list-ol"></i> Priority Distribution</h5>
                </div>
                <div class="table-responsive">
                    <table class="hsta-table">
                        <thead>
                            <tr>
                                <th>Category</th>
                                <th>Status</th>
                                <th>Priority</th>
                                <th>Submission Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="t" items="${allTickets}" end="9">
                                <tr>
                                    <td style="font-weight:600;font-size:0.85rem;">${t.category}</td>
                                    <td>
                                        <span class="badge-hsta <c:choose><c:when test="${t.status == 'OPEN'}">badge-open</c:when><c:when test="${t.status == 'ASSIGNED'}">badge-assigned</c:when><c:when test="${t.status == 'IN_PROGRESS'}">badge-inprogress</c:when><c:when test="${t.status == 'RESOLVED'}">badge-resolved</c:when><c:otherwise>badge-closed</c:otherwise></c:choose>">
                                            ${t.status}
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge-hsta <c:choose><c:when test="${t.priority == 'CRITICAL'}">badge-critical</c:when><c:when test="${t.priority == 'HIGH'}">badge-high</c:when><c:when test="${t.priority == 'MEDIUM'}">badge-medium</c:when><c:otherwise>badge-low</c:otherwise></c:choose>">
                                            ${t.priority}
                                        </span>
                                    </td>
                                    <td style="color:var(--text-muted);font-size:0.82rem;">
                                        <fmt:formatDate value="${t.createdAt}" pattern="dd MMM yyyy, HH:mm" />
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
