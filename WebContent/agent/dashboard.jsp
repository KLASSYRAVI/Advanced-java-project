<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agent Workbench – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="../navbar.jsp" />

<div class="container-fluid px-4 py-4">

    <!-- Page Header -->
    <div class="page-header animate-in">
        <div>
            <h2><i class="fa-solid fa-user-tie" style="color:var(--accent);margin-right:8px;"></i>Agent Workbench</h2>
            <p class="mb-0" style="color:var(--text-muted);font-size:0.83rem;">
                Welcome, <strong style="color:var(--text);">${sessionScope.userName}</strong> — here are your assigned tickets
            </p>
        </div>
    </div>

    <!-- Stat Card -->
    <div class="row g-3 mb-4 animate-in">
        <div class="col-sm-6 col-md-4 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon stat-icon-blue"><i class="fa-solid fa-clipboard-list"></i></div>
                <div>
                    <div class="stat-value">
                        <c:choose>
                            <c:when test="${not empty tickets}">${tickets.size()}</c:when>
                            <c:otherwise>0</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="stat-label">My Assigned Tickets</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Tickets Table -->
    <div class="hsta-card animate-in">
        <div class="hsta-card-header">
            <h5><i class="fa-solid fa-triangle-exclamation" style="color:#ffb74d;"></i> Tickets Needing Attention</h5>
        </div>
        <div class="table-responsive">
            <table class="hsta-table">
                <thead>
                    <tr>
                        <th style="width:200px;">Ticket</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>SLA Deadline</th>
                        <th class="text-end" style="padding-right:1.4rem;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="t" items="${tickets}">
                        <tr>
                            <td>
                                <div style="font-weight:600;">${t.title}</div>
                                <div style="color:var(--text-muted);font-size:0.78rem;margin-top:2px;">
                                    <i class="fa-solid fa-hashtag" style="font-size:0.7rem;"></i> ${t.ticketId}
                                    &nbsp;·&nbsp;
                                    <i class="fa-solid fa-tag" style="font-size:0.7rem;"></i> ${t.category}
                                </div>
                            </td>
                            <td>
                                <span class="badge-hsta <c:choose><c:when test="${t.priority == 'CRITICAL'}">badge-critical</c:when><c:when test="${t.priority == 'HIGH'}">badge-high</c:when><c:when test="${t.priority == 'MEDIUM'}">badge-medium</c:when><c:otherwise>badge-low</c:otherwise></c:choose>">
                                    ${t.priority}
                                </span>
                            </td>
                            <td>
                                <span class="badge-hsta <c:choose><c:when test="${t.status == 'OPEN'}">badge-open</c:when><c:when test="${t.status == 'ASSIGNED'}">badge-assigned</c:when><c:when test="${t.status == 'IN_PROGRESS'}">badge-inprogress</c:when><c:when test="${t.status == 'RESOLVED'}">badge-resolved</c:when><c:otherwise>badge-closed</c:otherwise></c:choose>">
                                    ${t.status}
                                </span>
                            </td>
                            <td style="font-size:0.83rem;">
                                <i class="fa-regular fa-clock" style="margin-right:4px;color:var(--text-muted);"></i>
                                <span style="color:#ff6b8a;font-weight:600;">
                                    <fmt:formatDate value="${t.slaDeadline}" pattern="dd MMM, HH:mm" />
                                </span>
                            </td>
                            <td class="text-end" style="padding-right:1.4rem;">
                                <a href="${pageContext.request.contextPath}/TicketServlet?action=view&id=${t.ticketId}"
                                   class="btn-hsta-primary" style="padding:0.4rem 0.9rem;font-size:0.8rem;">
                                    <i class="fa-solid fa-arrow-up-right-from-square"></i> Open Detail
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty tickets}">
                        <tr>
                            <td colspan="5">
                                <div class="empty-state" style="padding:3rem 1rem;">
                                    <i class="fa-solid fa-circle-check" style="color:var(--success);opacity:0.4;"></i>
                                    <div style="font-size:1rem;font-weight:600;margin-bottom:6px;">All caught up!</div>
                                    <div style="font-size:0.83rem;">You have no assigned tickets right now.</div>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
