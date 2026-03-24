<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Raise Ticket - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <jsp:include page="../navbar.jsp" />

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-7">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-white py-3 border-0">
                        <h4 class="fw-bold mb-0">Describe Your Issue</h4>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">${error}</div>
                        </c:if>

                        <form action="TicketServlet" method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Issue Summary (Title)</label>
                                <input type="text" name="title" class="form-control" placeholder="Short summary" required>
                                <div class="form-text">Example: VPN connection failing</div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold small">Detailed Description</label>
                                <textarea name="description" class="form-control" rows="5" placeholder="Steps to reproduce, error messages, etc."></textarea>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold small">Category</label>
                                    <select name="category" class="form-select">
                                        <option value="Software">Software</option>
                                        <option value="Hardware">Hardware</option>
                                        <option value="Network">Network / Internet</option>
                                        <option value="Accounts">Account / Login</option>
                                        <option value="Others">Others</option>
                                    </select>
                                </div>
                                <div class="col-md-6 mb-3 pt-4">
                                    <div class="alert alert-info py-2 small">
                                        <strong>Note:</strong> Priority is auto-assigned based on your description keywords.
                                    </div>
                                </div>
                            </div>
                            <div class="mt-4 pt-3 border-top text-end">
                                <a href="TicketServlet?action=list" class="btn btn-light me-2">Cancel</a>
                                <button type="submit" class="btn btn-primary" style="background-color: #1a237e;">Submit Ticket</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
