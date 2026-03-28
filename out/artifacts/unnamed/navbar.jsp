<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- Shared Navbar included via jsp:include in every authenticated page --%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<nav class="hsta-navbar navbar navbar-expand-lg">
    <div class="container-fluid px-3">
        <!-- Brand -->
        <a class="navbar-brand" href="#">
            <span class="brand-icon"><i class="fa-solid fa-headset"></i></span>
            HSTA&nbsp;<span style="font-weight:300;opacity:.65;">Support</span>
        </a>

        <!-- Toggler for mobile -->
        <button class="navbar-toggler border-0" type="button"
                data-bs-toggle="collapse" data-bs-target="#hstaNav"
                style="color:rgba(255,255,255,0.7);">
            <i class="fa-solid fa-bars"></i>
        </button>

        <!-- Nav Links -->
        <div class="collapse navbar-collapse" id="hstaNav">
            <ul class="navbar-nav me-auto ms-2 gap-1">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/TicketServlet?action=list">
                        <i class="fa-solid fa-ticket"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/KBServlet?action=list">
                        <i class="fa-solid fa-book-open"></i> Knowledge Base
                    </a>
                </li>
                <c:if test="${sessionScope.userRole == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=slaConfig">
                            <i class="fa-solid fa-sliders"></i> SLA Config
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=listUsers">
                            <i class="fa-solid fa-users-gear"></i> Manage Agents
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/AdminServlet?action=reports">
                            <i class="fa-solid fa-chart-line"></i> Reports
                        </a>
                    </li>
                </c:if>
            </ul>

            <!-- Right side user info -->
            <div class="d-flex align-items-center gap-2">
                <div class="user-chip">
                    <i class="fa-solid fa-circle-user"></i>
                    <span>${sessionScope.userName}</span>
                    <span style="opacity:.5;">&#xB7;</span>
                    <span style="color: var(--accent); font-weight:700;">${sessionScope.userRole}</span>
                </div>
                <a href="${pageContext.request.contextPath}/LoginServlet?action=logout" class="btn-logout">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
            </div>
        </div>
    </div>
</nav>
