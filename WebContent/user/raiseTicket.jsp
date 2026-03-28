<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Raise Ticket – HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="../navbar.jsp" />

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">

            <div class="mb-4 animate-in">
                <a href="${pageContext.request.contextPath}/TicketServlet?action=list"
                   class="btn-hsta-outline mb-3 d-inline-flex" style="padding:0.35rem 0.9rem;font-size:0.82rem;">
                    <i class="fa-solid fa-arrow-left"></i> Back
                </a>
                <h2 style="font-weight:800;color:var(--text);">
                    <i class="fa-solid fa-circle-plus" style="color:var(--accent);margin-right:8px;"></i>
                    Raise a Support Ticket
                </h2>
                <p style="color:var(--text-muted);font-size:0.87rem;margin-top:4px;">
                    Describe your issue in detail so our team can help you faster.
                </p>
            </div>

            <div class="hsta-card animate-in">
                <div class="hsta-card-header">
                    <h5><i class="fa-solid fa-pen-to-square"></i> Issue Details</h5>
                </div>
                <div class="hsta-card-body">
                    <c:if test="${not empty error}">
                        <div class="alert-hsta alert-hsta-danger mb-4">
                            <i class="fa-solid fa-circle-exclamation"></i>
                            <span>${error}</span>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/TicketServlet" method="post">
                        <input type="hidden" name="action" value="create">

                        <div class="mb-3">
                            <label class="form-label">Issue Summary (Title)</label>
                            <input type="text" name="title" class="form-control"
                                   placeholder="e.g. VPN not connecting, Password reset not working" required>
                            <div style="font-size:0.75rem;color:var(--text-muted);margin-top:5px;">
                                Be specific – a good title helps us assign the right agent.
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Detailed Description</label>
                            <textarea name="description" class="form-control" rows="5"
                                      placeholder="Steps to reproduce, error messages, when it started..."></textarea>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">Category</label>
                            <select name="category" class="form-select">
                                <option value="Software">Software Issue</option>
                                <option value="Hardware">Hardware / Device</option>
                                <option value="Network">Network / Internet</option>
                                <option value="Accounts">Account / Login</option>
                                <option value="Others">Others</option>
                            </select>
                        </div>

                        <div class="alert-hsta alert-hsta-info mb-4">
                            <i class="fa-solid fa-wand-magic-sparkles"></i>
                            <span><strong>Auto-Priority:</strong> Priority is automatically assigned based on keywords in your description.</span>
                        </div>

                        <hr class="divider">
                        <div class="d-flex justify-content-end gap-2">
                            <a href="${pageContext.request.contextPath}/TicketServlet?action=list" class="btn-hsta-outline">Cancel</a>
                            <button type="submit" class="btn-hsta-primary">
                                <i class="fa-solid fa-paper-plane"></i> Submit Ticket
                            </button>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
