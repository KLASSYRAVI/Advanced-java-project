<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ticket Details - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .comment-box { border-left: 4px solid #1a237e; background-color: white; padding: 15px; margin-bottom: 20px; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
    </style>
</head>
<body class="bg-light">
    <jsp:include page="../navbar.jsp" />

    <div class="container mt-4">
        <div class="row">
            <!-- Ticket Info -->
            <div class="col-md-8">
                <div class="card border-0 shadow-sm mb-4">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <h3 class="fw-bold">#${ticket.ticketId}: ${ticket.title}</h3>
                            <span class="badge bg-primary text-uppercase">${ticket.status}</span>
                        </div>
                        <p class="text-secondary">${ticket.description}</p>
                        <hr>
                        <div class="row small text-muted">
                            <div class="col-6">Raised On: <strong><fmt:formatDate value="${ticket.createdAt}" pattern="dd MMM yyyy, HH:mm" /></strong></div>
                            <div class="col-6">Category: <strong>${ticket.category}</strong></div>
                        </div>
                    </div>
                </div>

                <!-- Comments List -->
                <h5 class="fw-bold mb-3">Conversation</h5>
                <c:forEach var="c" items="${comments}">
                    <div class="comment-box">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="fw-bold">User/Agent #${c.commentedBy}</span>
                            <span class="text-muted small"><fmt:formatDate value="${c.commentedAt}" pattern="dd MMM, HH:mm" /></span>
                        </div>
                        <p class="mb-0 small">${c.commentText}</p>
                    </div>
                </c:forEach>
                <c:if test="${empty comments}">
                    <div class="alert alert-light border border-dashed text-center">No comments yet.</div>
                </c:if>

                <!-- Add Comment Form -->
                <c:if test="${ticket.status != 'CLOSED'}">
                    <div class="mt-4">
                        <form action="CommentServlet" method="post">
                            <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                            <textarea name="commentText" class="form-control mb-2" rows="3" placeholder="Type your message here..." required></textarea>
                            
                            <c:if test="${sessionScope.userRole == 'AGENT'}">
                                <div class="mb-2">
                                    <label class="small fw-bold">Update Status:</label>
                                    <select name="statusUpdate" class="form-select form-select-sm d-inline-block w-auto">
                                        <option value="">Keep current</option>
                                        <option value="IN_PROGRESS">Set In Progress</option>
                                        <option value="RESOLVED">Set Resolved</option>
                                    </select>
                                </div>
                            </c:if>
                            
                            <button type="submit" class="btn btn-primary" style="background-color: #1a237e;">Send Message</button>
                        </form>
                    </div>
                </c:if>
            </div>

            <!-- Sidebar Info -->
            <div class="col-md-4">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white fw-bold">SLA & Assignment</div>
                    <ul class="list-group list-group-flush small">
                        <li class="list-group-item d-flex justify-content-between">
                            <span>Priority</span>
                            <span class="badge bg-warning text-dark">${ticket.priority}</span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between">
                            <span>Assigned To</span>
                            <span>Agent #${ticket.assignedTo != null ? ticket.assignedTo : 'Unassigned'}</span>
                        </li>
                        <li class="list-group-item">
                            <div class="mb-1">Resolution Deadline:</div>
                            <div class="fw-bold text-danger"><fmt:formatDate value="${ticket.slaDeadline}" pattern="dd MMM, HH:mm" /></div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
