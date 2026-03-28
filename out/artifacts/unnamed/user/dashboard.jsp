<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Dashboard – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="../navbar.jsp" />

<div class="container-fluid px-4 py-4">

    <!-- Page Header -->
    <div class="page-header">
        <div>
            <h2><i class="fa-solid fa-ticket" style="color:var(--accent);margin-right:8px;"></i>My Tickets</h2>
            <p class="mb-0" style="color:var(--text-muted);font-size:0.83rem;">Track and manage your support requests</p>
        </div>
        <a href="${pageContext.request.contextPath}/TicketServlet?action=form" class="btn-hsta-primary">
            <i class="fa-solid fa-plus"></i> Raise New Ticket
        </a>
    </div>

    <!-- Success Alert -->
    <c:if test="${not empty param.msg}">
        <div class="alert-hsta alert-hsta-success mb-4 animate-in">
            <i class="fa-solid fa-circle-check"></i>
            <span>${param.msg}</span>
        </div>
    </c:if>

    <!-- Tickets Table -->
    <div class="hsta-card animate-in">
        <div class="table-responsive">
            <table class="hsta-table">
                <thead>
                    <tr>
                        <th style="width:60px;">#</th>
                        <th>Title &amp; Category</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>SLA Deadline</th>
                        <th class="text-end" style="padding-right:1.2rem;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="t" items="${tickets}">
                        <tr>
                            <td style="font-weight:700;color:var(--text-muted);">#${t.ticketId}</td>
                            <td>
                                <div style="font-weight:600;">${t.title}</div>
                                <div style="color:var(--text-muted);font-size:0.78rem;margin-top:2px;">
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
                            <td style="color:var(--text-muted);font-size:0.83rem;">
                                <i class="fa-regular fa-clock" style="margin-right:4px;"></i>
                                <fmt:formatDate value="${t.slaDeadline}" pattern="dd MMM, HH:mm" />
                            </td>
                            <td class="text-end" style="padding-right:1.2rem;">
                                <a href="${pageContext.request.contextPath}/TicketServlet?action=view&id=${t.ticketId}"
                                   class="btn-hsta-outline" style="padding:0.35rem 0.9rem;font-size:0.78rem;">
                                    <i class="fa-solid fa-eye"></i> View
                                </a>
                                <c:if test="${t.status == 'RESOLVED'}">
                                    &nbsp;
                                    <a href="${pageContext.request.contextPath}/TicketServlet?action=close&id=${t.ticketId}"
                                       class="btn-hsta-success" style="padding:0.35rem 0.9rem;font-size:0.78rem;">
                                        <i class="fa-solid fa-check"></i> Close
                                    </a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty tickets}">
                        <tr>
                            <td colspan="6">
                                <div class="empty-state">
                                    <i class="fa-solid fa-ticket-simple"></i>
                                    <div style="font-size:1rem;font-weight:600;margin-bottom:6px;">No tickets yet</div>
                                    <div style="font-size:0.83rem;">Raise your first support request using the button above.</div>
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
