<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agent Dashboard - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <jsp:include page="../navbar.jsp" />

    <div class="container mt-4">
        <h2 class="fw-bold mb-4" style="color: #2e7d32;">Agent Workbench</h2>
        
        <div class="row mb-4 text-center">
            <div class="col-md-3">
                <div class="card border-0 bg-white shadow-sm p-3">
                    <h1 class="fw-bold">count</h1>
                    <span class="text-muted small">My Assigned Tickets</span>
                </div>
            </div>
            <!-- Add more metrics if needed -->
        </div>

        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white fw-bold">Tickets Needing Attention</div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="bg-light">
                        <tr>
                            <th>Ticket</th>
                            <th>Priority</th>
                            <th>Status</th>
                            <th>Deadline</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="t" items="${tickets}">
                            <tr>
                                <td>
                                    <div class="fw-bold">${t.title}</div>
                                    <div class="text-muted small">ID: #${t.ticketId}</div>
                                </td>
                                <td><span class="badge bg-info">${t.priority}</span></td>
                                <td>${t.status}</td>
                                <td class="text-danger small fw-bold"><fmt:formatDate value="${t.slaDeadline}" pattern="dd MMM, HH:mm" /></td>
                                <td><a href="TicketServlet?action=view&id=${t.ticketId}" class="btn btn-sm btn-success">Opene Detail</a></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
