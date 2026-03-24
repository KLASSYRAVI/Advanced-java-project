<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Knowledge Base - HSTA</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <jsp:include page="../navbar.jsp" />
    <div class="container mt-4">
        <div class="card border-0 shadow-sm mb-4 bg-primary text-white p-4">
            <h3 class="fw-bold">How can we help you today?</h3>
            <form action="KBServlet" method="get" class="d-flex mt-3">
                <input type="hidden" name="action" value="search">
                <input type="text" name="keyword" class="form-control me-2" placeholder="Search for issue (e.g. Printer, VPN)">
                <button type="submit" class="btn btn-warning fw-bold px-4">Search</button>
            </form>
        </div>
        
        <div class="row">
            <c:forEach var="a" items="${articles}">
                <div class="col-md-4 mb-3">
                    <div class="card h-100 border-0 shadow-sm">
                        <div class="card-body">
                            <span class="badge bg-light text-dark mb-2">${a.category}</span>
                            <h5 class="fw-bold">${a.title}</h5>
                            <p class="text-muted small">${a.content}</p>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>
