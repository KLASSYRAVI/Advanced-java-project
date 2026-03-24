<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .badge-priority-LOW { background-color: #28a745; }
        .badge-priority-MEDIUM { background-color: #ffc107; color: black; }
        .badge-priority-HIGH { background-color: #fd7e14; }
        .badge-priority-CRITICAL { background-color: #dc3545; }
        
        .badge-status-OPEN { background-color: #6c757d; }
        .badge-status-ASSIGNED { background-color: #17a2b8; }
        .badge-status-IN_PROGRESS { background-color: #007bff; }
        .badge-status-RESOLVED { background-color: #28a745; }
        .badge-status-CLOSED { background-color: #343a40; }
    </style>
</head>
<body class="bg-light">
    <jsp:include page="../navbar.jsp" />

    <div class="container mt-4">
        <div class="row mb-4">
            <div class="col-md-9">
                <h2 class="fw-bold">My Tickets</h2>
            </div>
            <div class="col-md-3 text-end">
                <a href="TicketServlet?action=form" class="btn btn-primary" style="background-color: #1a237e;">
                    <i class="bi bi-plus-lg"></i> Raise New Ticket
                </a>
            </div>
        </div>

        <c:if test="${not empty param.msg}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${param.msg}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="bg-light">
                            <tr>
                                <th class="ps-3 text-secondary small text-uppercase">ID</th>
                                <th class="text-secondary small text-uppercase">Ticket Title</th>
                                <th class="text-secondary small text-uppercase">Priority</th>
                                <th class="text-secondary small text-uppercase">Status</th>
                                <th class="text-secondary small text-uppercase">Deadline</th>
                                <th class="text-secondary small text-uppercase text-end pe-3">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="t" items="${tickets}">
                                <tr>
                                    <td class="ps-3 fw-bold">#${t.ticketId}</td>
                                    <td>
                                        <div class="fw-bold">${t.title}</div>
                                        <div class="text-muted small">${t.category}</div>
                                    </td>
                                    <td><span class="badge badge-priority-${t.priority}">${t.priority}</span></td>
                                    <td><span class="badge badge-status-${t.status}">${t.status}</span></td>
                                    <td>
                                        <fmt:formatDate value="${t.slaDeadline}" pattern="dd MMM, HH:mm" />
                                    </td>
                                    <td class="text-end pe-3">
                                        <a href="TicketServlet?action=view&id=${t.ticketId}" class="btn btn-sm btn-outline-primary">View</a>
                                        <c:if test="${t.status == 'RESOLVED'}">
                                            <a href="TicketServlet?action=close&id=${t.ticketId}" class="btn btn-sm btn-success">Close</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty tickets}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">No tickets found. Raise your first issue!</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
