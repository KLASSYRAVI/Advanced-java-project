<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard – HSTA</title>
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
            <a class="nav-link active" href="${pageContext.request.contextPath}/AdminServlet?action=list">
                <i class="fa-solid fa-gauge"></i> Dashboard
            </a>
            <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=listUsers">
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
            <div class="page-header animate-in">
                <h2><i class="fa-solid fa-gauge" style="color:var(--accent);margin-right:8px;"></i>Admin Dashboard</h2>
            </div>

            <!-- Alerts -->
            <c:if test="${not empty param.msg}">
                <div class="alert-hsta alert-hsta-success mb-4 animate-in">
                    <i class="fa-solid fa-circle-check"></i><span>${param.msg}</span>
                </div>
            </c:if>

            <!-- Quick Nav Cards -->
            <div class="row g-3 mb-4 animate-in">
                <div class="col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/AdminServlet?action=listUsers" style="text-decoration:none;">
                        <div class="stat-card" style="cursor:pointer;">
                            <div class="stat-icon stat-icon-cyan"><i class="fa-solid fa-users"></i></div>
                            <div>
                                <div class="stat-label">Manage</div>
                                <div style="font-weight:700;color:var(--text);font-size:1.1rem;margin-top:2px;">Agents</div>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/AdminServlet?action=slaConfig" style="text-decoration:none;">
                        <div class="stat-card" style="cursor:pointer;">
                            <div class="stat-icon stat-icon-orange"><i class="fa-solid fa-stopwatch"></i></div>
                            <div>
                                <div class="stat-label">Configure</div>
                                <div style="font-weight:700;color:var(--text);font-size:1.1rem;margin-top:2px;">SLA Rules</div>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/AdminServlet?action=reports" style="text-decoration:none;">
                        <div class="stat-card" style="cursor:pointer;">
                            <div class="stat-icon stat-icon-green"><i class="fa-solid fa-chart-line"></i></div>
                            <div>
                                <div class="stat-label">View</div>
                                <div style="font-weight:700;color:var(--text);font-size:1.1rem;margin-top:2px;">Reports</div>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <a href="${pageContext.request.contextPath}/AdminServlet?action=list" style="text-decoration:none;">
                        <div class="stat-card" style="cursor:pointer;">
                            <div class="stat-icon stat-icon-blue"><i class="fa-solid fa-ticket"></i></div>
                            <div>
                                <div class="stat-label">All</div>
                                <div style="font-weight:700;color:var(--text);font-size:1.1rem;margin-top:2px;">Tickets</div>
                            </div>
                        </div>
                    </a>
                </div>
            </div>

            <!-- Tickets Overview Table -->
            <div class="hsta-card animate-in">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-list-check"></i> All Tickets Overview</h5>
                    <span style="color:var(--text-muted);font-size:0.8rem;">
                        ${not empty tickets ? tickets.size() : 0} total ticket(s)
                    </span>
                </div>
                <div class="table-responsive">
                    <table class="hsta-table">
                        <thead>
                            <tr>
                                <th style="width:60px;">#</th>
                                <th>Ticket</th>
                                <th>Priority</th>
                                <th>Status / Assigned To</th>
                                <th>SLA Deadline</th>
                                <th class="text-end" style="padding-right:1.2rem;">Assign Agent</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="t" items="${tickets}">
                                <tr>
                                    <td style="color:var(--text-muted);font-weight:700;">#${t.ticketId}</td>
                                    <td>
                                        <div style="font-weight:600;">${t.title}</div>
                                        <div style="color:var(--text-muted);font-size:0.75rem;">${t.category}</div>
                                    </td>
                                    <td>
                                        <span class="badge-hsta <c:choose><c:when test="${t.priority == 'CRITICAL'}">badge-critical</c:when><c:when test="${t.priority == 'HIGH'}">badge-high</c:when><c:when test="${t.priority == 'MEDIUM'}">badge-medium</c:when><c:otherwise>badge-low</c:otherwise></c:choose>">
                                            ${t.priority}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="badge-hsta <c:choose><c:when test="${t.status == 'OPEN'}">badge-open</c:when><c:when test="${t.status == 'ASSIGNED'}">badge-assigned</c:when><c:when test="${t.status == 'IN_PROGRESS'}">badge-inprogress</c:when><c:when test="${t.status == 'RESOLVED'}">badge-resolved</c:when><c:otherwise>badge-closed</c:otherwise></c:choose>">
                                            ${t.status}
                                        </div>
                                        <c:if test="${not empty t.assignedTo}">
                                            <div style="font-size:0.72rem;color:var(--text-muted);margin-top:4px;">
                                                <i class="fa-solid fa-user-circle"></i> ID: #${t.assignedTo}
                                            </div>
                                        </c:if>
                                    </td>
                                    <td style="color:var(--text-muted);font-size:0.83rem;">
                                        <fmt:formatDate value="${t.slaDeadline}" pattern="dd MMM, HH:mm" />
                                    </td>
                                    <td class="text-end" style="padding-right:1.2rem;">
                                        <form action="${pageContext.request.contextPath}/AdminServlet" method="post" class="d-flex align-items-center justify-content-end gap-1">
                                            <input type="hidden" name="action" value="assignTicket">
                                            <input type="hidden" name="ticketId" value="${t.ticketId}">
                                            
                                            <select name="agentId" class="form-select form-select-sm" style="max-width:140px;height:32px;font-size:0.78rem;" required>
                                                <option value="" disabled selected>Select Agent</option>
                                                <c:forEach var="a" items="${agents}">
                                                    <option value="${a.userId}" ${t.assignedTo == a.userId ? 'selected' : ''}>${a.name}</option>
                                                </c:forEach>
                                            </select>
                                            <button type="submit" class="btn-hsta-primary btn-sm" style="height:32px;padding:0 10px;">
                                                <i class="fa-solid fa-check"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty tickets}">
                                <tr>
                                    <td colspan="6">
                                        <div class="empty-state" style="padding:2.5rem;">
                                            <i class="fa-solid fa-inbox"></i>
                                            <div style="font-weight:600;">No tickets yet</div>
                                        </div>
                                    </td>
                                </tr>
                            </c:if>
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
