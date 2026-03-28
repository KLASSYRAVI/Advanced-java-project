<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ticket Details – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="../navbar.jsp" />

<div class="container-fluid px-4 py-4">
    <div class="mb-3 animate-in">
        <a href="${pageContext.request.contextPath}/TicketServlet?action=list"
           class="btn-hsta-outline" style="padding:0.35rem 0.9rem;font-size:0.82rem;">
            <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div class="row g-4">
        <!-- LEFT: Ticket Detail + Conversation -->
        <div class="col-lg-8 animate-in">
            <div class="hsta-card mb-4">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-ticket"></i> Ticket #${ticket.ticketId}</h5>
                    <span class="badge-hsta <c:choose><c:when test="${ticket.status == 'OPEN'}">badge-open</c:when><c:when test="${ticket.status == 'ASSIGNED'}">badge-assigned</c:when><c:when test="${ticket.status == 'IN_PROGRESS'}">badge-inprogress</c:when><c:when test="${ticket.status == 'RESOLVED'}">badge-resolved</c:when><c:otherwise>badge-closed</c:otherwise></c:choose>">
                        ${ticket.status}
                    </span>
                </div>
                <div class="hsta-card-body">
                    <h4 style="font-weight:800;color:var(--text);margin-bottom:0.75rem;">${ticket.title}</h4>
                    <p style="color:var(--text-muted);line-height:1.7;margin-bottom:1rem;">${ticket.description}</p>
                    <hr class="divider">
                    <div class="row small" style="color:var(--text-muted);">
                        <div class="col-6">
                            <i class="fa-regular fa-calendar" style="margin-right:4px;"></i>
                            Raised: <strong style="color:var(--text);">
                                <fmt:formatDate value="${ticket.createdAt}" pattern="dd MMM yyyy, HH:mm" />
                            </strong>
                        </div>
                        <div class="col-6">
                            <i class="fa-solid fa-tag" style="margin-right:4px;"></i>
                            Category: <strong style="color:var(--text);">${ticket.category}</strong>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Conversation -->
            <h5 style="font-weight:700;color:var(--text);margin-bottom:1rem;">
                <i class="fa-solid fa-comments" style="color:var(--accent);margin-right:8px;"></i> Conversation
            </h5>

            <c:forEach var="c" items="${comments}">
                <div class="comment-item">
                    <div class="comment-meta">
                        <div class="comment-author">
                            <div class="avatar">U</div>
                            User / Agent #${c.commentedBy}
                        </div>
                        <div class="comment-time">
                            <fmt:formatDate value="${c.commentedAt}" pattern="dd MMM, HH:mm" />
                        </div>
                    </div>
                    <p class="comment-text">${c.commentText}</p>
                </div>
            </c:forEach>

            <c:if test="${empty comments}">
                <div class="empty-state" style="padding:2rem 1rem;">
                    <i class="fa-regular fa-comment-dots"></i>
                    <div style="font-size:0.9rem;font-weight:600;">No messages yet</div>
                    <div style="font-size:0.82rem;">Start the conversation below.</div>
                </div>
            </c:if>

            <!-- Add Comment -->
            <c:if test="${ticket.status != 'CLOSED'}">
                <div class="hsta-card mt-4">
                    <div class="hsta-card-header">
                        <h5><i class="fa-solid fa-reply"></i> Add a Message</h5>
                    </div>
                    <div class="hsta-card-body">
                        <form action="${pageContext.request.contextPath}/CommentServlet" method="post">
                            <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                            <textarea name="commentText" class="form-control mb-3" rows="3"
                                      placeholder="Type your message here..." required></textarea>
                            <c:if test="${sessionScope.userRole == 'AGENT'}">
                                <div class="mb-3 d-flex align-items-center gap-2">
                                    <label class="form-label mb-0" style="white-space:nowrap;">Update Status:</label>
                                    <select name="statusUpdate" class="form-select" style="max-width:200px;">
                                        <option value="">Keep current status</option>
                                        <option value="IN_PROGRESS">Set In Progress</option>
                                        <option value="RESOLVED">Set Resolved</option>
                                    </select>
                                </div>
                            </c:if>
                            <div class="text-end">
                                <button type="submit" class="btn-hsta-primary">
                                    <i class="fa-solid fa-paper-plane"></i> Send Message
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </c:if>
        </div>

        <!-- RIGHT: SLA Sidebar -->
        <div class="col-lg-4 animate-in">
            <div class="hsta-card">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-gauge-high"></i> SLA &amp; Assignment</h5>
                </div>
                <div class="hsta-card-body" style="padding:0;">
                    <ul class="list-group list-group-flush" style="background:transparent;">
                        <li class="list-group-item d-flex justify-content-between align-items-center"
                            style="background:transparent;border-color:var(--border);padding:0.9rem 1.4rem;">
                            <span style="color:var(--text-muted);font-size:0.83rem;">Priority</span>
                            <span class="badge-hsta <c:choose><c:when test="${ticket.priority == 'CRITICAL'}">badge-critical</c:when><c:when test="${ticket.priority == 'HIGH'}">badge-high</c:when><c:when test="${ticket.priority == 'MEDIUM'}">badge-medium</c:when><c:otherwise>badge-low</c:otherwise></c:choose>">
                                ${ticket.priority}
                            </span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center"
                            style="background:transparent;border-color:var(--border);padding:0.9rem 1.4rem;">
                            <span style="color:var(--text-muted);font-size:0.83rem;">Assigned Agent</span>
                            <span style="font-weight:600;font-size:0.85rem;">
                                <c:choose>
                                    <c:when test="${ticket.assignedTo != null}">
                                        <i class="fa-solid fa-user-tie" style="color:var(--accent);margin-right:4px;"></i>
                                        Agent #${ticket.assignedTo}
                                    </c:when>
                                    <c:otherwise><span style="color:var(--text-muted);">Unassigned</span></c:otherwise>
                                </c:choose>
                            </span>
                        </li>
                        <li class="list-group-item"
                            style="background:transparent;border-color:var(--border);border-bottom:none;padding:0.9rem 1.4rem;">
                            <div style="color:var(--text-muted);font-size:0.83rem;margin-bottom:6px;">
                                <i class="fa-regular fa-clock"></i> Resolution Deadline
                            </div>
                            <div style="font-size:1.05rem;font-weight:700;color:#ff6b8a;">
                                <fmt:formatDate value="${ticket.slaDeadline}" pattern="dd MMM yyyy, HH:mm" />
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="sla-info-box mt-3">
                <h5><i class="fa-solid fa-circle-info" style="color:var(--primary-light);margin-right:6px;"></i>About SLA</h5>
                <p>Deadlines are auto-calculated from your ticket's priority when it was first created.</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
