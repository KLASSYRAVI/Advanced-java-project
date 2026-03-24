<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #1a237e;">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="#">HSTA Support</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link" href="TicketServlet?action=list">Dashboard</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="KBServlet?action=list">Knowledge Base</a>
        </li>
        <c:if test="${sessionScope.userRole == 'ADMIN'}">
          <li class="nav-item">
            <a class="nav-link" href="AdminServlet?action=slaConfig">SLA Config</a>
          </li>
        </c:if>
      </ul>
      <div class="d-flex align-items-center text-white">
        <span class="me-3">Hello, <strong>${sessionScope.userName}</strong> (${sessionScope.userRole})</span>
        <a href="LoginServlet?action=logout" class="btn btn-outline-light btn-sm">Logout</a>
      </div>
    </div>
  </div>
</nav>
